#!/bin/bash
# Script version 2.0
set -e

# Build sin limpiar. para configuracion principal o 
if [ "$1" = "-b" ]; then
  lb config --distribution trixie --architectures amd64 --archive-areas "main contrib non-free non-free-firmware" --debootstrap-options "--include=ca-certificates,apt-transport-https,gnupg" --iso-application "KebianOS" --iso-preparer "KebianOS Team" --iso-publisher "KebianOS Team: https://kebianos.github.io/" --image-name "KebianOS"
  sudo lb build
fi

# La opcion "-c" se usa para solamente configurar sin compilar
if [ "$1" = "-c" ];then
  lb config --distribution trixie --architectures amd64 --archive-areas "main contrib non-free non-free-firmware" --debootstrap-options "--include=ca-certificates,apt-transport-https,gnupg" --iso-application "KebianOS" --iso-preparer "KebianOS Team" --iso-publisher "KebianOS Team: https://kebianos.github.io/" --image-name "KebianOS"
fi

#Build limpio. 
if [ "$1" = "-l" ]; then
  sudo lb clean
  lb config --distribution trixie --architectures amd64 --archive-areas "main contrib non-free non-free-firmware" --debootstrap-options "--include=ca-certificates,apt-transport-https,gnupg" --iso-application "KebianOS" --iso-preparer "KebianOS Team" --iso-publisher "KebianOS Team: https://kebianos.github.io/" --image-name "KebianOS"
  sudo lb build
fi

#Build Purgado.
if [ "$1" = "-p" ]; then
  sudo lb clean --purge
  lb config --distribution trixie --architectures amd64 --archive-areas "main contrib non-free non-free-firmware" --debootstrap-options "--include=ca-certificates,apt-transport-https,gnupg" --iso-application "KebianOS" --iso-preparer "KebianOS Team" --iso-publisher "KebianOS Team: https://kebianos.github.io/" --image-name "KebianOS"
  sudo lb build
fi