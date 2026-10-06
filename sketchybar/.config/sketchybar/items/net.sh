#!/usr/bin/env bash
# Network pill (down/up rate). Click → interface, SSID, signal, IPs, VPN.

add_stat_pill net "$ICON_NET" net.sh 2
add_tip_head net net.h1      "Network"
add_tip_row  net net.iface   "Interface"  "--"
add_tip_row  net net.ssid    "Wi-Fi"      "--"
add_tip_row  net net.rate    "Throughput" "--"
add_tip_row  net net.local   "Local IP"   "--"
add_tip_row  net net.public  "Public IP"  "--"
