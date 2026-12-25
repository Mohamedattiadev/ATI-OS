#!/usr/bin/env bash
# Two-finger touchpad pinch on a terminal = $mod F.
#   pinch out (spread, "zoom in")  -> fullscreen the terminal
#   pinch in  (squeeze, "zoom out") -> leave fullscreen
# follow_mouse = 1, so the window under the pointer is the active one.
# Anything that is not a terminal is left alone.
set -u
dir=${1:-out}
win=$(hyprctl -j activewindow) || exit 0
class=$(jq -r '.class // ""' <<<"$win")
fs=$(jq -r '.fullscreen // 0' <<<"$win")

case $class in
    kitty|scratch-term1|scratch-term2|nvimsum) ;;
    *) exit 0 ;;
esac

if [[ $dir == out && $fs == 0 ]] || [[ $dir == in && $fs != 0 ]]; then
    hyprctl dispatch fullscreen 0 >/dev/null
fi
