# Alba

> Tu nuevo comienzo en Linux.

Alba es una distribución Linux basada en Debian, ligera, fácil de instalar y lista para jugar. Está pensada para quien viene de Windows, macOS u otros sistemas.

**Estado:** versión Beta 1.0. La ISO todavía está pendiente de publicación. El detalle del avance está en `MISION-VISION.md`.

## Características
- Debian estable (trixie) + XFCE + instalador Calamares
- Flatpak y Flathub activados de fábrica
- Escritorio con tema Greybird, iconos Papirus, fondo y logo de Alba
- Panel inferior estilo Windows (menú Whisker, ventanas, bandeja y reloj)
- Acceso directo "Instalar" en el escritorio de la sesión en vivo
- Edición Gamer: Steam, Lutris, Wine, GameMode, MangoHud, Gamescope y driver NVIDIA

## Planeado
- Selector de estilo: Windows, macOS o clásico
- Asistente de voz local ("Oye Alba")
- Proton-GE preinstalado
- Kernel y Mesa desde backports por defecto

## Requisitos para construir la ISO
- Debian 12/13 (recomendado) o Ubuntu reciente, con permisos de root
- Conexión a internet
- Al menos 15 GB libres, en un sistema de archivos ext4
  (no uses carpetas compartidas de VirtualBox ni NTFS)

## Cómo construir la ISO

```bash
sudo apt update && sudo apt install live-build
chmod +x build.sh
sudo ./build.sh          # edición normal
sudo ./build.sh gamer    # edición Gamer
```

La ISO queda en la carpeta `build/` con el nombre `alba-normal-FECHA.iso` o `alba-gamer-FECHA.iso`. El registro completo del proceso se guarda en `build/build.log`.



## Si el build falla
Revisa las últimas líneas de `build/build.log`. Los paquetes de la edición Gamer se instalan uno por uno, así que si alguno no existe solo se muestra un aviso (`AVISO: no se pudo instalar ...`) y el build continúa.


## Contribuir
Pronto habrá guía de contribución, plantillas de reportes y una comunidad abierta. La ISO de la versión Beta 1.0 todavía está pendiente de publicación.



