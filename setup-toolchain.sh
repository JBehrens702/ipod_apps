#!/bin/bash
# One-time setup on Ubuntu/WSL. Based on the recipe in github.com/bouet21/Boumusic-ipod
set -euo pipefail
sudo apt-get update
sudo apt-get install -y curl git unzip xz-utils dpkg-dev file python3 python3-pil clang llvm uuid-dev libssl-dev make bzip2
TC="${TC:-$HOME/ipod-toolchain}"; mkdir -p "$TC/sdk" "$TC/clang"; cd "$TC"
git clone --depth 1 --branch 895-ld64-274.2 https://github.com/tpoechtrager/cctools-port.git
( cd cctools-port/cctools
  CC=clang CXX=clang++ ./configure --target=arm-apple-darwin10 --prefix="$TC/cct" --disable-tapi-support
  make -C libstuff -j"$(nproc)"; make -C ld64 -j"$(nproc)"; make -C ld64 install )
curl -fL -o clang.tar.lzma https://github.com/sbingner/llvm-project/releases/download/v10.0.0-2/linux-ios-arm64e-clang-toolchain.tar.lzma
tar --lzma -xf clang.tar.lzma -C clang --strip-components=1
git clone --depth 1 --filter=blob:none --sparse https://github.com/qianjigui/iOS-sdks.git q
( cd q; git sparse-checkout set iPhoneOS4.2.sdk )
cat q/iPhoneOS4.2.sdk/iPhoneOS4.2.sdk.zip.00* > sdk.zip; unzip -q -o sdk.zip -d sdk
echo "Done. Now run ./build.sh"
