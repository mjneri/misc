#!/bin/bash
# Send a TCP packet to the EDS2 CPU Port... (after running 'mesa-cmd interface ip add 1')
sudo ef tx eth0 rep 1 eth smac d8:3a:dd:8a:97:0f dmac 00:01:c1:00:00:00 ipv4 sip 5.6.7.8 dip 192.168.100.11 tcp dport 80
