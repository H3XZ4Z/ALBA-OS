#!/usr/bin/env bash
# Construye la ISO de Alba con live-build.
# Uso: sudo ./build.sh [normal|gamer]
set -euo pipefail

EDITION="${1:-normal}"
case "$EDITION" in
  normal|gamer) ;;
  *) echo "Uso: sudo ./build.sh [normal|gamer]" >&2; exit 1 ;;
esac

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
BUILD_DIR="$ROOT_DIR/build"

# --- Validaciones previas ---------------------------------------------------
if [ "$(id -u)" -ne 0 ]; then
  echo "Ejecuta este script como root (sudo)." >&2
  exit 1
fi

if ! command -v lb >/dev/null 2>&1; then
  echo "Falta live-build. Instala con: apt install live-build" >&2
  exit 1
fi

if [ ! -e /usr/share/debootstrap/scripts/trixie ]; then
  echo "Tu debootstrap no conoce 'trixie'. Usa un host Debian 12/13 o actualiza debootstrap." >&2
  exit 1
fi

for f in alba-base.list.chroot alba-gamer.list.chroot hook-base.chroot.sh hook-gamer.chroot.sh alba-wallpaper.png alba-logo.svg; do
  [ -f "$ROOT_DIR/$f" ] || { echo "Falta el archivo: $f" >&2; exit 1; }
done

# Carpetas compartidas de VirtualBox o NTFS rompen permisos y dispositivos.
FSTYPE="$(findmnt -no FSTYPE -T "$ROOT_DIR" 2>/dev/null || echo desconocido)"
case "$FSTYPE" in
  vboxsf|ntfs|ntfs3|fuseblk|9p|vfat|exfat)
    echo "ERROR: $ROOT_DIR esta en un sistema de archivos ($FSTYPE) incompatible." >&2
    echo "Copia el proyecto a una carpeta ext4, por ejemplo ~/alba, y reintenta." >&2
    exit 1 ;;
esac

AVAIL_GB="$(df -BG --output=avail "$ROOT_DIR" | tail -n1 | tr -dc '0-9')"
if [ "${AVAIL_GB:-0}" -lt 15 ]; then
  echo "AVISO: solo hay ${AVAIL_GB:-0} GB libres; se recomiendan 15 GB o mas." >&2
fi

# --- Configuracion ----------------------------------------------------------
mkdir -p "$BUILD_DIR"
cd "$BUILD_DIR"

lb clean --purge >/dev/null 2>&1 || true

lb config \
  --distribution trixie \
  --architectures amd64 \
  --archive-areas "main contrib non-free non-free-firmware" \
  --debian-installer none \
  --binary-images iso-hybrid \
  --iso-application "Alba" \
  --iso-volume "Alba" \
  --bootappend-live "boot=live components quiet hostname=alba locales=es_MX.UTF-8 keyboard-layouts=latam timezone=America/Mexico_City" \
  --chroot-squashfs-compression-type xz \
  --apt-recommends false \
  --security true \
  --updates true \
  --backports true

mkdir -p config/package-lists config/hooks/normal

cp "$ROOT_DIR/alba-base.list.chroot" config/package-lists/alba-base.list.chroot
cp "$ROOT_DIR/hook-base.chroot.sh" config/hooks/normal/0100-base.hook.chroot

if [ "$EDITION" = "gamer" ]; then
  cp "$ROOT_DIR/alba-gamer.list.chroot" config/package-lists/alba-gamer.list.chroot
  cp "$ROOT_DIR/hook-gamer.chroot.sh" config/hooks/normal/0200-gamer.hook.chroot
fi

