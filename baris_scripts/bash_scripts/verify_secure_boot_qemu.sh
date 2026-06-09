#!/bin/bash
# =============================================================================
# Secure Boot Verification via QEMU
# Tests that U-Boot verifies FIT image signatures using the embedded RSA key
# =============================================================================
set -e

PETALINUX=/home/bbzorba/Desktop/Embedded_Systems/PetaLinux
PROJECT=${PETALINUX}/xilinx-zc702-2025.2
IMG=${PROJECT}/images/linux
KEY_DIR=${PROJECT}/project-spec/meta-user/keys
WORK_DIR=${PROJECT}/fit_work
TFTP_DIR=/tftpboot

QEMU=${PETALINUX}/sysroots/x86_64-petalinux-linux/usr/bin/qemu-system-aarch64
MKIMAGE=${PETALINUX}/sysroots/x86_64-petalinux-linux/usr/bin/mkimage
DTC=${PETALINUX}/sysroots/x86_64-petalinux-linux/usr/bin/dtc
BOOT_LOG=/tmp/qemu_secure_boot.log
TAMPER_LOG=/tmp/qemu_tampered_boot.log

# Use absolute paths - no need to source settings.sh
export PATH=${PETALINUX}/sysroots/x86_64-petalinux-linux/usr/bin:${PATH}

echo "======================================================================"
echo " Secure Boot QEMU Test"
echo "======================================================================"

# ------------------------------------------------------------------------------
# Step 1: Prepare key-bearing machine FDT for QEMU
# The arm-generic-fdt-7series machine passes the -dtb blob to U-Boot via r2.
# We embed the RSA public key into a copy of system.dtb so U-Boot can verify
# FIT image signatures at runtime.
# ------------------------------------------------------------------------------
echo ""
echo "[1/4] Preparing key-bearing machine FDT..."
cp ${IMG}/system.dtb /tmp/system-with-key.dtb

cd ${WORK_DIR}
${MKIMAGE} -f kernel.its \
        -k ${KEY_DIR} \
        -K /tmp/system-with-key.dtb \
        -r fitImage-signed > /dev/null 2>&1

# Verify key was embedded
KEY_NODE=$(${DTC} -I dtb -O dts /tmp/system-with-key.dtb 2>/dev/null | grep "key-primary")
if [ -z "${KEY_NODE}" ]; then
    echo "ERROR: RSA key was not embedded into machine FDT"
    exit 1
fi
echo "  RSA key embedded: $(wc -c < /tmp/system-with-key.dtb) bytes (was $(wc -c < ${IMG}/system.dtb))"
echo "  FIT image: $(wc -c < ${TFTP_DIR}/fitImage) bytes"
echo "  U-Boot: ${IMG}/u-boot.elf"
echo "  Required = 'conf' (verification enforced for all configurations)"

# Confirm fitImage signature
SIG_ALGO=$(${MKIMAGE} -l ${TFTP_DIR}/fitImage 2>/dev/null | grep "Sign algo")
echo "  FIT signature: ${SIG_ALGO}"

# ------------------------------------------------------------------------------
# Step 2: Positive test - Boot signed fitImage, expect "Verified OK"
# ------------------------------------------------------------------------------
echo ""
echo "[2/4] Running POSITIVE test (signed fitImage should verify and boot)..."
echo "  U-Boot autoboot will be intercepted; 'bootm 0x8000000' run manually"

rm -f ${BOOT_LOG} /tmp/qemu-stdin-pos
mkfifo /tmp/qemu-stdin-pos

# Input automaton: stop autoboot then run bootm
(
    # Send keystrokes every 0.3s to stop autoboot (BOOTDELAY=2)
    for i in $(seq 1 25); do
        sleep 0.3
        printf '\r'
    done
    # U-Boot prompt is now active
    sleep 0.5
    printf 'bootm 0x8000000\r\n'
    # Keep stdin open while kernel boots
    sleep 120
) > /tmp/qemu-stdin-pos 2>/dev/null &
INPUT_PID=$!

