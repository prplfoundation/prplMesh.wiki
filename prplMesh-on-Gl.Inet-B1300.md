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
git clone git@github.com:dob71/openwrt.git --branch prplmesh-glinet-b1300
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
  They are located in the root of the openwrt repo folder. The files can be applied using the device WEB UI<br>
  `UPLOAD ARCHIVE...` button on the `System`->`Backup/Flash Firmware` page.
- Make sure both radios are enabled and at least one Wireless SSID is configured on each<br>
  _Note: If you are setting up both, router and extender set the same SSIDs on both (auto-configuration isn't working yet)_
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
- Prepare ~/prplmesh_build_vars.sh<br>
  Run this while in openwrt folder or replace ${PWD} with the full path to that folder.
  ```sh
  cat <<EOF > ~/prplmesh_build_vars.sh
  #!/bin/sh
  export PRPLMESH_PLATFORM_BASE_DIR=${PWD}
  export PRPLMESH_PLATFORM_BUILD_NAME=target-arm_cortex-a7+neon-vfpv4_musl_eabi
  export STAGING_DIR=\${PRPLMESH_PLATFORM_BASE_DIR}/staging_dir/${PRPLMESH_PLATFORM_BUILD_NAME}
  export PRPLMESH_PLATFORM_TOOLCHAIN=toolchain-arm_cortex-a7+neon-vfpv4_gcc-7.4.0_musl_eabi
  export PRPLMESH_PLATFORM_TOOLCHAIN_PREFIX=arm-openwrt-linux-muslgnueabi-
  export CMAKE_TOOLCHAIN_FILE=./tools/cmake/toolchain/openwrt.cmake
  export PRPLMESH_WLAN1_IFACE=wlan1
  export PRPLMESH_WLAN2_IFACE=wlan0
  export PRPLMESH_BH_WIRE_IFACE=eth0
  export PRPLMESH_BWL_TYPE=NL80211
  EOF
  ```
- Clone prplmesh (don't forget to leave the openwrt folder after the step above)
  ```sh
  git clone https://github.com/prplfoundation/prplMesh.git --branch dev/owrt-build-tweaks
  cd prplMesh
  ```
- Build prplMesh<br>
  _Note: remove the ./build folder when switching between different platforms_
  ```sh
  source ~/prplmesh_build_vars.sh
  rm -Rf ./build
  cmake -Bbuild -DCMAKE_TOOLCHAIN_FILE="${CMAKE_TOOLCHAIN_FILE}" -H. && make -j8 -C build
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
## Start the prplmesh services on a router device
The command below starts both EasyMesh agent and controller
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
It should say "... agent operational". 
```
root@MINIM:/# /opt/prplmesh/scripts/prplmesh_utils.sh status
/opt/prplmesh/scripts/prplmesh_utils.sh: status
2427 /opt/prplmesh/bin/beerocks_agent
2437 /opt/prplmesh/bin/beerocks_agent
2439 /opt/prplmesh/bin/beerocks_agent
2449 /opt/prplmesh/bin/beerocks_monitor
2450 /opt/prplmesh/bin/beerocks_monitor
2425 /opt/prplmesh/bin/ieee1905_transport
2424 /opt/prplmesh/bin/local_bus
OK Main agent operational
OK wlan0 radio agent operational
OK wlan1 radio agent operational
```
If it doesn't, check if your wireless interfaces are up (either through the `luci` web interface, or with its command-line counterpart `uci`). Examine the logs that are located under `/tmp/beerocks/logs`.

# CLI
You can use CLI to examine the state and control prplmesh operation. Start the CLI by running:
```sh
/opt/prplmesh/bin/beerocks_cli
```
Once the CLI session is started, you can check the content of the connection map by issuing `bml_conn_map` command.
When the agent is started up on a repeater, it should show up in the connection map.
You can also try to check if connecting a client works by connecting a device to the advertised SSID, then checking that it shows up in the connection map.<br>
Example for a controller and an agent (no clients):
```
root@MINIM-GW:~# /opt/prplmesh/bin/beerocks_cli
Welcome to BeeRocks CLI 1.4.0 Build date 2019-12-14 23:11:52
Enter 'help' for help, 'exit' to exit
bml_connect: return value is: BML_RET_OK, Success status
Connected to BeeRocks BML CLI.
onboard_status = 0
Connected to BeeRocks Master CLI.
>>bml_conn_map
bml_nw_map_query: return value is: BML_RET_OK, Success status
>>
GW_BRIDGE: name: GW_MASTER, mac: 00:00:0c:0d:0e:00, ipv4: 192.168.1.1
    ETHERNET: mac: 00:00:0c:0d:0e:01
        IRE_BACKHAUL: mac: e4:95:6e:45:16:56, ch: 0, bw: 160H
            IRE_BRIDGE: name: IRE_04:f0, mac: 00:01:02:03:04:f0, ipv4: 192.168.1.188
                ETHERNET: mac: 00:01:02:03:04:f1
                RADIO: wlan1 mac: 00:01:02:03:04:05, ch: 149, bw: 80L, freq: 5745MHz
                    fVAP[0]: wlan1.0 bssid: 00:01:02:03:04:05, ssid: den-test-5
                RADIO: wlan0 mac: 00:11:12:13:14:15, ch: 6, bw: 40L, freq: 2437MHz
                    fVAP[0]: wlan0.0 bssid: 00:11:12:13:14:15, ssid: den-test-2.4
    RADIO: wlan0 mac: 00:95:6e:45:14:fc, ch: 11, bw: 40L, freq: 2462MHz
        fVAP[0]: wlan0.0 bssid: 00:95:6e:45:14:fc, ssid: den-test-2.4
    RADIO: wlan1 mac: 00:95:6e:45:14:fd, ch: 36, bw: 80L, freq: 5180MHz
        fVAP[0]: wlan1.0 bssid: 00:95:6e:45:14:fd, ssid: den-test-5

>>bml_nw_map_query
bml_nw_map_query: return value is: BML_RET_OK, Success status
>>Name: GW_MASTER, Type: GW (1), State: Connected (2), MAC: 00:00:0c:0d:0e:00, IP: 192.168.1.1, Backhaul: 00:00:00:00:00:00
  Radio[0]: Interface: wlan0, Vendor: Intel, Channel: 11, Bandwidth: 40, CAC Completed: 1, AP Active: true, Driver Version: nl80211
    VAP[0]: BSSID: 00:95:6e:45:14:fc, SSID: den-test-2.4
  Radio[1]: Interface: wlan1, Vendor: Intel, Channel: 36, Bandwidth: 80, CAC Completed: 1, AP Active: true, Driver Version: nl80211
    VAP[0]: BSSID: 00:95:6e:45:14:fd, SSID: den-test-5

Name: IRE_04:f0, Type: IRE (2), State: Connected (2), MAC: 00:01:02:03:04:f0, IP: 192.168.1.188, Backhaul: e4:95:6e:45:16:56
  Radio[0]: Interface: wlan1, Vendor: Intel, Channel: 149, Bandwidth: 80, CAC Completed: 1, AP Active: true, Driver Version: nl80211
    VAP[0]: BSSID: 00:01:02:03:04:05, SSID: den-test-5
  Radio[1]: Interface: wlan0, Vendor: Intel, Channel: 6, Bandwidth: 40, CAC Completed: 1, AP Active: true, Driver Version: nl80211
    VAP[0]: BSSID: 00:11:12:13:14:15, SSID: den-test-2.4
```

# Caveats
- Autoconfiguration doesn't work yet. Therefore, you should preconfigure the device with the required APs, and make sure the gateway and repeaters all have the same configuration.
- There is no push-button onboarding and wireless backhaul hasn't been tested, stick to wired backhaul for now. The default config file sets wired backhaul.
- The default configuration uses `br-lan` as the bridge inteface. Make sure that a bridge with that name exists, and that all the WiFi interfaces and the wired backhaul are in that bridge.
- The WiFI interfaces, wired backhaul interface and bridge must all have different MAC addresses.
