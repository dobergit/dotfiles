#!/usr/bin/env bash
# Battery pill (icon + %). Click → status, time remaining, health, cycles.

add_stat_pill battery "$ICON_BATTERY_100" battery.sh 120
sketchybar --subscribe battery system_woke power_source_change
add_tip_head battery battery.h1      "Battery"
add_tip_row  battery battery.charge  "Charge"         "--"
add_tip_row  battery battery.status  "Status"         "--"
add_tip_row  battery battery.time    "Time remaining" "--"
add_tip_row  battery battery.health  "Condition"      "--"
add_tip_row  battery battery.cycles  "Cycle count"    "--"
