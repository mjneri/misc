#!/bin/bash
# Reference: https://serverfault.com/questions/127636/force-local-ip-traffic-to-an-external-interface

sudo ip netns add ns_eth1
sudo ip netns add ns_eth2

echo "Namespaces created: ns_eth1, ns_eth2."
echo "To run a command on a specific network namespace, do:"
echo "sudo ip netns exec <namespace_name> <command>"
echo "..."

# Add eth1/eth2 to the namespaces
sudo ip link set eth1 netns ns_eth1
sudo ip link set eth2 netns ns_eth2

# Assign IP Addresses
sudo ip netns exec ns_eth1 ip addr add dev eth1 192.168.101.132/24
sudo ip netns exec ns_eth2 ip addr add dev eth2 192.168.101.142/24

# Bring the links up!
sudo ip netns exec ns_eth1 ip link set dev eth1 up
sudo ip netns exec ns_eth2 ip link set dev eth2 up

echo ""
echo "Done setting up namespaces! Once done, simply delete the namespaces! Run the following:"
echo "sudo ip netns del ns_eth1"
echo "sudo ip netns del ns_eth2"