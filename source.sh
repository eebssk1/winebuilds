#!/bin/bash

P=$PWD

BASE_VER="11.23"

VER="wine-$BASE_VER"
MIMALLOC_VER="v3.7.2"
MIMALLOC_SHA256="8be39ceb19198426d24cb9acaa42a79059c6e2d61098836e83e331bf99b3d696"
wget https://dl.winehq.org/wine/source/11.x/${VER}.tar.xz || exit 128
tar --xz -xf ${VER}.tar.xz || exit 128
rm -rf ${VER}.tar.xz

wget "https://github.com/microsoft/mimalloc/releases/download/${MIMALLOC_VER}/mimalloc-${MIMALLOC_VER}-source.tar.gz" -O "mimalloc-${MIMALLOC_VER}.tar.gz" || exit 128
echo "${MIMALLOC_SHA256}  mimalloc-${MIMALLOC_VER}.tar.gz" | sha256sum -c - || exit 128
tar -xzf "mimalloc-${MIMALLOC_VER}.tar.gz" || exit 128
rm -f "mimalloc-${MIMALLOC_VER}.tar.gz"
mv mimalloc-* "mimalloc-${MIMALLOC_VER}" || exit 128

git clone -b v$BASE_VER https://github.com/wine-staging/wine-staging || exit 128
pushd wine-staging
./staging/patchinstall.py DESTDIR="$P/${VER}" --all || exit 128
popd
rm -rf wine-staging
echo "VER=${VER}" >> "$GITHUB_ENV"

wget https://github.com/eebssk1/debian-kernel-build/releases/download/7.3.8-gcc/linux-libc-dev_7.3.8-1_amd64.deb || exit 128
dpkg -i ./linux-libc-dev_7.3.8-1_amd64.deb || exit 128

exit 0


