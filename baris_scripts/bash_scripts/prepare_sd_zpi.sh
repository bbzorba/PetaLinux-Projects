#!/bin/bash

set -e

#################################################
# Z-Pi SD card preparation script
#
# Wipes /dev/sdb and creates one FAT32 partition
# containing the files U-Boot needs to boot Linux:
#   boot.scr   - U-Boot boot script (looks for image.ub)
#   image.ub   - signed FIT image (kernel + DTB + initramfs rootfs)
#   system.dtb - board device tree blob
#
# Boot chain:
#   QSPI (SW1-1=OFF, SW1-2=ON) -> BOOT.BIN -> U-Boot
#   U-Boot -> mmc0 FAT -> image.ub -> Linux
#################################################

SD_DEV=/dev/sdb
IMG_DIR=/home/bbzorba/Desktop/Embedded_Systems/PetaLinux/xilinx-zc702-2025.2/images/linux

echo "=================================================="
echo " Z-Pi SD Card Preparation"
echo " Device  : ${SD_DEV}  ($(lsblk -dn -o SIZE ${SD_DEV}))"
echo " Source  : ${IMG_DIR}"
echo "=================================================="
echo ""

# Safety check — make sure this is the uSD card reader, not an NVMe
MODEL=$(lsblk -dn -o MODEL ${SD_DEV} 2>/dev/null || echo "unknown")
echo "Device model: ${MODEL}"
if [[ "${SD_DEV}" == *nvme* ]]; then
    echo "ERROR: SD_DEV points to an NVMe — refusing to proceed."
    exit 1
fi

# Verify source files exist
for f in fitImage boot.scr system.dtb; do
    test -f "${IMG_DIR}/${f}" || { echo "ERROR: ${IMG_DIR}/${f} not found — run build_secure_petalinux.sh first"; exit 1; }
done

echo "Files to write:"
ls -lh ${IMG_DIR}/fitImage ${IMG_DIR}/boot.scr ${IMG_DIR}/system.dtb
echo ""

read -rp "WARNING: This will WIPE ${SD_DEV} completely. Type 'yes' to continue: " CONFIRM
[[ "${CONFIRM}" == "yes" ]] || { echo "Aborted."; exit 0; }

#################################################
# Unmount all partitions on the device
#################################################
echo "Unmounting partitions..."
for part in $(lsblk -lnp -o NAME ${SD_DEV} | tail -n +2); do
    sudo umount "${part}" 2>/dev/null && echo "  Unmounted ${part}" || true
done
sleep 1

#################################################
# Repartition: MBR + one FAT32 partition
# Starting at 4MiB for alignment
#################################################
echo "Partitioning ${SD_DEV}..."
sudo parted -s "${SD_DEV}" mklabel msdos
sudo parted -s "${SD_DEV}" mkpart primary fat32 4MiB 100%
sudo parted -s "${SD_DEV}" set 1 boot on
sleep 1

#################################################
# Format as FAT32
#################################################
echo "Formatting ${SD_DEV}1 as FAT32..."
sudo mkfs.vfat -F 32 -n "ZPIBOOT" "${SD_DEV}1"
sleep 1

#################################################
# Copy files
#################################################
MNT=$(mktemp -d)
echo "Mounting ${SD_DEV}1 at ${MNT}..."
sudo mount "${SD_DEV}1" "${MNT}"

echo "Copying files..."
# boot.scr — U-Boot boot script
sudo cp -v "${IMG_DIR}/boot.scr"  "${MNT}/boot.scr"
# image.ub  — boot.scr looks for this name specifically
sudo cp -v "${IMG_DIR}/fitImage"  "${MNT}/image.ub"
# system.dtb — board DTB (fallback if needed)
sudo cp -v "${IMG_DIR}/system.dtb" "${MNT}/system.dtb"

echo ""
echo "SD card contents:"
ls -lh "${MNT}/"

sudo umount "${MNT}"
rmdir "${MNT}"
sync

echo ""
echo "=================================================="
echo " SD card ready."
echo ""
echo " Next steps:"
echo "   1. Insert SD card into Z-Pi J1 (microSD slot)"
echo "   2. Set boot mode to QSPI:"
echo "      SW1-1 = OFF,  SW1-2 = ON"
echo "   3. Connect UART (USBC2 'USART' port):"
echo "      picocom -b 115200 /dev/ttyUSB0"
echo "   4. Power on the board with 24V DC"
echo "   5. Watch U-Boot load image.ub from SD and boot Linux"
echo "=================================================="
