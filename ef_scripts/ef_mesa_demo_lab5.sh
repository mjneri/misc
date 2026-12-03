#!/bin/bash

# Send TCP packet with DPORT 80 to the LAN9668 CPU port
sudo ef tx eth0 rep 1 eth smac d8:3a:dd:8a:97:0f dmac 00:01:c1:00:00:00 ipv4 sip 1.2.3.4 dip 5.6.7.8 tcp dport 80

# Send same packet, but with DPORT 90
sudo ef tx eth0 rep 1 eth smac d8:3a:dd:8a:97:0f dmac 00:01:c1:00:00:00 ipv4 sip 1.2.3.4 dip 5.6.7.8 tcp dport 90
