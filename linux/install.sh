#!/bin/sh
# Installs CompuCoffee for the current user. No root needed.
set -e
cd "$(dirname "$0")"
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
APP="$DATA/compucoffee"
mkdir -p "$APP" "$DATA/applications"
install -m 755 compucoffee "$APP/compucoffee"
install -m 644 compucoffee.png "$APP/compucoffee.png"
sed -e "s|^Exec=.*|Exec=\"$APP/compucoffee\"|" -e "s|^Icon=.*|Icon=$APP/compucoffee.png|" \
    compucoffee.desktop > "$DATA/applications/compucoffee.desktop"
echo "Installed. Open CompuCoffee from your app menu."
