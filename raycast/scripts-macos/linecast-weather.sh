#!/bin/bash
# @raycast.schemaVersion 1
# @raycast.title Weather
# @raycast.mode silent
# @raycast.packageName Linecast
# @raycast.icon 🌦️
# @raycast.argument1 { "type": "text", "placeholder": "location (optional)", "optional": true }
# @raycast.description Current conditions, forecast and alerts — opens in Alacritty via linecast
# @raycast.author Martin Bardon

exec "$(dirname "$0")/lib/linecast-window.sh" weather "${1:-}"
