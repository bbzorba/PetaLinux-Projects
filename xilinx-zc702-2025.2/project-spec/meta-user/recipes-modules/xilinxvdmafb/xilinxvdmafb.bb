SUMMARY = "Xilinx VDMA Framebuffer driver for HDMI output (Z-Pi board)"
SECTION = "PETALINUX/modules"
LICENSE = "GPLv2"
LIC_FILES_CHKSUM = "file://COPYING;md5=12f884d2ae1ff87c09e5b7ccc2c4ca7e"

inherit module

SRC_URI = " \
    file://Makefile \
    file://xilinx_vdmafb.c \
    file://xilinx_vtc.h \
    file://COPYING \
"

S = "${WORKDIR}"

INHIBIT_PACKAGE_STRIP = "1"

# The kernel's built-in xilinx-vtc and xilinx-vdma drivers must be present
# (CONFIG_VIDEO_XILINX_VTC=y and CONFIG_XILINX_DMA=y) so their exported
# symbols are available when this module is loaded.
RDEPENDS:${PN} += "kernel-module-xilinx-vtc"
RRECOMMENDS:${PN} += ""
