#!/bin/bash
# Test E-PACL rule on Laguna

# Sends an HTTPS reply packet
sudo ef tx eth0 rep 1 eth dmac 02:00:00:00:00:05 smac d8:3a:dd:8a:97:0f ipv4 sip 192.168.100.76 dip 192.168.100.200 tcp sport 443 dport 50000 ack 1 psh 1

# Sends an ARP Broadcast packet
sudo ef tx eth0 rep 1 eth dmac ff:ff:ff:ff:ff:ff smac d8:3a:dd:8a:97:0f arp oper 1 sha d8:3a:dd:8a:97:0f spa 192.168.100.76 tpa 192.168.100.200
