#!/usr/bin/env bash
# Removes only the theme installed by install.sh.
set -euo pipefail
NAME=Chicago95-Vector-Bonus
DEST="${XDG_DATA_HOME:-$HOME/.local/share}/icons/$NAME"
[[ "$(id -u)" != 0 ]] || { echo 'Run without sudo.' >&2; exit 1; }
if [[ -L "$DEST" || ! -d "$DEST" || ! -f "$DEST/.bonus-pack-owned" ]]; then
    echo 'No installer-owned bonus theme found. Nothing removed.'
    exit 0
fi
current=""
if command -v xfconf-query >/dev/null 2>&1; then
    current="$(xfconf-query -c xsettings -p /Net/IconThemeName 2>/dev/null || true)"
fi
if [[ "$current" == "$NAME" ]]; then
    previous=""
    if [[ -s "$DEST/.previous-theme" ]]; then
        previous="$(cat "$DEST/.previous-theme")"
    fi
    if [[ -z "$previous" || "$previous" == "$NAME" ]]; then
        previous="$(sed -n 's/^Inherits=\([^,]*\).*$/\1/p' "$DEST/index.theme" | head -n 1)"
    fi
    [[ -n "$previous" && "$previous" != "$NAME" ]] || previous=Chicago95
    xfconf-query -c xsettings -p /Net/IconThemeName -s "$previous"
    printf 'Restored icon theme: %s\n' "$previous"
elif [[ -z "$current" ]]; then
    echo 'Could not read XFCE settings. If the bonus theme was active, select Chicago95 manually.'
fi
rm -rf -- "$DEST"
echo 'Bonus pack removed. Original Chicago95 files were not touched.'
