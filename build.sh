#!/bin/bash
# Builds Planner for the iPod touch 2nd gen (armv6, iOS 4) on Linux or WSL.
# Run setup-toolchain.sh once first. Output: install/ (a small Cydia source)
set -euo pipefail
cd "$(dirname "$0")"
TC="${TC:-$HOME/ipod-toolchain}"
SDK="$TC/sdk/iPhoneOS4.2.sdk"; BIN="$TC/clang/bin"; LD="$TC/cct/bin/arm-apple-darwin10-ld"
rm -rf build install; mkdir -p build/obj build/deb/DEBIAN build/deb/Applications/Planner.app install
for f in src/*.m; do
  clang -target armv6-apple-ios4.0 -marm -isysroot "$SDK" \
    -Os -fno-objc-arc -fobjc-abi-version=2 -Wall -Wno-deprecated-declarations -c "$f" -o "build/obj/$(basename "$f" .m).o"
done
APP=build/deb/Applications/Planner.app
"$LD" -arch armv6 -iphoneos_version_min 4.0 -syslibroot "$SDK" -no_pie -dead_strip \
  -F"$SDK/System/Library/Frameworks" -L"$SDK/usr/lib" "$SDK/usr/lib/crt1.3.1.o" build/obj/*.o \
  -framework UIKit -framework Foundation -framework CoreFoundation -framework CoreGraphics -framework EventKit \
  -lobjc -lSystem -lgcc_s.1 -o "$APP/Planner"
"$BIN/ldid" -S "$APP/Planner"
cp Info.plist "$APP/"; python3 icon.py "$APP/Icon.png"; cp control build/deb/DEBIAN/control
chmod -R u=rwX,go=rX build/deb; chmod 755 "$APP/Planner"
V=$(sed -n 's/^Version: //p' control); DEB="planner_${V}_iphoneos-arm.deb"
dpkg-deb --root-owner-group -Zgzip -b build/deb "install/$DEB" >/dev/null
cd install
{ cat ../control; echo "Filename: ./$DEB"; echo "Size: $(stat -c %s "$DEB")"
  echo "MD5sum: $(md5sum "$DEB" | cut -d' ' -f1)"; echo; } > Packages
bzip2 -k Packages; gzip -kn Packages
printf 'Origin: Planner\nLabel: Planner\nSuite: stable\nVersion: 1.0\nCodename: ios\nArchitectures: iphoneos-arm\nComponents: main\nDescription: Planner test builds\n' > Release
echo "Built install/$DEB"
