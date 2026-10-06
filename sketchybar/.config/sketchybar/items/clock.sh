#!/usr/bin/env bash
# Clock pill (HH:MM). Click → full date, uptime, timezone, open Calendar.

add_stat_pill clock "$ICON_CLOCK" clock.sh 10
sketchybar --set clock icon.color=$TEXT label.color=$TEXT label.padding_right=8
add_tip_head clock clock.h1     "Date & time"
add_tip_row  clock clock.date   "Date"      "--"
add_tip_row  clock clock.uptime "Uptime"    "--"
add_tip_row  clock clock.tz     "Time zone" "--"

sketchybar --add item clock.open popup.clock \
    --set clock.open \
        icon.drawing=off \
        label="Open Calendar" \
        label.font="$FONT_TIP" \
        label.color=$BLUE \
        label.padding_left=14 \
        label.padding_right=14 \
        click_script="open -a Calendar; sketchybar --set clock popup.drawing=off"
