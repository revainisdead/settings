#!/bin/bash

set -x


df -u


# Out of date kernel issue


# [christian@system76-pc (spike-frontend) ~/bin/data-preservation-prototype]$ sudo apt-get install chromium-browser
# Reading package lists... Done
# Building dependency tree       
# Reading state information... Done
# chromium-browser is already the newest version (1:85.0.4183.83-0ubuntu0.20.04.3).
# The following packages were automatically installed and are no longer required:
#   libappstream-glib8 libfuse3-3 libfwupdplugin1 libtcl8.6 libxmlb1 python3-contextvars python3-croniter python3-gnupg
#   python3-immutables python3-jinja2 python3-jmespath python3-msgpack python3-pycryptodome python3-zmq vim-gui-common
# Use 'sudo apt autoremove' to remove them.
# 0 upgraded, 0 newly installed, 0 to remove and 6 not upgraded.
# 2 not fully installed or removed.
# After this operation, 0 B of additional disk space will be used.
# Do you want to continue? [Y/n] 
# Setting up nvidia-dkms-470 (470.256.02-1pop0~1761861198~20.04~26c7544~dev) ...
# update-initramfs: deferring update (trigger activated)
# INFO:Enable nvidia
# DEBUG:Parsing /usr/share/ubuntu-drivers-common/quirks/system76-nvidia-quirks-thelio-massive-b1
# DEBUG:Parsing /usr/share/ubuntu-drivers-common/quirks/system76-nvidia-quirks-serw10
# DEBUG:Parsing /usr/share/ubuntu-drivers-common/quirks/system76-nvidia-quirks-oryp3
# DEBUG:Parsing /usr/share/ubuntu-drivers-common/quirks/system76-nvidia-quirks-bonw11
# DEBUG:Parsing /usr/share/ubuntu-drivers-common/quirks/dell_latitude
# DEBUG:Parsing /usr/share/ubuntu-drivers-common/quirks/system76-nvidia-quirks-oryp2
# DEBUG:Parsing /usr/share/ubuntu-drivers-common/quirks/system76-nvidia-quirks-oryp3-b
# DEBUG:Parsing /usr/share/ubuntu-drivers-common/quirks/put_your_quirks_here
# DEBUG:Parsing /usr/share/ubuntu-drivers-common/quirks/system76-nvidia-quirks-oryp3-ess
# DEBUG:Parsing /usr/share/ubuntu-drivers-common/quirks/lenovo_thinkpad
# DEBUG:Parsing /usr/share/ubuntu-drivers-common/quirks/system76-nvidia-quirks-oryp2-ess
# Removing old nvidia-470.256.02 DKMS files...
# 
# ------------------------------
# Deleting module version: 470.256.02
# completely from the DKMS tree.
# ------------------------------
# Done.
# Loading new nvidia-470.256.02 DKMS files...
# Building for 6.0.12-76060012-generic
# Building for architecture x86_64
# Building initial module for 6.0.12-76060012-generic
# ERROR (dkms apport): kernel package linux-headers-6.0.12-76060012-generic is not supported
# Error! Bad return status for module build on kernel: 6.0.12-76060012-generic (x86_64)
# Consult /var/lib/dkms/nvidia/470.256.02/build/make.log for more information.
# dpkg: error processing package nvidia-dkms-470 (--configure):
#  installed nvidia-dkms-470 package post-installation script subprocess returned error exit status 10
# dpkg: dependency problems prevent configuration of nvidia-driver-470:
#  nvidia-driver-470 depends on nvidia-dkms-470 (>= 470.256.02); however:
#   Package nvidia-dkms-470 is not configured yet.
# 
# dpkg: error processing package nvidia-driver-470 (--configure):
#  dependency problems - leaving unconfigured
# No apport report written because the error message indicates its a followup error from a previous failure.
#                                                                                                           Processing triggers for initramfs-tools (0.136ubuntu6.8) ...
# update-initramfs: Generating /boot/initrd.img-6.0.12-76060012-generic
# I: The initramfs will attempt to resume from /dev/nvme0n1p3
# I: (UUID=4d577a80-cd33-427d-98fd-c17dc2f97b04)
# I: Set the RESUME variable to override this.
# Errors were encountered while processing:
#  nvidia-dkms-470
#  nvidia-driver-470
# E: Sub-process /usr/bin/dpkg returned an error code (1)

lsb_release -a
cat /proc/version
uname -a
uname -r

dpkg --print-architecture
dpkg -l | grep system76
dpkg -l | grep linux-image
dpkg -l | grep linux-headers

apt policy

apt-cache policy linux-image-generic
apt-cache policy linux-system76
apt-cache policy | grep system76 -A3 -B3

grep -r "^deb" /etc/apt/sources.list /etc/apt/sources.list.d/

