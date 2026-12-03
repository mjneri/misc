#!/bin/bash
# A. Telnet (TCP 23), from the CM4 MAC. Expect an R1 drop.
sudo ef tx eth0 eth dmac 02:00:00:00:00:01 smac d8:3a:dd:8a:97:0f ipv4 sip 192.168.100.76 dip 192.168.100.201 tcp sport 40000 dport 23

# B. ARP request (broadcast), from SMAC 00:11:22:33:44:55. Expect an R2 drop.
sudo ef tx eth0 eth dmac ff:ff:ff:ff:ff:ff smac 00:11:22:33:44:55 arp oper 1 sha 00:11:22:33:44:55 spa 192.168.100.76 tha 00:00:00:00:00:00 tpa 192.168.100.1

# C. SNMP (UDP 161), unknown unicast so it is flooded. Expect an R3 drop of the port 4 copy only.
sudo ef tx eth0 eth dmac 02:00:00:00:00:04 smac d8:3a:dd:8a:97:0f ipv4 sip 192.168.100.76 dip 192.168.100.204 udp sport 40000 dport 161
