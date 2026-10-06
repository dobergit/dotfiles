#!/usr/bin/env bash
# CPU pill (load %). Click → load avg, process/thread counts, top 3 consumers.

add_stat_pill cpu "$ICON_CPU" cpu.sh 3
add_tip_head cpu cpu.h1        "CPU"
add_tip_row  cpu cpu.load      "Load"            "--"
add_tip_row  cpu cpu.break     "user / sys / idle" "--"
add_tip_row  cpu cpu.loadavg   "Load avg 1/5/15" "--"
add_tip_row  cpu cpu.procs     "Processes"       "--"
add_tip_row  cpu cpu.threads   "Threads"         "--"
add_tip_head cpu cpu.h2        "Top processes"
add_tip_row  cpu cpu.proc1     "1"               "--"
add_tip_row  cpu cpu.proc2     "2"               "--"
add_tip_row  cpu cpu.proc3     "3"               "--"
