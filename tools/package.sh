#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
sh tools/build.sh
version=$(/usr/libexec/PlistBuddy -c "Print CFBundleShortVersionString" tools/Info.plist)
stage=build/dmg
out="build/Limitly-$version-macos.dmg"
rm -rf "$stage" "$out"
mkdir -p "$stage"
cp -R build/Limitly.app "$stage/"
ln -s /Applications "$stage/Applications"
hdiutil create -quiet -volname Limitly -srcfolder "$stage" -format UDZO -ov "$out"
rm -rf "$stage"
echo "$out: $(du -k "$out" | cut -f1) KB"
