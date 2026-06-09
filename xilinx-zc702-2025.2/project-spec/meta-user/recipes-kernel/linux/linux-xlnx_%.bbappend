FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = " file://bsp.cfg file://kernel.its"

inherit kernel-fitimage

KERNEL_IMAGETYPE = "fitImage"

FITIMAGE_SIGN_ENABLE = "1"
FITIMAGE_SIGN_KEYDIR = "${TOPDIR}/project-spec/meta-user/keys"
FITIMAGE_SIGN_KEYNAME = "primary"