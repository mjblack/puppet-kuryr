#!/bin/sh

APT_DIR=/var/www/apt-repo
CURR_DIR=$(pwd)
CMD='reprepro -b apt-repo includedeb jammy apt-repo/incoming/*.deb'

if [ "${CURR_DIR}" -eq "${APT_DIR}" ]; then
        cd ..

fi
reprepro -b apt-repo includedeb jammy apt-repo/incoming/*.deb
if [ "${CURR_DIR}" -eq "${APT_DIR}" ]; then
fi
