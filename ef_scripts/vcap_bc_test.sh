#!/bin/bash

# Test: will the MESA402 BC Frame ACL rule work for ALL Broadcast frames?

# Frame 1 (control) - UDP frame targeted to the RPi
sudo ef tx eth0 rep 1 eth smac d8:3a:dd:8a:97:0f dmac d8:3a:dd:bc:f0:8f ipv4 sip 192.168.100.150 dip 192.168.100.10 udp

# Frame 2 (Test 1) - Ethernet-type Broadcast frame
sudo ef tx eth0 rep 1 eth smac d8:3a:dd:8a:97:0f dmac ff:ff:ff:ff:ff:ff

# Frame 3 (Test 2) - UDP frame with a Broadcast DMAC
sudo ef tx eth0 rep 1 eth smac d8:3a:dd:8a:97:0f dmac ff:ff:ff:ff:ff:ff ipv4 sip 192.168.100.67 dip 192.168.100.10 udp

# Frame 4 (Test 3) - ARP frame with a Broadcast DMAC
sudo ef tx eth0 rep 1 eth dmac ff:ff:ff:ff:ff:ff smac d8:3a:dd:8a:97:0f arp htype 1 ptype 0x0800 hlen 6 plen 4 oper 1 sha d8:3a:dd:8a:97:0f spa 192.168.100.76 tha 00:00:00:00:00:00 tpa 192.168.100.210


# Frame 5 (Test 4) - E-PACL test - HTTPS reply + ARP Broadcast
sudo ef tx eth0 rep 1 eth dmac 02:00:00:00:00:05 smac d8:3a:dd:8a:97:0f ipv4 sip 192.168.100.76 dip 192.168.100.200 tcp sport 443 dport 50000 ack 1 psh 1
sudo ef tx eth0 rep 1 eth dmac ff:ff:ff:ff:ff:ff smac d8:3a:dd:8a:97:0f arp oper 1 sha d8:3a:dd:8a:97:0f spa 192.168.100.76 tpa 192.168.100.200
