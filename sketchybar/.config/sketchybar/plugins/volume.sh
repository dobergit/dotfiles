#!/usr/bin/env bash
source "$CONFIG_DIR/colors.sh"
source "$CONFIG_DIR/icons.sh"
source "$CONFIG_DIR/plugins/lib/stat_widget.sh"

update_pill() {
    if [ "$SENDER" = "volume_change" ]; then vol="$INFO"; else
        vol="$(osascript -e 'output volume of (get volume settings)' 2>/dev/null)"
    fi
    [ -z "$vol" ] && vol=0
    muted="$(osascript -e 'output muted of (get volume settings)' 2>/dev/null)"

    case "$vol" in
        [6-9][0-9]|100) icon=$ICON_VOLUME_100 ;;
        [3-5][0-9])     icon=$ICON_VOLUME_66 ;;
        [1-2][0-9])     icon=$ICON_VOLUME_33 ;;
        [1-9])          icon=$ICON_VOLUME_10 ;;
        *)              icon=$ICON_VOLUME_0 ;;
    esac
    [ "$muted" = "true" ] && icon=$ICON_VOLUME_0

    sketchybar --set "$NAME" icon="$icon" label="${vol}%" \
        --set volume.level label="${vol} %"
}

populate_popup() {
    dev=$(osascript -e 'tell application "System Events" to tell process "ControlCenter" to return 1' >/dev/null 2>&1; \
          system_profiler SPAudioDataType 2>/dev/null \
          | awk '/Default Output Device: Yes/{found=1} found&&/^ {8}[A-Za-z]/{gsub(/:/,""); gsub(/^ +/,""); print; exit}')
    [ -z "$dev" ] && dev="—"
    sketchybar --set volume.device label="$dev"
}

POP_FRESH_TTL=10 stat_widget_main
