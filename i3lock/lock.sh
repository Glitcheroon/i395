#!/usr/bin/env bash
# Windows-style logon lockscreen for i3lock-color.
# Needs: i3lock-color, imagemagick, xorg-xrandr. dialog.png sits next to this script.
set -euo pipefail

dir=$(dirname "$(readlink -f "$0")")
bg="${XDG_RUNTIME_DIR:-/tmp}/i3lock-win-$UID.png"
font="Nimbus Sans"
user=${USER:-$(id -un)}
im=$(command -v magick || command -v convert)

# i3lock-color scales text and positions by DPI/96, so scale the dialog to match
dpi=$(xrdb -query 2>/dev/null | awk '/^Xft.dpi:/ {print $2}' || true)
[ -n "$dpi" ] || dpi=$(xdpyinfo 2>/dev/null | awk '/resolution:/ {split($2,a,"x"); print a[2]}' || true)
dpi=${dpi:-96}
pct=$(awk -v d="$dpi" 'BEGIN {printf "%.4f", d*100/96}')

# teal canvas the size of the whole X screen, one dialog centred on each monitor
size=$(xrandr --current | sed -n 's/.*current \([0-9]*\) x \([0-9]*\),.*/\1x\2/p')
args=(-size "$size" "xc:#008080")
while read -r w h x y; do
    dw=$(awk -v p="$pct" 'BEGIN {printf "%d", 640*p/100 + 0.5}')
    dh=$(awk -v p="$pct" 'BEGIN {printf "%d", 200*p/100 + 0.5}')
    args+=("(" "$dir/dialog.png" -resize "${dw}x${dh}!" ")"
           -geometry "+$((x + (w - dw) / 2))+$((y + (h - dh) / 2))" -composite)
done < <(xrandr --listmonitors | sed -n 's|.* \([0-9]*\)/[0-9]*x\([0-9]*\)/[0-9]*+\([0-9]*\)+\([0-9]*\).*|\1 \2 \3 \4|p')
"$im" "${args[@]}" "$bg"

# top-left corner of the dialog, as an i3lock-color expression
X="x+(w-640)/2"
Y="y+(h-200)/2"
clear=00000000

exec i3lock "$@" \
    --image="$bg" \
    --ignore-empty-password \
    \
    --greeter-text="$user" --greeter-font="$font" --greeter-size=14 \
    --greeter-color=000000ff --greeter-align=1 --greeter-pos="$X+220:$Y+110" \
    \
    --bar-indicator --bar-pos="$X+219:$Y+141" --bar-total-width=288 \
    --bar-count=24 --bar-base-width=15 --bar-max-height=15 \
    --bar-step=15 --bar-periodic-step=15 --refresh-rate=0.5 \
    --bar-color=ffffffff --keyhl-color=0a246aff --bshl-color=808080ff \
    --ringver-color=ffffffff --ringwrong-color=ffffffff \
    \
    --verif-text="Logging on..." --verif-font="$font" --verif-size=14 \
    --verif-color=000000ff --verif-pos="$X+363:$Y+180" \
    --wrong-text="The password is incorrect." --wrong-font="$font" --wrong-size=14 \
    --wrong-color=800000ff --wrong-pos="$X+363:$Y+180" \
    --noinput-text="" --lock-text="" \
    --modif-color=$clear
