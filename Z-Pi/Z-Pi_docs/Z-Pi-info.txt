From the schematic PDF:

FPGA: XC7Z020CLG400 (same as ZC702) - U1
DDR3: 2x MT41J128M16HA-187E:D (U4, U8) - 32-bit DDR3, 256MB each = 512MB total? Wait, let me re-read. MT41J128M16HA is 128M x 16bit = 2Gbit = 256MB per chip.
Looking more closely at the DDR3 configuration, I see two 2Gb devices connected to separate data buses (D0-D15 and D16-D31), which gives me 32-bit total width and 512MB of memory.

There's a 128Mbit QSPI flash connected through PS_MIO pins, and an RTL8211E Ethernet PHY using RGMII for the network interface.

For USB, there's a USB3320 PHY with OTG support and Type-C connectors, plus a standard USB host port. The SD card slot connects through the standard data and clock lines to the PS MIO pins, and there's a CH340N chip handling UART communication over USB. HDMI is also present on the board.

Looking at the remaining interfaces: JTAG signals are exposed through headers for FPGA programming, eMMC storage connects via its standard data and command lines, and the power section has multiple voltage rails including 5V input with regulated outputs for 3.3V, 1.8V, 1.5V for DDR, and 1.0V for the FPGA core. There are also several GPIO expansion headers available for additional connectivity.


