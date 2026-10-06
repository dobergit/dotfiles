#!/usr/bin/env bash
source "$CONFIG_DIR/colors.sh"
source "$CONFIG_DIR/icons.sh"
source "$CONFIG_DIR/plugins/lib/stat_widget.sh"

update_pill() {
    batt=$(pmset -g batt)
    pct=$(echo "$batt" | grep -Eo '[0-9]+%' | head -1 | cut -d% -f1)
    [ -z "$pct" ] && return
    charging=$(echo "$batt" | grep -c 'AC Power')

    if   [ "$pct" -le 20 ]; then color=$RED
    elif [ "$pct" -le 40 ]; then color=$ORANGE
    else                         color=$GREEN
    fi

    if [ "$charging" -eq 1 ]; then
        icon=$ICON_BATTERY_CHARGING; color=$GREEN
    else
        case "$pct" in
            100|9[0-9]|8[0-9]) icon=$ICON_BATTERY_100 ;;
            7[0-9]|6[0-9])     icon=$ICON_BATTERY_75 ;;
            5[0-9]|4[0-9])     icon=$ICON_BATTERY_50 ;;
            3[0-9]|2[0-9])     icon=$ICON_BATTERY_25 ;;
            *)                 icon=$ICON_BATTERY_0 ;;
        esac
    fi

    sketchybar --set "$NAME" icon="$icon" icon.color="$color" label="${pct}%" \
        --set battery.charge label="${pct} %"
}

populate_popup() {
    batt=$(pmset -g batt)
    if echo "$batt" | grep -q 'AC Power'; then status="Charging / AC"; else status="On battery"; fi
    remain=$(echo "$batt" | grep -Eo '[0-9]+:[0-9]+' | head -1)
    [ -z "$remain" ] && remain="—"

    health=$(system_profiler SPPowerDataType 2>/dev/null | awk -F': ' '/Condition/{print $2; exit}')
    [ -z "$health" ] && health="—"
    cycles=$(system_profiler SPPowerDataType 2>/dev/null | awk -F': ' '/Cycle Count/{print $2; exit}')
    [ -z "$cycles" ] && cycles="—"

    sketchybar \
        --set battery.status label="$status" \
        --set battery.time   label="$remain" \
        --set battery.health label="$health" \
        --set battery.cycles label="$cycles"
}

POP_FRESH_TTL=30 stat_widget_main
