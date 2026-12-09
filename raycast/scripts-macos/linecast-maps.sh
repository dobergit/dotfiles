#!/bin/bash
# @raycast.schemaVersion 1
# @raycast.title Maps
# @raycast.mode silent
# @raycast.packageName Linecast
# @raycast.icon 🗺️
# @raycast.argument1 { "type": "text", "placeholder": "location (optional)", "optional": true }
# @raycast.description Terminal maps — opens in Alacritty via linecast
# @raycast.author Martin Bardon

exec "$(dirname "$0")/lib/linecast-window.sh" maps "${1:-}"
