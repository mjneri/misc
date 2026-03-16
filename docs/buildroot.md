# Buildroot
**Building an Image for a specific platform in a different folder (instead of inside buildroot-mchp)**

Reference:
- [Getting started :: Microchip UNG BSP Documentation](https://microchip-ung.github.io/bsp-doc/bsp/2025.09/getting-started.html)
- [EVB-KSZ9477: How to Use the Linux DSA Driver](https://support.microchip.com/s/article/EVB-KSZ9477--How-to-Use-the-Linux-DSA-Driver)

For example, consider this directory setup:
```
woobat@unova:~/br2_at91/2025.04$ pwd
/home/woobat/br2_at91/2025.04

woobat@unova:~/br2_at91/2025.04$ ls
buildroot-at91  buildroot-external-microchip  evb_ksz9477  sama5d3_eds
```
        
I want to build an image for the evb_ksz9477. The folder is currently empty.
    
To load the defconfig, first do:
```
$ cd buildroot-at91
$ make BR2_EXTERNAL=../buildroot-external-microchip/ O=../evb_ksz9477/ sama5d3_xplained_headless_defconfig
```
        
This should load the necessary files inside evb_ksz9477.
Then, it should be possible to change the config through:
```
$ cd ../evb_ksz9477
$ make menuconfig
```        
And build:
```
$ make -j30
```
