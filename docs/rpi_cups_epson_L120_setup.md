## Setting up Epson L120 Ecotank Printer with CUPS on Pi Zero 2

Main Reference: https://blog.mdminhazulhaque.io/diy-network-printer-epson-l130-and-raspberry-pi-zero

For HP, I needed to install Hplip.

For Epson drivers, it turns out there is `gutenprint`, which I could install through:
```
sudo apt install printer-driver-gutenprint -y
sudo systemctl restart cups
```

Then in the CUPS Web page, I just needed to select Gutenprint as the option.
![alt text](images/cups_l120.png)

Previously, I was using "Epson Inkjet Printer Driver (ESC/P-R) for Linux" which did not work with my printer and it was just resulting in garbage text on the paper (I guess something to do with the rendering(?))

With "CUPS+Gutenprint v5.3.4" as the driver, I am getting good prints now.