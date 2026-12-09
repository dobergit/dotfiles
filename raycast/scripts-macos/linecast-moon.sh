#!/bin/bash
# @raycast.schemaVersion 1
# @raycast.title Moon
# @raycast.mode silent
# @raycast.packageName Linecast
# @raycast.icon 🌙
# @raycast.argument1 { "type": "text", "placeholder": "location (optional)", "optional": true }
# @raycast.description Moon phase and rise/set — opens in Alacritty via linecast
# @raycast.author Martin Bardon

exec "$(dirname "$0")/lib/linecast-window.sh" moon "${1:-}"
