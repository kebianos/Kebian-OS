#!/bin/bash
# Scritp vercion 1.0
set -e

# Build sin limpiar. para configuracion principal o 
if [ "$1" = "-b" ]; then
  cd build && lb config --distribution trixie --architectures amd64 --archive-areas "main contrib non-free non-free-firmware" --debootstrap-options "--include=ca-certificates,apt-transport-https,gnupg" --iso-application "KebianOS" --iso-preparer "KebianOS Team" --iso-publisher "KebianOS Team: https://kebianos.github.io/" --image-name "KebianOS"
  sudo lb build
fi

# La opcion "-c" se usa para solamente configurar sin compilar
if [ "$1" = "-c" ];then
  cd build && lb config --distribution trixie --architectures amd64 --archive-areas "main contrib non-free non-free-firmware" --debootstrap-options "--include=ca-certificates,apt-transport-https,gnupg" --iso-application "KebianOS" --iso-preparer "KebianOS Team" --iso-publisher "KebianOS Team: https://kebianos.github.io/" --image-name "KebianOS"
fi

#Build limpio. 
if [ "$1" = "-l" ]; then
  cd build && sudo lb clean
  cd build && lb config --distribution trixie --architectures amd64 --archive-areas "main contrib non-free non-free-firmware" --debootstrap-options "--include=ca-certificates,apt-transport-https,gnupg" --iso-application "KebianOS" --iso-preparer "KebianOS Team" --iso-publisher "KebianOS Team: https://kebianos.github.io/" --image-name "KebianOS"
  sudo lb build
fi

#Build Purgado.
if [ "$1" = "-p" ]; then
  cd build && sudo lb clean --purge
  cd build && lb config --distribution trixie --architectures amd64 --archive-areas "main contrib non-free non-free-firmware" --debootstrap-options "--include=ca-certificates,apt-transport-https,gnupg" --iso-application "KebianOS" --iso-preparer "KebianOS Team" --iso-publisher "KebianOS Team: https://kebianos.github.io/" --image-name "KebianOS"
  sudo lb build
fi