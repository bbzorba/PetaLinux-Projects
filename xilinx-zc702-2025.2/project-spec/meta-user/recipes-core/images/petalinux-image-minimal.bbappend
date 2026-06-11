INHERIT += "extrausers"

# -------------------------------------------------
# CORE PACKAGES (ONLY DROPBEAR SSH)
# -------------------------------------------------

IMAGE_INSTALL:append = " \
    nano \
    htop \
    python3 \
    i2c-tools \
    dropbear \
    xilinxvdmafb \
    qtbase \
    qtbase-fonts \
    qtbase-plugins \
    myqtapp \
"

# -------------------------------------------------
# USERS (deterministic login)
# -------------------------------------------------

EXTRA_USERS_PARAMS = " \
    useradd -u 1000 -d /home/bbzorba -m -s /bin/sh bbzorba; \
    usermod -p '\$6\$sZLhxxYPDFBIEMNp\$5vvBipbJ9XxLb1c2QnDDTADE/0OLcXkjJFjMuCJNxArZCGbGntmL/1MWfJtw7JX5nrThY8R3dX6Ab8KTu87.r/' bbzorba; \
    usermod -p '\$6\$5X3uEkwJee/gJZL9\$wYd4xtqWAJ3Zt8DGxhiM73M8MlqZ/sx3o.g/Z52emiudEkI0iMTrSbygAq/Sjmq2tQ7.lyVKqA0twY/iG8dKM1' root; \
"

# -------------------------------------------------
# CRITICAL FIX: REMOVE OPENSSH FEATURE COMPLETELY
# -------------------------------------------------

# This is the REAL fix for sshd_config error
IMAGE_FEATURES:remove = "ssh-server-openssh"
IMAGE_FEATURES:remove = "ssh-server-openssh"

# Ensure only dropbear is used
IMAGE_FEATURES:append = " ssh-server-dropbear"