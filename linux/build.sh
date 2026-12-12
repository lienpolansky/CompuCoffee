#!/bin/bash
# Builds the .deb and the .tar.gz into dist/. Needs dpkg-deb.
set -euo pipefail
cd "$(dirname "$0")/.."
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
mkdir -p dist

D="$W/deb"
install -Dm 755 linux/compucoffee "$D/usr/bin/compucoffee"
install -Dm 644 linux/compucoffee.desktop "$D/usr/share/applications/compucoffee.desktop"
install -Dm 644 assets/icon-256.png "$D/usr/share/icons/hicolor/256x256/apps/compucoffee.png"
mkdir -p "$D/DEBIAN"
cat > "$D/DEBIAN/control" <<CONTROL
Package: compucoffee
Version: 1.0.0
Architecture: all
Maintainer: Lewis Lien Polansky <70111582+lienpolansky@users.noreply.github.com>
Depends: python3, python3-gi, gir1.2-gtk-3.0
Section: utils
Priority: optional
Homepage: https://github.com/lienpolansky/CompuCoffee
Description: Keep your computer awake
 Holds off sleep and screen blanking until you close its window.
CONTROL
chmod 755 "$D" "$D/DEBIAN"
dpkg-deb --root-owner-group --build "$D" dist/CompuCoffee-Linux.deb

T="$W/CompuCoffee"
mkdir "$T"
install -m 755 linux/compucoffee linux/install.sh "$T"
install -m 644 linux/compucoffee.desktop "$T"
install -m 644 assets/icon-256.png "$T/compucoffee.png"
tar -C "$W" --owner=0 --group=0 -czf dist/CompuCoffee-Linux.tar.gz CompuCoffee
