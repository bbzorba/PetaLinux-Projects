#!/bin/sh
# start_qtapp.sh – launch the Qt5 app on the framebuffer HDMI output.
#
# Qt5 needs to know which backend to use. With a plain framebuffer
# (/dev/fb0 produced by xilinx_vdmafb.ko) and no Wayland/X11, use
# the "linuxfb" platform plugin.
#
# If you later add a touchscreen driver, export QT_QPA_EVDEV_TOUCHSCREEN_PARAMETERS
# pointing to /dev/input/eventX.

export QT_QPA_PLATFORM=linuxfb:fb=/dev/fb0
export QT_QPA_FONTDIR=/usr/lib/fonts
export HOME=/root

exec /usr/bin/myqtapp "$@"
