#!/bin/bash

# Telnet SYN (dport 23):
sudo ef tx eth0 rep 1 eth dmac 02:00:00:00:00:01 smac d8:3a:dd:8a:97:0f ipv4 sip 192.168.100.76 dip 192.168.100.200 tcp sport 50000 dport 23 syn 1

# IPv4 UDP from SMAC 00:11:22:33:44:55:
sudo ef tx eth0 rep 1 eth dmac 02:00:00:00:00:01 smac 00:11:22:33:44:55 ipv4 sip 192.168.100.76 dip 192.168.100.200 udp sport 50000 dport 5000
