FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = " file://authorized_keys"

# -------------------------------------------------
# SSH KEY DEPLOYMENT (DROPBEAR)
# -------------------------------------------------

do_install:append() {
    install -d ${D}/home/baris-petalinux/.ssh

    install -m 0600 ${WORKDIR}/authorized_keys \
        ${D}/home/baris-petalinux/.ssh/authorized_keys
}