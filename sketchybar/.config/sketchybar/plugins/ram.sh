#!/usr/bin/env bash
source "$CONFIG_DIR/colors.sh"
source "$CONFIG_DIR/plugins/lib/stat_widget.sh"

total_gb=$(( $(sysctl -n hw.memsize) / 1024 / 1024 / 1024 ))

used_gb() {
    vm_stat | awk '
        /page size of/ { ps=$8 }
        /Pages active/ { a=$3 }
        /Pages wired down/ { w=$4 }
        /Pages occupied by compressor/ { c=$5 }
        END { gsub(/\./,"",a); gsub(/\./,"",w); gsub(/\./,"",c);
              printf "%.1f", (a+w+c)*ps/1073741824 }'
}

update_pill() {
    used=$(used_gb)
    pct=$(printf "%.0f" "$(echo "$used / $total_gb * 100" | bc -l 2>/dev/null || echo 0)")
    if   [ "${pct:-0}" -ge 95 ]; then color=$RED
    elif [ "${pct:-0}" -ge 85 ]; then color=$YELLOW
    else                              color=$LABEL_COLOR
    fi
    sketchybar --set "$NAME" label="${used}G" label.color="$color" \
        --set ram.used  label="${used} GB" \
        --set ram.total label="${total_gb} GB"
}

populate_popup() {
    pressure=$(memory_pressure 2>/dev/null | awk -F': ' '/percentage/{print $2; exit}')
    [ -z "$pressure" ] && pressure="—"
    swap=$(sysctl -n vm.swapusage 2>/dev/null | awk '{print $6}')
    [ -z "$swap" ] && swap="—"

    args=(--set ram.pressure label="$pressure"
          --set ram.swap     label="$swap")

    i=1
    while IFS= read -r line; do
        [ -z "$line" ] && break
        mb=$(echo "$line" | awk '{printf "%.0f", $1/1024}')
        cmd=$(echo "$line" | awk '{$1=""; sub(/^ +/,""); n=split($0,p,"/"); print p[n]}')
        [ ${#cmd} -gt 20 ] && cmd="${cmd:0:19}…"
        args+=(--set "ram.proc$i" label="${mb} MB  ${cmd}")
        i=$((i+1))
    done <<< "$(ps -axm -o rss=,comm= 2>/dev/null | sort -rn | head -3)"
    while [ "$i" -le 3 ]; do args+=(--set "ram.proc$i" label="—"); i=$((i+1)); done

    sketchybar "${args[@]}"
}

stat_widget_main
