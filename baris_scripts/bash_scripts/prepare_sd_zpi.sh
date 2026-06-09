#!/bin/bash

set -e

#################################################
# SIMPLE Z-Pi SD PREP (CLEAN VERSION)
#################################################

SD_DEV=/dev/sdb
IMG_DIR=/home/bbzorba/Desktop/Embedded_Systems/PetaLinux/xilinx-zc702-2025.2/images/linux

echo "=================================================="
echo " Simple Z-Pi SD Preparation"
echo " Device: ${SD_DEV}"
echo "=================================================="

# Safety check
if [[ "${SD_DEV}" == *nvme* ]]; then
    echo "ERROR: Refusing NVMe device"
    exit 1
fi

# Check required files (ONLY what U-Boot actually needs)
for f in BOOT.BIN image.ub; do
    test -f "${IMG_DIR}/${f}" || {
        echo "ERROR: Missing ${f}"
        exit 1
    }
done

echo ""
echo "Files to copy:"
ls -lh ${IMG_DIR}/BOOT.BIN ${IMG_DIR}/image.ub 2>/dev/null || true
echo ""

read -rp "This will WIPE ${SD_DEV}. Type 'yes': " CONFIRM
[[ "${CONFIRM}" == "yes" ]] || exit 0

#################################################
# Unmount
#################################################

echo "Unmounting..."
for part in $(lsblk -lnp -o NAME ${SD_DEV} | tail -n +2); do
    sudo umount "$part" 2>/dev/null || true
done

sleep 1

#################################################
# Recreate single FAT32 partition
#################################################

echo "Repartitioning..."
sudo parted -s ${SD_DEV} mklabel msdos
sudo parted -s ${SD_DEV} mkpart primary fat32 1MiB 100%
sudo parted -s ${SD_DEV} set 1 boot on

sleep 1

echo "Formatting..."
sudo mkfs.vfat -F 32 -n ZPIBOOT ${SD_DEV}1

#################################################
# Mount and copy
#################################################

MNT=$(mktemp -d)
sudo mount ${SD_DEV}1 ${MNT}

echo "Copying boot files..."

sudo cp -v ${IMG_DIR}/BOOT.BIN ${MNT}/
sudo cp -v ${IMG_DIR}/image.ub ${MNT}/

# Optional boot script
if [ -f ${IMG_DIR}/boot.scr ]; then
    sudo cp -v ${IMG_DIR}/boot.scr ${MNT}/
fi

sync

echo "Unmounting..."
sudo umount ${MNT}
rmdir ${MNT}

sync

echo ""
echo "=================================================="
echo " SD READY (CLEAN VERSION)"
echo "=================================================="
echo ""
echo "Copied:"
echo "  BOOT.BIN"
echo "  image.ub"
echo "  boot.scr (if present)"
echo ""
echo "Boot flow:"
echo "  FSBL (from BOOT.BIN)"
echo "  → U-Boot"
echo "  → loads image.ub from SD"
echo "=================================================="