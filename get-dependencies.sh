#!/bin/sh

set -eu

ARCH=$(uname -m)

pacman -Syu --noconfirm python-charset-normalizer python-appdirs

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano ffmpeg-mini

echo "Building package and its dependencies..."
echo "---------------------------------------------------------------"
make-aur-package deno-stable-bin
make-aur-package python-emoji-country-flag
make-aur-package aria2p
# varia depends on aria2-next, which is not in the repos: use the prebuilt
# package so its source PKGBUILD does not have to compile the vendored
# sqlite, zlib, expat, nghttp2 and libtorrent on both arches
make-aur-package aria2-next-bin
make-aur-package varia

# yt-dlp gives a warning that only deno is supported by default
sed -i -e "s|default=\['deno'\]|default=['quickjs']|" /usr/lib/python*/site-packages/yt_dlp/options.py
pacman -Rdd --noconfirm deno-stable-bin
