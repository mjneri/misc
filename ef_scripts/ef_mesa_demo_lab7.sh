#!/bin/bash

sudo ef tx eth0 rep 1 eth smac d8:3a:dd:bc:f0:ef dmac d8:3a:dd:bc:f0:8f ipv4 sip 192.168.100.150 dip 192.168.100.10 udp
sudo ef tx eth0 rep 1 eth smac d8:3a:dd:bc:f0:ef dmac ff:ff:ff:ff:ff:ff
