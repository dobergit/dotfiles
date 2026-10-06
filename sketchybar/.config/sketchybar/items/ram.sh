#!/usr/bin/env bash
# RAM pill (used GB). Click → breakdown, pressure, swap, top 3 consumers.

add_stat_pill ram "$ICON_RAM" ram.sh 5
add_tip_head ram ram.h1       "Memory"
add_tip_row  ram ram.used     "Used"          "--"
add_tip_row  ram ram.total    "Total"         "--"
add_tip_row  ram ram.pressure "Pressure"      "--"
add_tip_row  ram ram.swap     "Swap used"     "--"
add_tip_head ram ram.h2       "Top processes"
add_tip_row  ram ram.proc1    "1"             "--"
add_tip_row  ram ram.proc2    "2"             "--"
add_tip_row  ram ram.proc3    "3"             "--"
