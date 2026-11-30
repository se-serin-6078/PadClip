#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
rm -rf build
mkdir -p build/Payload/PadClip.app
app=build/Payload/PadClip.app
xcrun --sdk iphoneos clang -arch arm64 -miphoneos-version-min=15.0 -fobjc-arc -fblocks -O2 main.m -framework UIKit -framework Foundation -framework AVKit -framework AVFoundation -framework QuartzCore -o "$app/PadClip"
cp Info.plist monitor.mp4 "$app/"
codesign --force --sign - "$app"
(cd build && zip -qry PadClip-v5-unsigned.ipa Payload)
