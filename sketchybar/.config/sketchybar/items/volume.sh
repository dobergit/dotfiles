#!/usr/bin/env bash
# Volume pill (icon + %). Click → output device + level.

add_stat_pill volume "$ICON_VOLUME_100" volume.sh 0
sketchybar --subscribe volume volume_change
add_tip_head volume volume.h1     "Sound"
add_tip_row  volume volume.level  "Output level"  "--"
add_tip_row  volume volume.device "Output device" "--"
