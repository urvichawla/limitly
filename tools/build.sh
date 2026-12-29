#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
app=build/Limitly.app
export BLOOD_CC="$PWD/tools/clang.sh"
export PATH="$PWD/.blood/toolchain:$PATH"

rm -rf "$app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Helpers" "$app/Contents/Resources"
blood build app.main --opt z --lto full -o "$app/Contents/MacOS/Limitly"
blood build hook.main --opt z --lto full -o "$app/Contents/Helpers/limitly-statusline"
cp tools/Info.plist "$app/Contents/"
cp assets/Limitly.icns assets/logos/*.svg "$app/Contents/Resources/"

for binary in "$app/Contents/Helpers/limitly-statusline" "$app/Contents/MacOS/Limitly"; do
  strip -x "$binary" 2>/dev/null
  codesign --force --options runtime --sign - "$binary" 2>/dev/null
done
codesign --force --options runtime --sign - "$app" 2>/dev/null
codesign --verify --strict --deep "$app"
echo "$app: $(du -sk "$app" | cut -f1) KB"
