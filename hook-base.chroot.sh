#!/bin/sh
# Se ejecuta dentro del chroot al final de la construccion (todas las ediciones).
set -e

# Activar Flathub (no detiene el build si falla)
if command -v flatpak >/dev/null 2>&1; then
  flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo \
    || echo "AVISO: no se pudo agregar Flathub"
fi

# Acceso directo del instalador en el escritorio del usuario en vivo.
# El nombre del .desktop depende del paquete, asi que se prueban dos.
mkdir -p /etc/skel/Desktop
for f in install-debian.desktop calamares.desktop; do
  if [ -f "/usr/share/applications/$f" ]; then
    cp "/usr/share/applications/$f" /etc/skel/Desktop/install-alba.desktop
    chmod +x /etc/skel/Desktop/install-alba.desktop
    break
  fi
done

# Nombre del sistema (se conserva ID=debian para que las herramientas funcionen)
sed -i --follow-symlinks 's/^PRETTY_NAME=.*/PRETTY_NAME="Alba (basado en Debian 13)"/' /etc/os-release \
  || echo "AVISO: no se pudo cambiar el nombre en os-release"

exit 0
