#!/bin/bash
# PHY traffic check: eth1 (ns_eth1) --> PHY --> eth2 (ns_eth2)
# Aliases don't work in scripts, so 'ip netns exec' is used directly.

NS1="ns_eth1"
NS2="ns_eth2"
IF1="eth1"
IF2="eth2"
COUNT=10000
SETTLE=2   # seconds to let counters settle after TX

# Colors (disabled when output is not a terminal, or NO_COLOR is set)
if [ -t 1 ] && [ -z "$NO_COLOR" ]; then
    RED=$'\e[1;31m'; GREEN=$'\e[1;32m'; YELLOW=$'\e[1;33m'
    BLUE=$'\e[1;34m'; CYAN=$'\e[1;36m'; DIM=$'\e[2m'; BOLD=$'\e[1m'; RST=$'\e[0m'
else
    RED=; GREEN=; YELLOW=; BLUE=; CYAN=; DIM=; BOLD=; RST=
fi

ns1() { sudo ip netns exec "$NS1" "$@"; }
ns2() { sudo ip netns exec "$NS2" "$@"; }

# get_stat <ns_fn> <iface> <counter>
get_stat() {
    "$1" ethtool -S "$2" | awk -v key="$3:" '$1 == key {print $2; exit}'
}

line() { printf '%s%*s%s\n' "$BLUE" 50 '' "$RST" | tr ' ' '='; }
header() { echo; line; echo " ${CYAN}$1${RST}"; line; }

# ---------------------------------------------------------------
# 1. Link speed / duplex
# ---------------------------------------------------------------
header "LINK STATUS"
for pair in "ns1 $IF1" "ns2 $IF2"; do
    set -- $pair
    info=$("$1" ethtool "$2")
    speed=$(awk '$1 == "Speed:" {print $2}' <<<"$info")
    duplex=$(awk '$1 == "Duplex:" {print $2}' <<<"$info")
    if [ -z "$speed" ] || [[ "$speed" == Unknown* ]]; then
        scol=$RED
    else
        scol=$GREEN
    fi
    printf " ${BOLD}%-6s${RST} Speed: ${scol}%-12s${RST} Duplex: ${scol}%s${RST}\n" \
        "$2" "${speed:-N/A}" "${duplex:-N/A}"
done

# ---------------------------------------------------------------
# 2. Initial counters
# ---------------------------------------------------------------
tx1_init=$(get_stat ns1 "$IF1" tx_packets)
rx1_init=$(get_stat ns1 "$IF1" rx_packets)
tx2_init=$(get_stat ns2 "$IF2" tx_packets)
rx2_init=$(get_stat ns2 "$IF2" rx_packets)

header "INITIAL COUNTERS"
printf " ${BOLD}%-6s${RST} tx_packets: ${YELLOW}%-10s${RST} rx_packets: ${YELLOW}%s${RST}\n" "$IF1" "$tx1_init" "$rx1_init"
printf " ${BOLD}%-6s${RST} tx_packets: ${YELLOW}%-10s${RST} rx_packets: ${YELLOW}%s${RST}\n" "$IF2" "$tx2_init" "$rx2_init"

# ---------------------------------------------------------------
# 3. Send broadcast frames from eth1
# ---------------------------------------------------------------
header "SENDING $COUNT BROADCAST FRAMES FROM $IF1"
ns1 ef tx "$IF1" rep "$COUNT" eth dmac ff:ff:ff:ff:ff:ff smac ::1
sleep "$SETTLE"

# ---------------------------------------------------------------
# 4. Final counters and comparison
# ---------------------------------------------------------------
tx1_final=$(get_stat ns1 "$IF1" tx_packets)
rx1_final=$(get_stat ns1 "$IF1" rx_packets)
tx2_final=$(get_stat ns2 "$IF2" tx_packets)
rx2_final=$(get_stat ns2 "$IF2" rx_packets)

tx1_delta=$((tx1_final - tx1_init))
rx1_delta=$((rx1_final - rx1_init))
tx2_delta=$((tx2_final - tx2_init))
rx2_delta=$((rx2_final - rx2_init))

header "FINAL COUNTERS"
printf " ${BOLD}%-6s${RST} tx_packets: ${YELLOW}%-10s${RST} rx_packets: ${YELLOW}%s${RST}\n" "$IF1" "$tx1_final" "$rx1_final"
printf " ${BOLD}%-6s${RST} tx_packets: ${YELLOW}%-10s${RST} rx_packets: ${YELLOW}%s${RST}\n" "$IF2" "$tx2_final" "$rx2_final"

header "RESULTS ${DIM}(delta = final - initial)${RST}"
printf " ${BOLD}%-6s${RST} TX: ${YELLOW}%-8s${RST} RX: ${YELLOW}%s${RST}\n" "$IF1" "$tx1_delta" "$rx1_delta"
printf " ${BOLD}%-6s${RST} TX: ${YELLOW}%-8s${RST} RX: ${YELLOW}%s${RST}\n" "$IF2" "$tx2_delta" "$rx2_delta"
echo
printf " Expected: ${BOLD}%s${RST} frames sent\n" "$COUNT"
printf " %s TX = ${BOLD}%s${RST} | %s RX = ${BOLD}%s${RST}\n" "$IF1" "$tx1_delta" "$IF2" "$rx2_delta"
echo

if [ "$tx1_delta" -eq "$rx2_delta" ]; then
    echo " ${GREEN}>>> TEST PASSED: $IF1 TX == $IF2 RX ($tx1_delta frames)${RST}"
    rc=0
else
    echo " ${RED}>>> TEST FAILED: $IF1 TX ($tx1_delta) != $IF2 RX ($rx2_delta)${RST}"
    echo " ${RED}    Difference: $((tx1_delta - rx2_delta)) frames${RST}"
    rc=1
fi
line
exit $rc
