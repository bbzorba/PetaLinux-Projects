#!/bin/sh
mount qt_lib.img /tmp
cd /tmp
source ./qt_env_set.sh
cd /mnt
./myqt_test

