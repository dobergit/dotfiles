#!/usr/bin/env bash
source "$CONFIG_DIR/plugins/lib/stat_widget.sh"

update_pill() {
    sketchybar --set "$NAME" label="$(date '+%H:%M')"
}

populate_popup() {
    up=$(uptime | sed -E 's/.*up ([^,]*(, [0-9]+ (mins|min|hrs|hours))?).*users.*/\1/; s/^ +//')
    sketchybar \
        --set clock.date   label="$(date '+%a %d %b %Y')" \
        --set clock.uptime label="${up:-—}" \
        --set clock.tz     label="$(date '+%Z %z')"
}

POP_FRESH_TTL=20 stat_widget_main
