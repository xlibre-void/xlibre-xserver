#!/bin/sh

grep -l 'virtual?xserver-abi-' srcpkgs/*/template | tee /tmp/abi.txt

xargs -r sed -i --follow-symlinks \
    -e 's/virtual?xserver-abi-video-[0-9._]*/virtual?xserver-abi-video-28_1/g' \
    -e 's/virtual?xserver-abi-input-[0-9._]*/virtual?xserver-abi-input-26_1/g' \
    -e 's/virtual?xserver-abi-extension-[0-9._]*/virtual?xserver-abi-extension-11_1/g' \
    < /tmp/abi.txt
