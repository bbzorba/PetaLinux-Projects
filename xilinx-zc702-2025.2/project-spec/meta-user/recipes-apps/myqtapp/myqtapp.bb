SUMMARY = "Example Qt5 application for Z-Pi HDMI display"
SECTION = "PETALINUX/apps"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

# Qt5 qmake-based build
inherit qmake5

SRC_URI = " \
    file://myqtapp.pro \
    file://main.cpp \
    file://mainwindow.cpp \
    file://mainwindow.h \
    file://start_qtapp.sh \
"

S = "${WORKDIR}"

# Install the binary and startup script
do_install() {
    install -d ${D}${bindir}
    install -m 0755 ${B}/myqtapp ${D}${bindir}/myqtapp
    install -m 0755 ${WORKDIR}/start_qtapp.sh ${D}${bindir}/start_qtapp.sh
}

FILES:${PN} = "${bindir}/myqtapp ${bindir}/start_qtapp.sh"

# Qt5 runtime libraries that must be present on the target
RDEPENDS:${PN} = " \
    qtbase \
    qtbase-fonts \
    qtbase-plugins \
"
