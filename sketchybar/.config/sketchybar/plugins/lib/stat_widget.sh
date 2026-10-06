#!/usr/bin/env sh
# Shared dispatcher for stat widgets with hover/click tooltip cards.
#
# A plugin sources this lib, defines update_pill and (optionally)
# populate_popup, then calls stat_widget_main at the end of the file.
#
#   update_pill     — runs on every routine trigger (timer, system_woke, …).
#                     Sets the pill label/colors + any fast tip-row values.
#   populate_popup  — optional. Runs in the background the first time the card
#                     opens, throttled by a per-widget freshness file so rapid
#                     clicks don't re-spawn slow probes. Override POP_FRESH_TTL.
#
# Wiring:  stat_widget_main   (or:  POP_FRESH_TTL=15 stat_widget_main)

POP_FRESH_DIR=/tmp/sketchybar-stat
mkdir -p "$POP_FRESH_DIR" 2>/dev/null

stat_widget_main() {
    case "$SENDER" in
        mouse.clicked)
            sketchybar --set "$NAME" popup.drawing=toggle
            if type populate_popup >/dev/null 2>&1; then
                fresh="$POP_FRESH_DIR/$NAME.fresh"
                ttl=${POP_FRESH_TTL:-5}
                if [ -f "$fresh" ] \
                   && [ $(( $(date +%s) - $(stat -f %m "$fresh") )) -lt "$ttl" ]; then
                    return 0
                fi
                ( populate_popup && touch "$fresh" ) &
            fi
            return 0
            ;;
        mouse.exited.global)
            sketchybar --set "$NAME" popup.drawing=off
            return 0
            ;;
    esac

    if type update_pill >/dev/null 2>&1; then
        update_pill
    fi
}
