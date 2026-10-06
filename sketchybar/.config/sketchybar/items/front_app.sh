#!/usr/bin/env bash
# Focused application name, dim/secondary.

sketchybar --add item front_app left \
           --subscribe front_app front_app_switched \
           --set front_app \
                 icon.drawing=off \
                 label.color=$SUBTEXT \
                 label.font="$FONT:Semibold:12.5" \
                 label.max_chars=28 \
                 label.padding_left=8 \
                 label.padding_right=8 \
                 background.drawing=off \
                 script="$PLUGIN_DIR/front_app.sh"

# Prime initial value (front_app_switched only fires on a later switch).
sketchybar --set front_app label="$(osascript -e 'tell application "System Events" to get name of first application process whose frontmost is true' 2>/dev/null)"
