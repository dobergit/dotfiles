#!/usr/bin/env bash
source "$CONFIG_DIR/colors.sh"
source "$CONFIG_DIR/plugins/lib/stat_widget.sh"

update_pill() {
    # One sample at a time, time-boxed: under load `top -l 2` outlasts the 3 s update
    # interval and the runs piled up. A lock older than 20 s belongs to a run that died.
    lock="${TMPDIR:-/tmp}/sketchybar-cpu.lock"
    if ! mkdir "$lock" 2>/dev/null; then
        [ -n "$(find "$lock" -maxdepth 0 -mtime +20s 2>/dev/null)" ] || return 0
    fi
    top_out=$(perl -e 'alarm shift; exec @ARGV' 10 top -l 2 -n 0 -s 1 2>/dev/null | grep "^CPU usage" | tail -1)
    rmdir "$lock" 2>/dev/null
    [ -n "$top_out" ] || return 0
    user=$(echo "$top_out" | awk '{gsub("%",""); print int($3)}')
    sys=$(echo "$top_out"  | awk '{gsub("%",""); print int($5)}')
    idle=$(echo "$top_out" | awk '{gsub("%",""); print int($7)}')
    load=$((100 - ${idle:-100}))

    if   [ "$load" -ge 80 ]; then color=$RED
    elif [ "$load" -ge 50 ]; then color=$YELLOW
    else                          color=$LABEL_COLOR
    fi

    sketchybar --set "$NAME" label="${load}%" label.color="$color" \
        --set cpu.load  label="${load} %" \
        --set cpu.break label="${user}% / ${sys}% / ${idle}%"
}

populate_popup() {
    loadavg=$(uptime | sed -E 's/.*load average[s]?: //; s/,//g; s/  +/ /g')
    pline=$(top -l 1 -n 0 2>/dev/null | grep '^Processes:')
    procs=$(echo "$pline" | awk '{print $2}')
    threads=$(echo "$pline" | awk '{print $8}')

    args=(--set cpu.loadavg label="$loadavg"
          --set cpu.procs   label="${procs:-—}"
          --set cpu.threads label="${threads:-—}")

    i=1
    while IFS= read -r line; do
        [ -z "$line" ] && break
        cmd=$(echo "$line" | awk '{$1=""; $NF=""; sub(/^ +/,""); sub(/ +$/,""); print}')
        cpup=$(echo "$line" | awk '{print $NF}')
        [ ${#cmd} -gt 22 ] && cmd="${cmd:0:21}…"
        args+=(--set "cpu.proc$i" label="${cpup}%  ${cmd}")
        i=$((i+1))
    done <<< "$(top -l 2 -s 1 -n 3 -o cpu -stats pid,command,cpu 2>/dev/null \
        | awk '/^PID/{p++; if(p==2)on=1; next} on{print}' | head -3)"
    while [ "$i" -le 3 ]; do args+=(--set "cpu.proc$i" label="—"); i=$((i+1)); done

    sketchybar "${args[@]}"
}

stat_widget_main
