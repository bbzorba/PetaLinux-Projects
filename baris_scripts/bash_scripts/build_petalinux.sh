#!/bin/bash

set -e

#################################################
# USER CONFIG
#################################################

PETALINUX_PATH=/home/bbzorba/Desktop/Embedded_Systems/PetaLinux
PROJECT_DIR=${PETALINUX_PATH}/xilinx-zc702-2025.2
IMG_DIR=${PROJECT_DIR}/images/linux

#################################################
# SOURCE PETALINUX
#################################################

echo "================================================="
echo "Sourcing PetaLinux"
echo "================================================="

source ${PETALINUX_PATH}/settings.sh

#################################################
# UBUNTU 24.04 APPARMOR FIX
#################################################

echo "================================================="
echo "Applying Ubuntu 24.04 AppArmor Fix"
echo "================================================="

sudo sysctl -w kernel.apparmor_restrict_unprivileged_userns=0 || true

#################################################
# ENTER PROJECT
#################################################

echo "================================================="
echo "Entering Project"
echo "================================================="

cd ${PROJECT_DIR}

#################################################
# OPTIONAL CLEAN
#################################################

# petalinux-build -c u-boot -x clean
# petalinux-build -c u-boot
# petalinux-build -x mrproper

#################################################
# BUILD
#################################################

echo "================================================="
echo "Building PetaLinux"
echo "================================================="

petalinux-build

#################################################
# VERIFY BUILD OUTPUTS
#################################################

echo "================================================="
echo "Verifying Build Outputs"
echo "================================================="

test -f ${IMG_DIR}/zynq_fsbl.elf || {
    echo "[ERROR] Missing zynq_fsbl.elf"
    exit 1
}

test -f ${IMG_DIR}/u-boot-dtb.elf || {
    echo "[ERROR] Missing u-boot-dtb.elf"
    exit 1
}

test -f ${IMG_DIR}/image.ub || {
    echo "[ERROR] Missing image.ub"
    exit 1
}

echo "[INFO] Required artifacts found."

#################################################
# PACKAGE BOOT.BIN
#################################################

echo "================================================="
echo "Packaging non-secure BOOT.BIN"
echo "================================================="
echo "FSBL + U-Boot only"
echo "No bitstream"
echo "No RSA"
echo "No Secure Boot"
echo "================================================="

BIF_FILE=/tmp/boot_nonsecure.bif

cat > ${BIF_FILE} << EOF
the_ROM_image:
{
    [bootloader] ${IMG_DIR}/zynq_fsbl.elf
    ${IMG_DIR}/u-boot-dtb.elf
}
EOF

echo "Generated BIF:"
cat ${BIF_FILE}

bootgen \
    -image ${BIF_FILE} \
    -arch zynq \
    -o ${IMG_DIR}/BOOT.BIN \
    -w on

test -f ${IMG_DIR}/BOOT.BIN || {
    echo "[ERROR] BOOT.BIN generation failed"
    exit 1
}

echo
echo "BOOT.BIN generated:"
ls -lh ${IMG_DIR}/BOOT.BIN

#################################################
# UPDATE SD CARD
#################################################

echo "================================================="
echo "Updating SD Card"
echo "================================================="

if lsblk /dev/sdb1 &>/dev/null; then

    MNT=$(mktemp -d)

    if sudo mount /dev/sdb1 ${MNT}; then

        echo "[INFO] Copying boot files..."

        sudo cp -v ${IMG_DIR}/BOOT.BIN ${MNT}/BOOT.BIN

        if [ -f ${IMG_DIR}/boot.scr ]; then
            sudo cp -v ${IMG_DIR}/boot.scr ${MNT}/boot.scr
        fi

        if [ -f ${IMG_DIR}/image.ub ]; then
            sudo cp -v ${IMG_DIR}/image.ub ${MNT}/image.ub
        fi

        if [ -f ${IMG_DIR}/system.dtb ]; then
            sudo cp -v ${IMG_DIR}/system.dtb ${MNT}/system.dtb
        fi

        sync

        sudo umount ${MNT}

        echo
        echo "[INFO] SD card updated successfully."

    else
        echo "[WARNING] Could not mount /dev/sdb1"
    fi

    rmdir ${MNT}

else

    echo "[INFO] SD card not detected."
    echo "[INFO] Skipping SD update."

fi

#################################################
# SUMMARY
#################################################

echo
echo "================================================="
echo "BUILD COMPLETE"
echo "================================================="

echo
echo "Generated files:"
ls -lh ${IMG_DIR}/BOOT.BIN
ls -lh ${IMG_DIR}/image.ub

echo
echo "Next steps:"
echo "  1. Set Z-Pi SW1-1=OFF SW1-2=OFF (JTAG mode)"
echo "  2. Power on board"
echo "  3. Flash:"
echo "       bash bash_scripts/flash_zpi_jtag.sh"
echo "  4. Set SW1-1=OFF SW1-2=ON (QSPI mode)"
echo "  5. Power cycle"
echo "  6. Open UART:"
echo "       bash bash_scripts/monitor_uart.sh"

echo "================================================="