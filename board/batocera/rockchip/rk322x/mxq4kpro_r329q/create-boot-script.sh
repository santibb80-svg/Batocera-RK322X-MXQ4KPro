#!/bin/bash
set -e

HOST_DIR=$1
BOARD_DIR=$2
BUILD_DIR=$3
BINARIES_DIR=$4
TARGET_DIR=$5
BATOCERA_BINARIES_DIR=$6

BOOT_DIR="${BATOCERA_BINARIES_DIR}/boot"

mkdir -p "${BOOT_DIR}/boot"
mkdir -p "${BOOT_DIR}/extlinux"

# Kernel ARM32
cp "${BINARIES_DIR}/zImage" \
   "${BOOT_DIR}/boot/linux"

# Initramfs
cp "${BINARIES_DIR}/initrd.lz4" \
   "${BOOT_DIR}/boot/initrd.lz4"

# Batocera system and update utility
cp "${BINARIES_DIR}/rootfs.squashfs" \
   "${BOOT_DIR}/boot/batocera.update"

cp "${BINARIES_DIR}/rufomaculata" \
   "${BOOT_DIR}/boot/rufomaculata.update"

# RK3228 MXQ4K Pro R329q device tree
cp "${BINARIES_DIR}/rk322x-box-mxq4kpro_r329q.dtb" \
   "${BOOT_DIR}/boot/rk322x-box-mxq4kpro_r329q.dtb"

# Extlinux configuration
cp "${BOARD_DIR}/boot/extlinux.conf" \
   "${BOOT_DIR}/extlinux/extlinux.conf"

exit 0