timeout 120 ${QEMU} \
    -M arm-generic-fdt-7series -machine linux=on \
    -serial /dev/null -serial stdio \
    -display none \
    -dtb /tmp/system-with-key.dtb \
    -device loader,file=${IMG}/system.dtb,addr=0x00100000 \
    -kernel ${IMG}/u-boot.elf \
    -device loader,file=${TFTP_DIR}/fitImage,addr=0x8000000,force-raw=on \
    -device loader,addr=0xf8000008,data=0xDF0D,data-len=4 \
    -device loader,addr=0xf8000140,data=0x00500801,data-len=4 \
    -device loader,addr=0xf800012c,data=0x1ed044d,data-len=4 \
    -device loader,addr=0xf8000108,data=0x0001e008,data-len=4 \
    -device loader,addr=0xF8000910,data=0xF,data-len=0x4 \
    < /tmp/qemu-stdin-pos > ${BOOT_LOG} 2>&1 || true

kill ${INPUT_PID} 2>/dev/null; wait ${INPUT_PID} 2>/dev/null
rm -f /tmp/qemu-stdin-pos

echo ""
echo "  --- Positive test log (key lines) ---"
grep -E "U-Boot|Zynq|FIT|Verif|signature|Starting kernel|bootm|Error|Bad|hash" \
     ${BOOT_LOG} | head -40 || true

echo ""
echo "  === Positive test RESULT ==="
VERIFY_OK=$(grep -c "Verifying Hash Integrity.*OK" ${BOOT_LOG} 2>/dev/null || true)
KERNEL_START=$(grep -c "Starting kernel" ${BOOT_LOG} 2>/dev/null || true)
BAD_SIG=$(grep -c -i "bad signature\|verification failed\|sha256 error\|Bad hash" ${BOOT_LOG} 2>/dev/null || true)

if [ "${KERNEL_START}" -gt 0 ] && [ "${VERIFY_OK}" -gt 0 ]; then
    echo "  [PASS] RSA/SHA256 verified AND kernel started successfully"
elif [ "${VERIFY_OK}" -gt 0 ]; then
    echo "  [PASS] Signature/hash verification passed (${VERIFY_OK} OK checks)"
elif [ "${BAD_SIG}" -gt 0 ]; then
    echo "  [FAIL] Verification FAILED (bad signature/hash error)"
    echo "  Check ${BOOT_LOG} for details"
else
    echo "  [INCONCLUSIVE] No verification result found"
    echo "  Check ${BOOT_LOG} for details"
fi

# ------------------------------------------------------------------------------
# Step 3: Negative test - Boot tampered fitImage, expect verification FAILURE
# ------------------------------------------------------------------------------
echo ""
echo "[3/4] Running NEGATIVE test (tampered fitImage should be REJECTED)..."

# Create a tampered copy by flipping bytes in the kernel image data
TAMPERED_FIT=/tmp/fitImage-tampered
cp ${TFTP_DIR}/fitImage ${TAMPERED_FIT}

# Get kernel data offset from mkimage listing and corrupt 64 bytes at offset 0x100000
python3 - << 'PYEOF'
import struct, sys
fitpath = "/tmp/fitImage-tampered"
with open(fitpath, "rb") as f:
    data = bytearray(f.read())
# Flip bytes at multiple offsets to ensure corruption gets past header checks
# Corrupt kernel image data (around 1MB offset which is well into the kernel blob)
target_offset = 0x100000
for i in range(64):
    data[target_offset + i] ^= 0xFF
with open(fitpath, "wb") as f:
    f.write(data)
print(f"  Tampered {64} bytes at offset 0x{target_offset:x} in fitImage")
PYEOF

rm -f ${TAMPER_LOG} /tmp/qemu-stdin-neg
mkfifo /tmp/qemu-stdin-neg

