#!/usr/bin/env bash
# Installs only this user-local add-on. Never modifies Chicago95 itself.
set -euo pipefail
HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
NAME=Chicago95-Vector-Bonus
BASES="${XDG_DATA_HOME:-$HOME/.local/share}/icons"
DEST="$BASES/$NAME"
source_dir="$HERE/converted-icons"
base=""
activate=1
usage() {
    printf 'Usage: %s [--source DIRECTORY] [--base THEME] [--no-activate]\n' "$0"
}
while (( $# )); do
    case "$1" in
        --source) [[ $# -ge 2 ]] || { usage; exit 2; }; source_dir="$2"; shift 2 ;;
        --base) [[ $# -ge 2 ]] || { usage; exit 2; }; base="$2"; shift 2 ;;
        --no-activate) activate=0; shift ;;
        --help|-h) usage; exit 0 ;;
        *) usage; exit 2 ;;
    esac
done
[[ "$(id -u)" != 0 ]] || { echo 'Run as your normal desktop user, without sudo.' >&2; exit 1; }
[[ -d "$source_dir" ]] || { echo "Missing SVG folder: $source_dir" >&2; exit 1; }
mapfile -d '' -t svgs < <(find "$source_dir" -maxdepth 1 -type f -name 'bonus-*.svg' -print0)
(( ${#svgs[@]} )) || { echo 'No bonus-*.svg files found.' >&2; exit 1; }
if [[ -L "$DEST" ]]; then echo "Refusing to replace symlink: $DEST" >&2; exit 1; fi
if [[ -e "$DEST" && ! -f "$DEST/.bonus-pack-owned" ]]; then
    echo "Existing theme is not owned by this installer: $DEST" >&2; exit 1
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
if [[ -z "$base" ]]; then
    if [[ "$current" == "$NAME" && -f "$DEST/index.theme" ]]; then
        base="$(sed -n 's/^Inherits=\([^,]*\).*$/\1/p' "$DEST/index.theme" | head -n 1)"
    elif [[ "${current,,}" == chicago95* ]]; then
        base="$current"
    elif theme_exists Chicago95; then
        base=Chicago95
    elif theme_exists "$current"; then
        base="$current"
    else
        base=Chicago95
    fi
fi
[[ "$base" =~ ^[a-zA-Z0-9._-]+$ && "$base" != "$NAME" && "$base" != . && "$base" != .. ]] || {
    echo 'Invalid base theme name.' >&2; exit 1; }
theme_exists "$base" || {
    printf 'Base theme "%s" not found. Install Chicago95 first, or rerun with --base THEME.\n' "$base" >&2
    exit 1
}
mkdir -p "$BASES"
stage="$(mktemp -d "$BASES/.chicago95-bonus.XXXXXX")"
backup=""
cleanup() {
    # Restore the previous installation if a move was interrupted.
    if [[ -n "$backup" && -d "$backup" && ! -e "$DEST" ]]; then
        mv -- "$backup" "$DEST"
    fi
    [[ ! -d "$stage" ]] || rm -rf -- "$stage"
    [[ -z "$backup" || ! -d "$backup" ]] || rm -rf -- "$backup"
}
trap cleanup EXIT
mkdir -p "$stage/scalable/apps"
for f in "${svgs[@]}"; do cp -- "$f" "$stage/scalable/apps/"; done
cat > "$stage/index.theme" <<EOF
[Icon Theme]
Name=Chicago95 Vector Bonus Pack
Comment=Vintage raster icons as crisp scalable pixel geometry; inherits $base
Inherits=$base,hicolor
Directories=scalable/apps

[scalable/apps]
Size=32
MinSize=8
MaxSize=512
Type=Scalable
Context=Applications
EOF
printf '%s\n' 'Chicago95-Vector-Bonus/v1' > "$stage/.bonus-pack-owned"
for saved in .previous-theme .previous-theme-cinnamon; do
    if [[ -f "$DEST/$saved" ]]; then
        cp -- "$DEST/$saved" "$stage/$saved"
    fi
done
if (( activate )) && [[ -n "$current" && "$current" != "$NAME" ]]; then
    printf '%s\n' "$current" > "$stage/$previous_file"
fi
if [[ -d "$DEST" ]]; then
    backup="$(mktemp -d "$BASES/.chicago95-bonus-backup.XXXXXX")"
    rmdir -- "$backup"
    mv -- "$DEST" "$backup"
fi
mv -- "$stage" "$DEST"
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -f -q "$DEST" || echo 'Icon cache update failed; the theme may still work.'
fi
printf 'Installed %s SVGs into %s\nInherits: %s\n' "${#svgs[@]}" "$DEST" "$base"
if (( activate )); then
    if [[ -n "$current" ]] && set_theme "$NAME"; then
        echo 'Activated Chicago95 Vector Bonus Pack.'
    else
        echo 'Installed, but automatic activation was unavailable.'
        echo 'Select Chicago95 Vector Bonus Pack in your desktop icon theme settings.'
    fi
else
    echo 'Select Chicago95 Vector Bonus Pack in your desktop icon theme settings to use it.'
fi