chmod +x config/hooks/normal/*.hook.chroot

# Tema e iconos por defecto del escritorio XFCE (Greybird + Papirus + Inter)
XFCONF="config/includes.chroot/etc/xdg/xfce4/xfconf/xfce-perchannel-xml"
mkdir -p "$XFCONF"

cat > "$XFCONF/xsettings.xml" <<'XML'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xsettings" version="1.0">
  <property name="Net" type="empty">
    <property name="ThemeName" type="string" value="Greybird"/>
    <property name="IconThemeName" type="string" value="Papirus"/>
  </property>
  <property name="Gtk" type="empty">
    <property name="FontName" type="string" value="Inter 10"/>
  </property>
</channel>
XML

cat > "$XFCONF/xfwm4.xml" <<'XML'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfwm4" version="1.0">
  <property name="general" type="empty">
    <property name="theme" type="string" value="Greybird"/>
  </property>
</channel>
XML

# Fondo de pantalla y logo de Alba
mkdir -p config/includes.chroot/usr/share/backgrounds/alba config/includes.chroot/usr/share/pixmaps
cp "$ROOT_DIR/alba-wallpaper.png" config/includes.chroot/usr/share/backgrounds/alba/alba-default.png
cp "$ROOT_DIR/alba-logo.svg" config/includes.chroot/usr/share/pixmaps/alba-logo.svg

# Fondo por defecto en XFCE. El nombre del monitor cambia segun el equipo,
# asi que se declaran los mas comunes.
{
  echo '<?xml version="1.0" encoding="UTF-8"?>'
  echo '<channel name="xfce4-desktop" version="1.0">'
  echo '  <property name="backdrop" type="empty">'
  echo '    <property name="screen0" type="empty">'
  for m in monitor0 monitor1 monitorVirtual-1 monitorVirtual1 monitorVGA-1 monitorHDMI-1 monitorHDMI-A-1 monitorDP-1 monitoreDP-1 monitoreDP1 monitorLVDS-1; do
    cat <<XML
      <property name="$m" type="empty">
        <property name="workspace0" type="empty">
          <property name="color-style" type="int" value="0"/>
          <property name="image-style" type="int" value="5"/>
          <property name="last-image" type="string" value="/usr/share/backgrounds/alba/alba-default.png"/>
        </property>
      </property>
XML
  done
  echo '    </property>'
  echo '  </property>'
  echo '</channel>'
} > "$XFCONF/xfce4-desktop.xml"

# Panel inferior estilo Windows: menu, ventanas abiertas, bandeja, sonido,
# energia, reloj y boton de mostrar escritorio.
cat > "$XFCONF/xfce4-panel.xml" <<'XML'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-panel" version="1.0">
  <property name="configver" type="int" value="2"/>
  <property name="panels" type="array">
    <value type="int" value="1"/>
    <property name="panel-1" type="empty">
      <property name="position" type="string" value="p=8;x=0;y=0"/>
      <property name="length" type="uint" value="100"/>
      <property name="position-locked" type="bool" value="true"/>
      <property name="size" type="uint" value="40"/>
      <property name="icon-size" type="uint" value="24"/>
      <property name="plugin-ids" type="array">
        <value type="int" value="1"/>
        <value type="int" value="2"/>
        <value type="int" value="3"/>
        <value type="int" value="4"/>
        <value type="int" value="5"/>
        <value type="int" value="6"/>
        <value type="int" value="7"/>
        <value type="int" value="8"/>
      </property>
    </property>
  </property>
  <property name="plugins" type="empty">
    <property name="plugin-1" type="string" value="whiskermenu"/>
    <property name="plugin-2" type="string" value="tasklist">
      <property name="grouping" type="uint" value="0"/>
      <property name="flat-buttons" type="bool" value="true"/>
      <property name="show-labels" type="bool" value="true"/>
    </property>
    <property name="plugin-3" type="string" value="separator">
      <property name="expand" type="bool" value="true"/>
      <property name="style" type="uint" value="0"/>
    </property>
    <property name="plugin-4" type="string" value="systray">
      <property name="square-icons" type="bool" value="true"/>
    </property>
    <property name="plugin-5" type="string" value="pulseaudio">
      <property name="enable-keyboard-shortcuts" type="bool" value="true"/>
    </property>
    <property name="plugin-6" type="string" value="power-manager-plugin"/>
    <property name="plugin-7" type="string" value="clock">
      <property name="mode" type="uint" value="2"/>
      <property name="digital-layout" type="uint" value="3"/>
      <property name="digital-time-format" type="string" value="%H:%M"/>
      <property name="digital-date-format" type="string" value="%d/%m/%Y"/>
    </property>
    <property name="plugin-8" type="string" value="showdesktop"/>
  </property>
</channel>
XML

# Boton del menu Whisker con el logo de Alba (el 1 es el id del plugin).
mkdir -p config/includes.chroot/etc/xdg/xfce4/panel
cat > config/includes.chroot/etc/xdg/xfce4/panel/whiskermenu-1.rc <<'RC'
button-icon=/usr/share/pixmaps/alba-logo.svg
show-button-title=false
RC

# Pantalla de inicio de sesion con el fondo de Alba.
mkdir -p config/includes.chroot/etc/lightdm
cat > config/includes.chroot/etc/lightdm/lightdm-gtk-greeter.conf <<'CONF'
[greeter]
background=/usr/share/backgrounds/alba/alba-default.png
theme-name=Greybird
icon-theme-name=Papirus
font-name=Inter 10
CONF

# --- Construccion -----------------------------------------------------------
lb build 2>&1 | tee "$BUILD_DIR/build.log"

# --- Resultado --------------------------------------------------------------
ISO_SRC="$(find "$BUILD_DIR" -maxdepth 1 -name '*.iso' | head -n1 || true)"
if [ -n "$ISO_SRC" ]; then
  ISO_DST="$BUILD_DIR/alba-$EDITION-$(date +%Y%m%d).iso"
  mv "$ISO_SRC" "$ISO_DST"
  echo "Listo: $ISO_DST"
else
  echo "No se genero la ISO. Revisa $BUILD_DIR/build.log" >&2
  exit 1
fi