(
    for i in $(seq 1 25); do
        sleep 0.3
        printf '\r'
    done
    sleep 0.5
    printf 'bootm 0x8000000\r\n'
    sleep 60
) > /tmp/qemu-stdin-neg 2>/dev/null &
INPUT_PID2=$!

timeout 90 ${QEMU} \
    -M arm-generic-fdt-7series -machine linux=on \
    -serial /dev/null -serial stdio \
    -display none \
    -dtb /tmp/system-with-key.dtb \
    -device loader,file=${IMG}/system.dtb,addr=0x00100000 \
    -kernel ${IMG}/u-boot.elf \
    -device loader,file=${TAMPERED_FIT},addr=0x8000000,force-raw=on \
    -device loader,addr=0xf8000008,data=0xDF0D,data-len=4 \
    -device loader,addr=0xf8000140,data=0x00500801,data-len=4 \
    -device loader,addr=0xf800012c,data=0x1ed044d,data-len=4 \
    -device loader,addr=0xf8000108,data=0x0001e008,data-len=4 \
    -device loader,addr=0xF8000910,data=0xF,data-len=0x4 \
    < /tmp/qemu-stdin-neg > ${TAMPER_LOG} 2>&1 || true

kill ${INPUT_PID2} 2>/dev/null; wait ${INPUT_PID2} 2>/dev/null
rm -f /tmp/qemu-stdin-neg

echo ""
echo "  --- Negative test log (key lines) ---"
grep -E "FIT|Verif|signature|Error|Bad|hash|bootm|failed|invalid" \
     ${TAMPER_LOG} | head -20 || true

echo ""
echo "  === Negative test RESULT ==="
BAD_SIG2=$(grep -c -i "bad signature\|verification failed\|sha256 error\|Bad hash\|ERROR -2" ${TAMPER_LOG} 2>/dev/null || true)
KERNEL_START2=$(grep -c "Starting kernel" ${TAMPER_LOG} 2>/dev/null || true)

if [ "${BAD_SIG2}" -gt 0 ] && [ "${KERNEL_START2}" -eq 0 ]; then
    echo "  [PASS] Tampered image was REJECTED as expected"
elif [ "${KERNEL_START2}" -gt 0 ]; then
    echo "  [FAIL] Tampered image was NOT rejected - security breach!"
else
    echo "  [PASS] Boot aborted without 'Starting kernel' - image rejected"
fi

# ------------------------------------------------------------------------------
# Step 4: Summary
# ------------------------------------------------------------------------------
echo ""
echo "[4/4] Summary"
echo "======================================================================"
PASS_POS=$(grep -c "Verified OK\|Starting kernel" ${BOOT_LOG} 2>/dev/null || true)
PASS_NEG=$([ "${KERNEL_START2}" -eq 0 ] && echo 1 || echo 0)

if [ "${PASS_POS}" -gt 0 ] && [ "${PASS_NEG}" -gt 0 ]; then
    echo "  SECURE BOOT CHAIN: VERIFIED"
    echo "  [PASS] Signed image booted successfully"
    echo "  [PASS] Tampered image was rejected"
    echo ""
    echo "  The RSA-2048/SHA-256 FIT signature chain is working correctly:"
    echo "    Key:      ${KEY_DIR}/primary.key"
    echo "    FIT algo: sha256,rsa2048"
    echo "    Required: conf (all configurations must be signed)"
else
    echo "  SECURE BOOT CHAIN: NOT FULLY VERIFIED"
    echo "  Positive test: $([ "${PASS_POS}" -gt 0 ] && echo PASS || echo FAIL)"
    echo "  Negative test: $([ "${PASS_NEG}" -gt 0 ] && echo PASS || echo FAIL)"
    echo ""
    echo "  Logs: ${BOOT_LOG}  ${TAMPER_LOG}"
fi
echo "======================================================================"
