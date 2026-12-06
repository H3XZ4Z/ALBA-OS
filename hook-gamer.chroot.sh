#!/bin/sh
# Se ejecuta dentro del chroot solo en la edicion Gamer.
# Habilita i386 y luego instala paquetes de 32 bits y extras, uno por uno:
# si alguno no existe o falla, se avisa pero el build continua.
set -e
export DEBIAN_FRONTEND=noninteractive

dpkg --add-architecture i386
apt-get update

# Aceptar la licencia de Steam de forma automatica
echo "steam steam/question select I AGREE" | debconf-set-selections
echo "steam steam/license note" | debconf-set-selections

for pkg in \
  nvidia-driver \
  steam-installer \
  libgl1-mesa-dri:i386 \
  libvulkan1:i386 \
  mesa-vulkan-drivers:i386 \
  lutris \
  gamemode \
  mangohud \
  gamescope \
  wine \
  wine64 \
  libwine:i386
do
  apt-get install -y --no-install-recommends "$pkg" \
    || echo "AVISO: no se pudo instalar $pkg"
done

apt-get clean
exit 0
