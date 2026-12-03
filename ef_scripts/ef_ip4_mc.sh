#!/bin/bash
# Multicast frame example

sudo ef tx eth0 rep 1 eth smac d8:3a:dd:bc:f0:8f dmac 01:00:5e:00:00:ff ipv4 sip 10.2.3.1 dip 224.0.0.22 igmp
