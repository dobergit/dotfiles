#!/bin/bash
# @raycast.schemaVersion 1
# @raycast.title Radar
# @raycast.mode silent
# @raycast.packageName Linecast
# @raycast.icon 📡
# @raycast.argument1 { "type": "text", "placeholder": "location (optional)", "optional": true }
# @raycast.description Precipitation radar — opens in Alacritty via linecast
# @raycast.author Martin Bardon

exec "$(dirname "$0")/lib/linecast-window.sh" radar "${1:-}"
