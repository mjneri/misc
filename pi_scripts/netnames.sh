#!/bin/bash

sudo ip netns add ns_eth1
sudo ip netns add ns_eth2

echo "Namespaces created: ns_eth1, ns_eth2."
echo "To run a command on a specific network namespace, do:"
echo "sudo ip netns exec <namespace_name> <command>"
echo "-------------"
echo "NOTE: an alias has been created for 'ip netns exec <namespace>'..."
echo "ipns1 --> sudo ip netns exec ns_eth1"
echo "ipns2 --> sudo ip netns exec ns_eth2"
echo "   To run a command, do for example: ipns1 iperf3 -s"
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
echo ""
echo "ns_eth1 ip: 192.168.101.132/24"
echo "ns_eth2 ip: 192.168.101.142/24"
echo "---"
echo "sample commands: "
echo "sudo ip netns exec ns_eth1 iperf3 -s"
echo "sudo ip netns exec ns_eth2 iperf3 -c 192.168.101.132"
