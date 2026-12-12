#!/bin/bash
# Builds dist/CompuCoffee-macOS.zip. Run on a Mac.
set -euo pipefail
cd "$(dirname "$0")/.."
APP=dist/CompuCoffee.app
rm -rf "$APP" dist/CompuCoffee-macOS.zip
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp macos/Info.plist "$APP/Contents/Info.plist"
cp assets/icon.icns "$APP/Contents/Resources/AppIcon.icns"
install -m 755 macos/CompuCoffee "$APP/Contents/MacOS/CompuCoffee"
xattr -cr "$APP"
codesign --force --sign - "$APP"
codesign --verify --strict "$APP"
ditto -c -k --norsrc --keepParent "$APP" dist/CompuCoffee-macOS.zip
