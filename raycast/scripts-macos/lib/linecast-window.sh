#!/bin/bash
# Opens one linecast app in its own Alacritty window.
# Usage: linecast-window.sh <app> [location] [extra linecast options...]
# No @raycast header on purpose: Raycast lists only the linecast-*.sh files beside this folder.
set -euo pipefail

app="$1"
location="${2:-}"
linecast="$HOME/.local/bin/linecast"

if [ ! -x "$linecast" ]; then
  echo "linecast not found at $linecast (pipx install linecast)"
  exit 1
fi

shift $(( $# < 2 ? $# : 2 ))

args=("$app" "$@")
if [ -n "$location" ]; then
  args+=(--location "$location")
fi

# -n: a fresh Alacritty instance per window, so the size overrides below apply to it alone.
# The overrides undo a maximized, undecorated default so the window is linecast-sized and movable.
# The window closes with linecast, except after an error (e.g. tides inland), which stays readable.
/usr/bin/open -na Alacritty --args \
  --title "linecast $app" \
  -o 'window.startup_mode="Windowed"' \
  -o 'window.decorations="Full"' \
  -o 'window.dimensions.columns=120' \
  -o 'window.dimensions.lines=36' \
  -e /bin/bash -c '"$0" "$@" || read -n 1 -s -r -p "linecast exited with an error — press any key to close"' \
  "$linecast" "${args[@]}"
