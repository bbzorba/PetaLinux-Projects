#!/bin/bash

#################################################
# Z-Pi UART monitor
# Connects to the CH340N on USBC2 (labelled USART)
# at 115200 8N1 and logs output to a timestamped file.
#
# Usage:
#   bash monitor_uart.sh            # default /dev/ttyUSB0
#   bash monitor_uart.sh /dev/ttyUSB1
#
# Expects picocom to be installed:
#   sudo apt install picocom
#
# Exit picocom:  Ctrl+A then Ctrl+X
#################################################

PORT=${1:-/dev/ttyUSB0}
BAUD=115200
LOG_DIR=/tmp/zpi_uart_logs
LOG_FILE=${LOG_DIR}/zpi_$(date +%Y%m%d_%H%M%S).log

mkdir -p "${LOG_DIR}"

# Check port exists
if [[ ! -e "${PORT}" ]]; then
    echo "ERROR: ${PORT} not found."
    echo ""
    echo "Available serial ports:"
    ls /dev/ttyUSB* /dev/ttyACM* 2>/dev/null || echo "  (none found)"
    echo ""
    echo "Make sure the USBC2 ('USART') port is connected and the CH340N driver is loaded."
    echo "  lsusb | grep -i ch34"
    exit 1
fi

# Check user is in dialout group (required to access ttyUSB without sudo)
if ! groups | grep -qw dialout; then
    echo "WARNING: You are not in the 'dialout' group."
    echo "Run: sudo usermod -aG dialout $USER  then log out and back in."
fi

echo "=================================================="
echo " Z-Pi UART Console"
echo " Port  : ${PORT} @ ${BAUD} 8N1"
echo " Log   : ${LOG_FILE}"
echo " Exit  : Ctrl+A then Ctrl+X"
echo "=================================================="
echo ""
echo "Waiting for board output..."
echo ""

# Use picocom — logs everything to file AND shows on terminal
picocom \
    --baud "${BAUD}" \
    --databits 8 \
    --parity n \
    --stopbits 1 \
    --flow none \
    --logfile "${LOG_FILE}" \
    "${PORT}"

echo ""
echo "Session ended. Log saved to: ${LOG_FILE}"
echo ""

# Parse the log for key Linux boot markers
echo "=== Boot summary ==="
if grep -q "U-Boot" "${LOG_FILE}"; then
    echo "  [OK] U-Boot started"
    grep "U-Boot 20" "${LOG_FILE}" | head -1
else
    echo "  [!!] U-Boot output NOT seen — check QSPI flash and boot mode"
fi

if grep -q "Booting Linux" "${LOG_FILE}"; then
    echo "  [OK] Linux kernel booting"
else
    echo "  [!!] Linux kernel boot NOT seen"
fi

if grep -q "login:" "${LOG_FILE}" || grep -q "root@" "${LOG_FILE}"; then
    echo "  [OK] Login prompt reached — Linux booted successfully!"
    echo ""
    echo "  Login: root  (no password)"
else
    echo "  [!!] Login prompt NOT seen"
fi
echo "===================="
