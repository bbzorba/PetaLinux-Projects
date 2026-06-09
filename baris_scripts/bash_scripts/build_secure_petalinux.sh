#!/bin/bash

set -e

#################################################
# USER CONFIG
#################################################

PETALINUX_PATH=/home/bbzorba/Desktop/Embedded_Systems/PetaLinux
PROJECT_DIR=${PETALINUX_PATH}/xilinx-zc702-2025.2

KEY_DIR=${PROJECT_DIR}/project-spec/meta-user/keys

KERNEL_ITS=${PROJECT_DIR}/project-spec/meta-user/recipes-kernel/linux/files/kernel.its

IMG_DIR=${PROJECT_DIR}/images/linux

# Hardware description exported from Vivado as XSA (File → Export Hardware Platform → Fixed XSA + Include Bitstream)
Z_PI_XSA=${PROJECT_DIR}/zc702_BSP/z-pi.xsa

TFTP_DIR=/tftpboot

#################################################
# SOURCE PetaLinux
#################################################

source ${PETALINUX_PATH}/settings.sh

cd ${PROJECT_DIR}

#################################################
# RE-TARGET HARDWARE
#################################################

if [[ -n "${Z_PI_XSA}" ]]; then
    if [[ ! -f "${Z_PI_XSA}" ]]; then
        echo "ERROR: XSA not found: ${Z_PI_XSA}"
        echo "  In Vivado: File → Export Hardware Platform → Fixed, Include Bitstream → save as z-pi.xsa"
        exit 1
    fi
    echo "Re-targeting hardware to Z-Pi XSA: ${Z_PI_XSA}"
    petalinux-config --get-hw-description="${Z_PI_XSA}" --silentconfig
fi

#################################################
# CLEAN OLD ARTIFACTS
#################################################

echo "Cleaning old artifacts..."

rm -f ${IMG_DIR}/fitImage
rm -f ${TFTP_DIR}/fitImage
rm -f ${TFTP_DIR}/BOOT.BIN

#################################################
# BUILD SYSTEM
#################################################

echo "Building PetaLinux..."
petalinux-build

#################################################
# VERIFY REQUIRED FILES
#################################################

echo "Checking outputs..."

test -f ${IMG_DIR}/zImage
test -f ${IMG_DIR}/system.dtb
test -f ${IMG_DIR}/rootfs.cpio.gz.u-boot
test -f ${KERNEL_ITS}

#################################################
# PREP WORKDIR
#################################################

WORK_DIR=${PROJECT_DIR}/fit_work
rm -rf ${WORK_DIR}
mkdir -p ${WORK_DIR}

cp ${IMG_DIR}/zImage ${WORK_DIR}/zImage
cp ${IMG_DIR}/system.dtb ${WORK_DIR}/
cp ${IMG_DIR}/rootfs.cpio.gz.u-boot ${WORK_DIR}/rootfs.cpio.gz
cp ${KERNEL_ITS} ${WORK_DIR}/kernel.its

# Extract standalone u-boot.dtb from u-boot-dtb.bin
# (bbappend embeds RSA key into DTB during build; it is not deployed separately)
UBOOT_BIN_SIZE=$(wc -c < ${IMG_DIR}/u-boot.bin)
dd if=${IMG_DIR}/u-boot-dtb.bin bs=1 skip=${UBOOT_BIN_SIZE} of=${IMG_DIR}/u-boot.dtb 2>/dev/null
echo "Extracted u-boot.dtb: $(wc -c < ${IMG_DIR}/u-boot.dtb) bytes"

#################################################
# BUILD FIT IMAGE
#################################################

echo "Generating FIT..."

pushd ${WORK_DIR} > /dev/null

mkimage -f kernel.its \
        -k ${KEY_DIR} \
        -K ${IMG_DIR}/u-boot.dtb \
        -r \
        fitImage

# Reconstruct u-boot-dtb.bin with the now key-confirmed DTB
UBOOT_BIN_SIZE=$(wc -c < ${IMG_DIR}/u-boot.bin)
dd if=${IMG_DIR}/u-boot-dtb.bin bs=1 count=${UBOOT_BIN_SIZE} of=${IMG_DIR}/u-boot-nodtb.bin 2>/dev/null
cat ${IMG_DIR}/u-boot-nodtb.bin ${IMG_DIR}/u-boot.dtb > ${IMG_DIR}/u-boot-dtb.bin
rm -f ${IMG_DIR}/u-boot-nodtb.bin
echo "Rebuilt u-boot-dtb.bin: $(wc -c < ${IMG_DIR}/u-boot-dtb.bin) bytes"

popd > /dev/null

cp -v ${IMG_DIR}/u-boot-dtb.bin ${TFTP_DIR}/u-boot-dtb.bin

mv ${WORK_DIR}/fitImage ${IMG_DIR}/

#################################################
# BUILD BOOT.BIN (FIXED PATH ISSUE)
#################################################

echo "Generating BOOT.BIN..."

# Use Z-Pi bitstream extracted from XSA (images/linux/system.bit is the stale ZC702 one)
Z_PI_BIT=$(find ${PROJECT_DIR}/components/plnx_workspace/device-tree/device-tree -name "*.bit" | head -1)
if [[ -z "${Z_PI_BIT}" ]]; then
    echo "WARNING: Z-Pi bitstream not found in workspace; falling back to images/linux/system.bit"
    Z_PI_BIT=${IMG_DIR}/system.bit
fi
echo "Using bitstream: ${Z_PI_BIT}"

# u-boot-dtb.elf contains U-Boot + DTB with RSA key already embedded by bbappend
petalinux-package boot \
    --force \
    --fsbl ${IMG_DIR}/zynq_fsbl.elf \
    --fpga ${Z_PI_BIT} \
    --u-boot ${IMG_DIR}/u-boot-dtb.elf \
    --bif ${PROJECT_DIR}/project-spec/meta-user/boot/boot.bif

#################################################
# DEPLOY TO TFTP (IMPORTANT FIX)
#################################################

echo "Deploying to TFTP..."

mkdir -p ${TFTP_DIR}

cp -v ${IMG_DIR}/fitImage ${TFTP_DIR}/
cp -v ${IMG_DIR}/BOOT.BIN ${TFTP_DIR}/
cp -v ${IMG_DIR}/image.ub ${TFTP_DIR}/ || true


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

        if [ -f ${IMG_DIR}/fitImage ]; then
            sudo cp -v ${IMG_DIR}/fitImage ${MNT}/fitImage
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
ls -lh ${IMG_DIR}/fitImage
ls -lh ${IMG_DIR}/BOOT.BIN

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