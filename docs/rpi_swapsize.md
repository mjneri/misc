# Increasing Raspberry Pi Zero 2 Swapsize
Reference: https://pimylifeup.com/raspberry-pi-swap-file/

sudo mkdir /etc/rpi/swap.conf.d/

sudo nano /etc/rpi/swap.conf.d/fixedswapsize.conf
```
[Main]
Mechanism=swapfile

[File]
FixedSizeMiB=2046
```
sudo reboot

ls -lh /var/swap