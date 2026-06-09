FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = " \
    file://platform-top.h \
    file://bsp.cfg \
    file://user.cfg \
"

UBOOT_CONFIG_FRAGMENT = "user.cfg"

do_compile:append() {

    install -d ${B}/keys

    # Copy both private key and certificate - mkimage needs these to embed the public key
    cp ${TOPDIR}/../project-spec/meta-user/keys/primary.key \
       ${B}/keys/
    cp ${TOPDIR}/../project-spec/meta-user/keys/primary.crt \
       ${B}/keys/

    cat > ${B}/dummy.its << EOF
/dts-v1/;
/ {
    description = "dummy";
    images {};
    configurations {
        conf {
            signature-1 {
                algo = "sha256,rsa2048";
                key-name-hint = "primary";
            };
        };
    };
};
EOF

    # Embed the public key into u-boot.dtb, mark as required
    ${B}/tools/mkimage \
        -f ${B}/dummy.its \
        -K ${B}/u-boot.dtb \
        -k ${B}/keys \
        -r ${B}/dummy.fit || true

    # Reconstruct u-boot-dtb.bin with the key-bearing DTB
    if [ -f ${B}/u-boot-nodtb.bin ]; then
        cat ${B}/u-boot-nodtb.bin ${B}/u-boot.dtb > ${B}/u-boot-dtb.bin
    fi
}