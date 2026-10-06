#!/usr/bin/env bash
source "$CONFIG_DIR/colors.sh"
source "$CONFIG_DIR/plugins/lib/stat_widget.sh"

STATE=/tmp/sketchybar-net.state

# Default route interface (en0 / en1 / utun…).
iface() { route -n get default 2>/dev/null | awk '/interface:/{print $2; exit}'; }

human() {  # bytes/sec → compact
    awk -v b="$1" 'BEGIN{
        if (b>=1048576) printf "%.1fM", b/1048576;
        else if (b>=1024) printf "%.0fK", b/1024;
        else printf "%dB", b }'
}

update_pill() {
    ifc=$(iface)
    if [ -z "$ifc" ]; then
        sketchybar --set "$NAME" label="off" label.color="$DIM"
        return
    fi
    read -r in_now out_now <<< "$(netstat -ibn -I "$ifc" 2>/dev/null \
        | awk -v i="$ifc" 'NR>1 && $1==i {print $7" "$10; exit}')"
    ts_now=$(date +%s)

    rx=0; tx=0
    if [ -f "$STATE" ]; then
        read -r ts_prev in_prev out_prev < "$STATE"
        dt=$(( ts_now - ts_prev )); [ "$dt" -lt 1 ] && dt=1
        rx=$(( (in_now  - in_prev)  / dt ))
        tx=$(( (out_now - out_prev) / dt ))
        [ "$rx" -lt 0 ] && rx=0; [ "$tx" -lt 0 ] && tx=0
    fi
    echo "$ts_now $in_now $out_now" > "$STATE"

    sketchybar --set "$NAME" label="$(human $rx)" label.color="$LABEL_COLOR" \
        --set net.iface label="$ifc" \
        --set net.rate  label="↓$(human $rx)  ↑$(human $tx)"
}

populate_popup() {
    ifc=$(iface)
    ssid=$(ipconfig getsummary "$ifc" 2>/dev/null | awk -F' SSID : ' '/ SSID :/{print $2; exit}')
    [ -z "$ssid" ] && ssid="—"
    local_ip=$(ipconfig getifaddr "$ifc" 2>/dev/null); [ -z "$local_ip" ] && local_ip="—"
    public_ip=$(curl -s --max-time 2 https://api.ipify.org 2>/dev/null); [ -z "$public_ip" ] && public_ip="—"

    sketchybar \
        --set net.ssid   label="$ssid" \
        --set net.local  label="$local_ip" \
        --set net.public label="$public_ip"
}

POP_FRESH_TTL=10 stat_widget_main
