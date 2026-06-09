#!/bin/bash

set -e

#################################################
# USER CONFIG
#################################################

PETALINUX_PATH=/home/bbzorba/Desktop/Embedded_Systems/PetaLinux
PROJECT_DIR=${PETALINUX_PATH}/xilinx-zc702-2025.2
IMG_DIR=${PROJECT_DIR}/images/linux

BOOTBIN=${IMG_DIR}/BOOT.BIN
FSBL=${IMG_DIR}/zynq_fsbl.elf

#################################################
# PetaLinux environment
#################################################

source ${PETALINUX_PATH}/settings.sh
cd ${PROJECT_DIR}

#################################################
# CHECK FILES
#################################################

echo "Checking boot artifacts..."

test -f ${BOOTBIN} || { echo "BOOT.BIN missing — run build_secure_petalinux.sh first"; exit 1; }
test -f ${FSBL}    || { echo "zynq_fsbl.elf missing — run build_secure_petalinux.sh first"; exit 1; }

echo "Using:"
echo "  BOOT.BIN : ${BOOTBIN} ($(wc -c < ${BOOTBIN}) bytes)"
echo "  FSBL     : ${FSBL}"

#################################################
# FLASH via JTAG using program_flash (standalone tool)
# Works with Xilinx Platform Cable USB II (03fd:0013)
# Z-Pi uses W25Q128FVSG QSPI flash (16 MB, single-die x4)
#
# program_flash is a standalone binary (NOT an XSCT Tcl command).
# It internally:
#   1. Connects to the Zynq-7000 PS via JTAG
#   2. Downloads the FSBL into OCM and runs it (initialises DDR3)
#   3. Writes BOOT.BIN to QSPI flash starting at offset 0x0
#   4. Verifies every written byte (-verify flag)
#################################################

PROGRAM_FLASH=${PETALINUX_PATH}/components/xsct/bin/program_flash

echo "Programming QSPI flash via JTAG..."
echo "(This takes ~2 minutes — do not disconnect the cable)"
echo ""

# Capture output so we can detect the boot mode error and give a clear message.
# program_flash exits non-zero on any failure, but the reason matters.
FLASH_LOG=$(mktemp /tmp/program_flash_XXXXXX.log)
set +e
${PROGRAM_FLASH} \
    -f "${BOOTBIN}" \
    -fsbl "${FSBL}" \
    -flash_type qspi-x4-single \
    -verify 2>&1 | tee "${FLASH_LOG}"
FLASH_EXIT=${PIPESTATUS[0]}
set -e

if [[ ${FLASH_EXIT} -ne 0 ]]; then
    echo ""
    if grep -q "boot mode is SD\|boot mode is NAND\|boot mode is NOR\|BOOT_MODE REG" "${FLASH_LOG}" 2>/dev/null; then
        echo "================================================================"
        echo " FAILED: Wrong boot mode on the Z-Pi board."
        echo ""
        echo " program_flash requires JTAG boot mode."
        echo " The board is currently in SD/NAND/NOR boot mode."
        echo ""
        echo " Fix:"
        echo "   1. Set SW1-1 = OFF,  SW1-2 = OFF  (JTAG boot mode)"
        echo "   2. Power-cycle the board"
        echo "   3. Run this script again"
        echo "   4. After flashing, set SW1-1 = OFF, SW1-2 = ON  (QSPI)"
        echo "   5. Power-cycle to boot from flash"
        echo "================================================================"
    else
        echo "ERROR: Flash operation failed (see output above)."
    fi
    rm -f "${FLASH_LOG}"
    exit 1
fi

rm -f "${FLASH_LOG}"
echo ""
echo "FLASH PROGRAMMING COMPLETE"

echo ""
echo "===================================================="
echo " Flash complete. Next steps:"
echo "   1. Set Z-Pi boot mode to QSPI:"
echo "      SW1-1 = OFF,  SW1-2 = ON"
echo "   2. Power-cycle the board"
echo "   3. Open UART console:"
echo "      picocom -b 115200 /dev/ttyUSB0"
echo "===================================================="
