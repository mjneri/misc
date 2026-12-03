#!/bin/bash

# NOTE: This is a script that is called by the startup-blinky.service in SystemD.
# /etc/systemd/system/startup-blinky.service
# To enable it and start it, just run:
# sudo systemctl enable startup-blinky
# sudo systemctl start startup-blinky
#
# This works on the custom Pi HAT I made for the Zero 2 W.
# It controls GPIO23, GPIO24, and GPIO25 on the Pi.
# Commands below use raspi-gpio, but it is deprecated as of 20261117, so the 
# recommended way is to use 'pinctrl set' instead.

# Set GPIOs as output
raspi-gpio set 23 op
raspi-gpio set 24 op
raspi-gpio set 25 op

while [ 1 ]
do
    raspi-gpio set 23 dl
    raspi-gpio set 24 dl
    raspi-gpio set 25 dh
	sleep 0.1

	raspi-gpio set 23 dl
    raspi-gpio set 24 dh
    raspi-gpio set 25 dl
	sleep 0.1

    raspi-gpio set 23 dl
    raspi-gpio set 24 dh
    raspi-gpio set 25 dh
	sleep 0.1

    raspi-gpio set 23 dh
    raspi-gpio set 24 dl
    raspi-gpio set 25 dl
	sleep 0.1

    raspi-gpio set 23 dh
    raspi-gpio set 24 dl
    raspi-gpio set 25 dh
	sleep 0.1

    raspi-gpio set 23 dh
    raspi-gpio set 24 dh
    raspi-gpio set 25 dl
	sleep 0.1

    raspi-gpio set 23 dh
    raspi-gpio set 24 dh
    raspi-gpio set 25 dh
	sleep 0.1

    raspi-gpio set 23 dl
    raspi-gpio set 24 dl
    raspi-gpio set 25 dl
	sleep 0.1
done
