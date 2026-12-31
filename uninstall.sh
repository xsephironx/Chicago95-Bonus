#!/usr/bin/env bash
# Removes only the theme installed by install.sh.
set -euo pipefail
NAME=Chicago95-Vector-Bonus
BASES="${XDG_DATA_HOME:-$HOME/.local/share}/icons"
DEST="$BASES/$NAME"
[[ "$(id -u)" != 0 ]] || { echo 'Run without sudo.' >&2; exit 1; }
if [[ -L "$DEST" || ! -d "$DEST" || ! -f "$DEST/.bonus-pack-owned" ]]; then
    echo 'No installer-owned bonus theme found. Nothing removed.'
    exit 0
fi
# Only operate on the settings backend for the current desktop session.
desktop="${XDG_CURRENT_DESKTOP:-${XDG_SESSION_DESKTOP:-${DESKTOP_SESSION:-}}}"
backend=""
case "${desktop,,}" in
    *cinnamon*) backend=cinnamon ;;
    *xfce*|*xubuntu*) backend=xfce ;;
    "") if command -v xfconf-query >/dev/null 2>&1; then backend=xfce; fi ;;
esac
get_theme() {
    local value
    case "$backend" in
        xfce) xfconf-query -c xsettings -p /Net/IconThemeName ;;
        cinnamon)
            value="$(gsettings get org.cinnamon.desktop.interface icon-theme)" || return 1
            # GSettings returns a quoted GVariant string.
            [[ "$value" == "'"*"'" ]] || return 1
            printf '%s\n' "${value:1:-1}"
            ;;
        *) return 1 ;;
    esac
}
set_theme() {
    case "$backend" in
        xfce) xfconf-query -c xsettings -p /Net/IconThemeName -s "$1" || return 1 ;;
        cinnamon) gsettings set org.cinnamon.desktop.interface icon-theme "'$1'" || return 1 ;;
        *) return 1 ;;
    esac
    [[ "$(get_theme 2>/dev/null)" == "$1" ]]
}
current="$(get_theme 2>/dev/null || true)"
# Keep XFCE's existing filename for compatibility with earlier releases.
previous_file=.previous-theme
[[ "$backend" != cinnamon ]] || previous_file=.previous-theme-cinnamon
theme_exists() {
    local t="$1" d
    local -a dirs
    [[ "$t" =~ ^[a-zA-Z0-9._-]+$ && "$t" != "$NAME" && "$t" != . && "$t" != .. ]] || return 1
    IFS=: read -r -a dirs <<< "${XDG_DATA_DIRS:-/usr/local/share:/usr/share}"
    for d in "$BASES" "$HOME/.icons"; do
        [[ -f "$d/$t/index.theme" ]] && return 0
    done
    for d in "${dirs[@]}"; do
        [[ -f "$d/icons/$t/index.theme" ]] && return 0
    done
    return 1
}
if [[ "$current" == "$NAME" ]]; then
    previous=""
    if [[ -s "$DEST/$previous_file" ]]; then
        previous="$(cat "$DEST/$previous_file")"
    fi
    base="$(sed -n 's/^Inherits=\([^,]*\).*$/\1/p' "$DEST/index.theme" | head -n 1)"
    # Fall back only to an installed theme, never an invalid or missing one.
    if ! theme_exists "$previous"; then
        previous=""
        for candidate in "$base" Chicago95 Mint-Y Adwaita hicolor; do
            if theme_exists "$candidate"; then previous="$candidate"; break; fi
        done
    fi
    if [[ -z "$previous" ]] || ! set_theme "$previous"; then
        echo 'Could not restore an icon theme. Select another theme manually and rerun uninstall.sh; nothing was removed.' >&2
        exit 1
    fi
    printf 'Restored icon theme: %s\n' "$previous"
elif [[ -z "$current" && -n "$backend" ]]; then
    echo 'Could not read the current icon theme. Run uninstall.sh from your desktop session; nothing was removed.' >&2
    exit 1
elif [[ -z "$current" ]]; then
    echo 'Automatic restoration unavailable. Ensure another icon theme is selected before removal.'
    echo 'Type yes to remove the bonus theme:'
    read -r confirmation || exit 1
    [[ "$confirmation" == yes ]] || { echo 'Nothing removed.'; exit 0; }
fi
rm -rf -- "$DEST"
echo 'Bonus pack removed. Original base theme files were not touched.'
echo 'Launchers explicitly assigned bonus icons may need new icons. If you use another desktop session, select its regular icon theme there as well.'
