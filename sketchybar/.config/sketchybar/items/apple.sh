#!/usr/bin/env bash

sketchybar --add item apple.logo left \
           --set apple.logo \
                 icon="$ICON_APPLE" \
                 icon.font="$FONT:Bold:15.0" \
                 icon.color=$TEXT \
                 icon.padding_left=8 \
                 icon.padding_right=8 \
                 label.drawing=off \
                 background.drawing=off \
                 click_script="$PLUGIN_DIR/apple.sh"
