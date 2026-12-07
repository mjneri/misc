# Setting Up a new Pi OS Install
*Created this doc as a reference for my future self, because a 3-year-old Pi OS 12 install for my Pi 5 recently got corrupted... R.I.P. to all my files/scripts/projects there...* ☠️

### Setup steps Checklist
- [ ] Install Pi OS with RPi Imager
    - Use Pokemon names for the hostname (Pi 4B/CM4 get Gen 4, Pi 5 gets Gen 5)
- [ ] On Windows, add a new entry to `.ssh/config` so that I only need to use the hostname to SSH, instead of the IP address
    - e.g., `ssh victini` to connect to victini.local
- [ ] Install `neofetch`/`fastfetch`
- [ ] Create a `Projects/` folder within `~/`
- [ ] Enable `spidev` through `raspi-config`
- [ ] [Password-less SSH](#password-less-ssh)
- [ ] [`eth0` static IP](#static-ip-setup-on-eth0)
- [ ] `wlan0` --> configure to connect to known WiFi access points using `nmtui`
- [ ] [`xrdp` setup](#rpi-xrdp)
- [ ] `packETH` setup
- [ ] Wireshark setup (including sudo-less packet capture on `eth0`)
- [ ] Setup PTP Track Hound
- [ ] Download known git projects to the Pi (e.g., `mesa`, etc.)



## Password-less SSH
>*Reference: [Setting up Visual Studio Code for remote development on a Raspberry Pi](https://www.youtube.com/watch?v=Lt65Z30JcrI)*

Steps:
1. Open powershell
2. Run `ssh-keygen.exe` (*press enter only... don't enter a password*). See example below:<br>
![alt text](images/passwordless_ssh_1.png)
3. Copy the **public key** to the Raspberry Pi. Example below:<br>
![alt text](images/passwordless_ssh_2.png)

**NOTE**: If `.ssh/authorized_keys` doesn't exist on the Pi yet, just create that file before doing **Step 3** again above.



## Static IP Setup on `eth0`
This is fairly simple since it is done only within `nmtui`.



## RPi XRDP
> Reference: [How to Setup Raspberry Pi Remote Desktop](https://pimylifeup.com/raspberry-pi-remote-desktop/)

#### Steps:
1. Update/upgrade the Pi: `sudo apt update && sudo apt upgrade`
2. Install the xrdp package: `sudo apt-get install xrdp -y`
3. Add the default user to the xrdp config so that it can work with XRDP. See the link below to enable the default user to use RDP:<br>
https://forums.raspberrypi.com/viewtopic.php?t=323471&start=25 <br>
```
Re: bullseye: xrdp not working for user "pi"
Thu May 19, 2022 6:38 pm

This works for me:

$ adduser pi
$ nano /etc/X11/xrdp/xorg.conf

Find :
Option "DRMDevice" "/dev/dri/renderD128"

Change to:

#Option "DRMDevice" "/dev/dri/renderD128"
Option "DRMDevice" ""


reboot

login XRDP with user pi

regards
```

If RDP gives a black screen, but right-clicking shows options, see: <br>
https://forums.raspberrypi.com/viewtopic.php?t=379580

Try disabling "Auto login to desktop" through `sudo raspi-config > 1 > S6` <br>
When prompted, say yes to "auto login to CLI/command-line", but say no on the next prompt when "auto login to desktop" appears.<br>
Then, reboot again.


## Wireshark setup on Pi 5
Start by installing Wireshark: `sudo apt-get update && sudo apt-get install wireshark -y`

When prompted on whether non-superusers should be able to capture packets, select 'Yes'.<br>
![alt text](images/rpi_new_os_setup_img2.png)

Then, add the user account to the wireshark group so we can launch it without sudo. `sudo usermod -aG wireshark $USER`

Then, reboot the Pi, and connect to it via RDP once done.
Wireshark should show eth0 even without being launched with sudo.<br>
![alt text](images/rpi_new_os_setup_img3.png)


## Using packETH on RPi 5
First install the dependencies and download the repo:
```
git clone https://github.com/jemcek/packeth
sudo apt-get install -y autoconf automake libgtk-3-dev pkg-config
```

Then, run the install steps:
```
cd packeth
./autogen.sh
./configure
make
make install
```

Lastly, add the following to ~/.bashrc:
```
xhost si:localuser:root
```
This allows us to launch packETH in RDP with `sudo`, which it needs to be able to send packets.<br>
![alt text](images/rpi_new_os_setup_img4.png)


## RPi 5 PTP Track Hound
TBD




