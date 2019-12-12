# General information on Gl.Inet B1300
## Specs
AC Gigabit Router, 400Mbps(2.4G)+867Mbps(5G) High Speed, DDR3L 256MB RAM/32MB Flash ROM <br>
https://www.gl-inet.com/products/gl-b1300/ <br>
## Where to buy
Amazon: [US](https://www.amazon.com/dp/B079FJKZV8) [DE](https://www.amazon.de/gp/product/B079FJKZV8) [UK](https://www.amazon.co.uk/dp/B079FJKZV8) [ES](https://www.amazon.es/dp/B079FJKZV8) [FR](https://www.amazon.fr/dp/B079FJKZV8)
<br>
Direct E-Mail order from Gl.Inet (click "Buy Minim Kit"): https://www.gl-inet.com/solutions/minim/
<br>
<br>
_Note: the standard units come flashed with Qualcomm firmware and can be upgraded to OpenWRT using the instructions at the end of the document. The Minim Kit units come flashed with OpenWRT based firmware and can be upgraded through the normal firmware upgrade process._

# Build System Setup
If you already have Debian or Ubuntu please use the link below to see the list of additional dependencies to install:<br>
https://openwrt.org/docs/guide-developer/quickstart-build-images<br>
If you need to set one up from scratch and do not know where to start see the link below:<br>
https://openwrt.org/docs/guide-user/additional-software/beginners-build-guide<br>

# Clone the git repository
You need to clone prpl's OpenWRT repo and checkout the `prplmesh-glinet-b1300` branch.<br>
```sh
git clone https://github.com/prplfoundation/openwrt.git --branch prplmesh-glinet-b1300
cd openwrt
OPENWRT_DIR=$(pwd) # we will need it later
```

# Update and install the feeds
```sh
./scripts/feeds update -a
./scripts/feeds install -a
```

# Generate the .config file
```sh
cp glinet_b1300.config .config
make defconfig
```

# Build
```sh
make download
make -j 8 || make -j 1 V=s
```
Run the following command to see the image file:
```sh
ls -l $OPENWRT_DIR/bin/targets/ipq40xx/generic/*.bin
```
Example:
```sh
-rw-r--r-- 1 den den 9437955 Dec 11 18:59 /work/owrt/bin/targets/ipq40xx/generic/openwrt-snapshot-r11173+3-8184429-ipq40xx-generic-glinet_gl-b1300-squashfs-sysupgrade.bin
```

# Flash
## Prepare You PC
- Connect your PC using an Ethernet cable to the Gl.Inet B1300 Ethernet port closest to the USB socket.
- Configure your PC to have static IP address 192.168.1.2 netmask 255.255.255.0
## Method 1 (Using Browser):
- Unplug the power connector
- Push down the Reset button (the one marked with circle, on the same side of the device as the power connector)
- While holding the Reset button plug in the power connector.
- Wait approximately 20sec (the LEDs will change from [on on on] to [on off on] and finally [on on off])
- Release the Reset button
- Point your WEB browser to http://192.168.1.1 (you should see the firmware upgrade UI)
- Use the WEB browser UI to upload and flash the new firmware.
## Method 2 (Using TFTP):
- Set up a TFTP server on your PC (unless already have one)
- Copy the firmware file to the TFTP server root folder
- Rename the firmware file to "lede-gl-b1300.bin"
- Power cycle Gl.Inet B1300
- Use TFTP logs or wait approximately 20sec till the device boots and the upload is complete
- Use ping, SSH client or WEB browser to determine when flashing is complete and OpenWRT firmware has booted.


