# General information on Gl.Inet B1300
## Specs
AC Gigabit Router, 400Mbps(2.4G)+867Mbps(5G) High Speed, DDR3L 256MB RAM/32MB Flash ROM<br>
https://www.gl-inet.com/products/gl-b1300/ <br>
## Where to buy
Amazon: [US](https://www.amazon.com/dp/B079FJKZV8) [DE](https://www.amazon.de/gp/product/B079FJKZV8) [UK](https://www.amazon.co.uk/dp/B079FJKZV8) [ES](https://www.amazon.es/dp/B079FJKZV8) [FR](https://www.amazon.fr/dp/B079FJKZV8)
<br>
Direct E-Mail order from Gl.Inet (click "Buy Minim Kit"): https://www.gl-inet.com/solutions/minim/
<br>
<br>
_Note: the standard units come flashed with Qualcomm firmware and can be upgraded to OpenWRT using the instructions further in the document. The Minim Kit units come flashed with OpenWRT based firmware and can be upgraded through the normal firmware upgrade process._

# Build System Setup
If you already have Debian or Ubuntu please use the link below to see the list of additional dependencies to install:<br>
https://openwrt.org/docs/guide-developer/quickstart-build-images<br>
If you need to set one up from scratch and do not know where to start see the link below:<br>
https://openwrt.org/docs/guide-user/additional-software/beginners-build-guide<br>

# Clone the git repository
You need to clone prpl's OpenWRT repo and checkout the `prplmesh-glinet-b1300` branch.<br>
_Note: the most of the hostapd work is now done in prplWRT repo (not OpenWRT)._<br>
_Here is the repo URL: https://git.prpl.dev/prplmesh/prplwrt.git_<br>
_Use the prplWRT repo if you can, but beware the instructions are not yet tested and/or updated and you'll need a few files from the old OpenWRT repo linked below._<br>
```sh
git clone https://github.com/prplfoundation/openwrt.git --branch prplmesh-glinet-b1300
cd openwrt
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
make -j8 || make -j1 V=s
```
Run the following command to see the image file:
```sh
ls -l ./bin/targets/ipq40xx/generic/*.bin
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
- Push down the Reset button (the left one if facing the buttons, it's marked with a circular arrow)
- While holding the Reset button plug in the power connector.
- Wait approximately 20sec (the LEDs will change from [on on on] to [on off on] and finally [on on off])
- Release the Reset button
- Point your WEB browser to http://192.168.1.1 (you should see the firmware upgrade UI)
- Use the WEB browser to upload and flash the new firmware.
## Method 2 (Using TFTP):
- Set up a TFTP server on your PC (unless already have one)
- Copy the firmware file to the TFTP server root folder
- Rename the firmware file to "lede-gl-b1300.bin"
- Power cycle Gl.Inet B1300
- Use TFTP logs or wait approximately 20sec till the device boots and the upload is complete
- Use ping, SSH client or WEB browser to determine when flashing is complete and OpenWRT firmware has booted (the default OpenWRT IP address is also 192.168.1.1).

# Complete OpenWRT setup
- Point your WEB browser to http://192.168.1.1
- Set a password
- Set up the device as an extender or a router<br>
  By default the device is a router. If you'd like to set it up as an extender
  delete the WAN bridge, move `eth1` to the LAN bridge and change LAN to use 
  DHCP instead of the static IP assignment. You can use the example config files below.<br>
  Router config: ```owrt-cfg-gateway.tar.gz```<br>
  Extender config: ```owrt-cfg-extender.tar.gz```<br>
  They are located in the root of the openwrt folder.
- Make sure both radios are enabled and at least one Wireless SSID is configured on each
- Configure your own unique MAC address on the LAN bridge interface, example:
  ```sh
  uci set network.lan.macaddr="00:01:02:03:04:F0"
  ```
- Configure your own unique MAC addresses for the radios, example:
  ```sh
  uci set wireless.default_radio0.macaddr="00:01:02:03:04:05"
  uci set wireless.default_radio1.macaddr="00:11:12:13:14:15"
  ```
  alternative commands (older UCI format, use with ```owrt-cfg-extender.tar.gz``` example config):
  ```sh
  uci set wireless.wifinet0.macaddr="00:01:02:03:04:05"
  uci set wireless.wifinet1.macaddr="00:11:12:13:14:15"
  ```
- Commit and apply the changes
  ```sh
  uci commit
  /etc/init.d/network restart
  ```
- Verify that the MAC addresses are unique (example)
  ```sh
  root@MINIM:/# ifconfig | grep HWaddr
  br-lan    Link encap:Ethernet  HWaddr 00:01:02:03:04:F0
  eth0      Link encap:Ethernet  HWaddr E4:95:6E:45:12:34
  eth1      Link encap:Ethernet  HWaddr E4:95:6E:45:56:78
  wlan0     Link encap:Ethernet  HWaddr 00:11:12:13:14:15
  wlan1     Link encap:Ethernet  HWaddr 00:01:02:03:04:05
  ```

# Cross-compile prplMesh for Gl.Inet B1300
- Prepare ~/external_toolchain.sh<br>
  Run this while in openwrt folder or replace ${PWD} with the full path to that folder.
  ```sh
  cat <<EOF > ~/external_toolchain.sh
  #!/bin/sh
  export PRPLMESH_PLATFORM_TYPE=openwrt
  export PRPLMESH_PLATFORM_BASE_DIR=${PWD}
  export PRPLMESH_PLATFORM_BUILD_NAME=target-arm_cortex-a7+neon-vfpv4_musl_eabi
  export STAGING_DIR=${PRPLMESH_PLATFORM_BASE_DIR}/staging_dir/${PRPLMESH_PLATFORM_BUILD_NAME}
  export PRPLMESH_PLATFORM_TOOLCHAIN=toolchain-arm_cortex-a7+neon-vfpv4_gcc-7.4.0_musl_eabi
  export PRPLMESH_PLATFORM_TOOLCHAIN_PREFIX=arm-openwrt-linux-muslgnueabi-
  export CMAKE_TOOLCHAIN_FILE=./tools/cmake/toolchain/openwrt.cmake
  EOF
  ```
- Clone prplmesh (don't forget to leave the openwrt folder after the step above)
  ```sh
  git clone https://github.com/prplfoundation/prplMesh.git 
  cd prplMesh
  ```
- Build prplMesh<br>
  _Note: remove the ./build folder when switching between different platforms_
  ```sh
  source ~/external_toolchain.sh
  cmake -Bbuild -DCMAKE_TOOLCHAIN_FILE="${CMAKE_TOOLCHAIN_FILE}" -H.
  make -C build
  ```
# Deploy to the device

If you can connect to your device through SSH, you can use the script that simplifies the deployment. It requires sshpass:<br>
```sh
sudo apt-get install sshpass
```
If you have to copy the files using the USB stick you still can use the script to create tarball ready for extraction on the target device (just run the tool with `-p` option). If you prefer to deploy manually, strip all the binaries then copy `./build/out/lib` to `/usr/lib` and everything else under `/opt/prplmesh/` folders on the device.

Deploying using the script (run it in prplMesh repo folder):
```sh
$PRPLMESH_PLATFORM_BASE_DIR/package_owrt.sh root@192.168.1.1
```
# Run it on the device
## Configure prplmesh agent
The configuration files are located under ```/opt/prplmesh/config``` folder.
For Gl.Inet B1300 you need to modify the following settings in the ```/opt/prplmesh/config/beerocks_agent.conf```:
```
...
[backhaul]
backhaul_preferred_bssid=
backhaul_wire_iface_type=ETHERNET
<<< backhaul_wire_iface=eth1
>>> backhaul_wire_iface=eth0
...
[agent1]
radio_identifier=00:00:00:00:00:02
hostap_iface_type=WIFI_INTEL
<<< hostap_iface=wlan2
>>> hostap_iface=wlan1
hostap_ant_gain=0
sta_iface=#wlan3
enable_repeater_mode=0
...
```
## Start the prplmesh services on a router device
The command below stars both EasyMesh agent and controller
```sh
/opt/prplmesh/scripts/prplmesh_utils.sh start
```
## Start the prplmesh services on an extender device
On a repeater/extender, only the agent should be started
```sh
/opt/prplmesh/scripts/prplmesh_utils.sh -m A start
```
## Checking that it works
```sh
/opt/prplmesh/scripts/prplmesh_utils.sh status
```
It should say "... agent operational". If it doesn't, check if your wireless interfaces are up (either through the `luci` web interface, or with its command-line counterpart `uci`). Examine the logs that are located under `/tmp/beerocks/logs`.

# CLI
You can use CLI to examine the state and control prplmesh operation. Start the CLI by running:
```sh
/opt/prplmesh/bin/beerocks_cli
```
Once the CLI session is started, you can check the content of the connection map by issuing `bml_conn_map` command.
When the agent is started up on a repeater, it should show up in the connection map.
You can also try to check if connecting a client works by connecting a device to the advertised SSID, then checking that it shows up in the connection map.

# Caveats
- Autoconfiguration doesn't work yet. Therefore, you should preconfigure the device with the required APs, and make sure the gateway and repeaters all have the same configuration.
- There is no push-button onboarding and wireless backhaul hasn't been tested, stick to wired backhaul for now. The default config file sets wired backhaul.
- The default configuration uses `br-lan` as the bridge inteface. Make sure that a bridge with that name exists, and that all the WiFi interfaces and the wired backhaul are in that bridge.
- The WiFI interfaces, wired backhaul interface and bridge must all have different MAC addresses.
