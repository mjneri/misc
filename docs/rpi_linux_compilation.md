# RPi Linux Compilation (Compiled Notes)

## Loading a 4.19 Kernel on RPi 4B
I Was able to compile a 4.19 kernel **on** a Raspberry Pi 4B. I had to do the ff.
- Downgrade the bootloader to https://github.com/raspberrypi/rpi-eeprom/releases/tag/v2021.03.18-138a1
- Flash `2020-05-27-raspios-buster-armhf` to an SD Card (downloaded from https://downloads.raspberrypi.org/raspios_armhf/images/)
- Get `start4.elf` and `fixup4.dat` from https://github.com/raspberrypi/firmware/tree/1.20210527/boot and replace the files in the boot partition of the SD Card (to get around the "`start4.elf not compatible`" errors).


Then, recompiled the kernel so that `lan78xx` is a loadable module. I did the ff.:
> *Main Reference: [How to compile a custom Raspberry Pi OS kernel - Tech Explorations](https://techexplorations.com/raspberry-pi/how-to-compile-a-custom-raspberry-pi-os-kernel/#user-content-cross-compiling-the-kernel)*


Downloaded the RPi Linux source from https://github.com/raspberrypi/linux/releases/tag/raspberrypi-kernel_1.20200601-1 **directly on the RPi.**
  - Note: it is the same kernel version as the Pi OS:
  ![alt text](images/rpi_linux_compilation_img1.png)
        
Installed the dependencies:
```
sudo apt install git bc bison flex libssl-dev make libc6-dev libncurses5-dev
```
- Note: encountered an error with the installation, so I had to run this command:
   ```
   sudo apt-get update --alow-releaseinfo-change
   ```
- *Taken from: [This must be accepted explicitly before updates for this repository can be applied. See apt-secure(8) manpage for details | Linux Tutorials](https://linuxtutorials.org/This-must-be-accepted-explicitly-before-updates-for-this-repository-can-be-applied-See-apt-secure-8-manpage-for-details/)*

Run this command
```
cd linux
KERNEL=kernel71
make ARCH=arm
```
    
Then run "make menuconfig" to make the LAN78xx module loadable.

(Optional) Modify UTS_SYSNAME in include/linux/uts.h

Then build the kernel using this command:
```
make ARCH=arm zImage modules dtbs
```

Once done, mount the boot partition:
```
sudo mkdir /mnt/fat32
sudo mount /dev/mmcblk0p1 /mnt/fat32
```
Install the kernel modules:
```
sudo make modules_install
```

Then, copy the kernel and DTBs to the boot partition:
```
KERNEL=kernel7l
sudo cp /mnt/fat32/$KERNEL.img /mnt/fat32/$KERNEL-backup.img
sudo cp arch/arm/boot/zImage /mnt/fat32/$KERNEL.img
sudo cp arch/arm/boot/dts/*.dtb /mnt/fat32/
sudo cp arch/arm/boot/dts/overlays/*.dtb* /mnt/fat32/overlays/
sudo cp arch/arm/boot/dts/overlays/README /mnt/fat32/overlays/
sudo umount mnt/fat32
```

Reboot, then confirm that the new kernel is loaded:
![alt text](images/rpi_linux_compilation_img2.png)

### Loading the Customized Drivers
1. Copy modified drivers (provided by the user) to the RPi - using SCP, flash drives, etc.
2. Copy the contents of `linux-4.19/drivers` to `linux-raspberrypi-kernel_1.20200601-1/`
3. Replace `drivers/net/usb/lan78xx.c` with `lan78xx_modified_2024-04-23.c`
4. Use "`make menuconfig`" and also enable KSZ9897 Support:
![alt text](images/rpi_linux_compilation_img3.png)

5. Re-compile and install the kernel module:
```
make drivers/net/usb/lan78xx.ko -j4
sudo make modules_install -j4
sudo modprobe -rv lan78xx
sudo modprobe -v lan78xx
```

#### Observations:
- With all combinations of the EEPROM RGMII delay settings (modified thru MPLAB Connect on a Windows PC), the EVB-KSZ9897 was still initialized properly:
![alt text](images/rpi_linux_compilation_img4.png)
    
- To check EEPROM settings, use ethtool:
![alt text](images/rpi_linux_compilation_img5.png)
    
- However, once I disabled the IBA thru the jumper, I observed the eth1 interface go up even though the IBA initialization failed:
![alt text](images/rpi_linux_compilation_img6.png)

However, I still see lan78xx_open executing, meaning I was not able to replicate the exact issue.


## RPi 5 MACsec - Recompiling Kernel
TBD

## RPi XRDP
TBD

## RPi 5 PTP Track Hound
TBD

## Using packETH on RPi 5

## Password-less SSH
>*Reference: [Setting up Visual Studio Code for remote development on a Raspberry Pi](https://www.youtube.com/watch?v=Lt65Z30JcrI)*

Steps:
1. Open powershell
2. Run `ssh-keygen.exe` (*press enter only... don't enter a password*). See example below:
![alt text](images/passwordless_ssh_1.png)
3. Copy the public key to the Raspberry Pi. Example below:
![alt text](images/passwordless_ssh_2.png)