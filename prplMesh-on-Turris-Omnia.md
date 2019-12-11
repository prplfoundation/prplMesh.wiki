# Install the required packages (Debian)

```sh
sudo apt install subversion g++ zlib1g-dev build-essential git python time \
libncurses5-dev gawk gettext unzip file libssl-dev wget \
libelf-dev ecj fastjar java-propose-classpath python3-distutils
```

Check openwrt's page if you use another distro: <https://openwrt.org/docs/guide-developer/quickstart-build-images>


# Clone the git repository

You need to clone prpl's OpenWRT repo and checkout the `prplmesh-turris-omnia` branch.

```sh
git clone https://github.com/prplfoundation/openwrt.git
cd openwrt
git checkout prplmesh-turris-omnia
OPENWRT_DIR=$(pwd) # we will need it later
```


# Update and install the `packages` feed

```sh
./scripts/feeds update -a
./scripts/feeds install -p packages -a
./scripts/feeds install luci
```


# Copy and apply the config file

```sh
cp turris_omnia.config .config
```

Then apply the config by doing:

```sh
make defconfig
```


# Build

```sh
make
```
The generated images will be in `bin/targets/mvebu/cortexa9/`.

# Flash

The instructions below come from [the device page](https://openwrt.org/toh/turris/turris_omnia).

Note that there is currently an issue with the medkit generated from the master branch when you try to replace TurrisOS with OpenWRT. When instructed to use the medkit, use the one from [the website](http://downloads.openwrt.org/releases/18.06.4/targets/mvebu/cortexa9/omnia-medkit-openwrt-18.06.4-mvebu-cortexa9-turris-omnia-initramfs.tar.gz) and not the one you built.

## USB

Prepare a USB key with an ext2/3/4 filesystem.
Note that not all USB keys are recognized by the device. 
If the device reboots very quickly after the flashing procedure began, try again with another USB key.

- Copy the sysupgrade file you generated from `bin/targets/mvebu/cortexa9/` to the root of you USB key.
- Copy the medkit file from [the website](http://downloads.openwrt.org/releases/18.06.4/targets/mvebu/cortexa9/omnia-medkit-openwrt-18.06.4-mvebu-cortexa9-turris-omnia-initramfs.tar.gz) to the root of you USB key.
If you choose to rename the medkit file (you don't need to), make sure it still matches "omnia-medkit*.tar.gz".
- Disconnect every other USB key from the Turris Omnia and plug you USB key in.
- Power on the device and hold down the reset button until 4 LEDs are on, then release.
- Wait approximately 2 minutes for the Turris Omnia to flash itself with the temporary image, during which LEDs will change multiple times.

- Once the flashing is done, connect a computer to the Omnia and apply the sysupgrade:
```
ssh root@192.168.1.1
mount /dev/sda1 /mnt
sysupgrade /mnt/openwrt-mvebu-turris-omnia-sysupgrade.img.gz
```
- Wait another minute for the final OpenWrt image to be flashed. The Turris Omnia will reboot itself and you can remove the flash drive.

## TFTP

You need a computer running a dhcp and tftp server connected to the WAN port of the device.

Here is an example tftp configuration file for Debian/Ubuntu:
```
# /etc/default/tftpd-hpa 
  
TFTP_USERNAME="tftp" 
TFTP_DIRECTORY="/srv/tftp" 
TFTP_ADDRESS="0.0.0.0:69" 
TFTP_OPTIONS="--secure"
```
And here is an example configuration file for dhcpd:
```
subnet 192.168.1.0 netmask 255.255.255.0 {
    range 192.168.1.10 192.168.1.20;
    option routers 192.168.1.254;

    next-server 192.168.1.254;
    option tftp-server-name "192.168.1.254";
}
```
In this example, the computer uses the IP `192.168.1.254`.

- Extract the [medkit file from the website](http://downloads.openwrt.org/releases/18.06.4/targets/mvebu/cortexa9/omnia-medkit-openwrt-18.06.4-mvebu-cortexa9-turris-omnia-initramfs.tar.gz) and copy dtb + zImage to your TFTP server (rename if desired).
- Start both services: 
```
systemctl start isc-dhcp-server
systemctl start tftpd-hpa
```
- Connect Turris Omnia WAN port to your dhcp/tftp server.
- Connect serial console and interrupt U-Boot. To do so you need to get to U-Boot prompt by hitting enter several times early after powering up till you see '⇒' prompt. Once you get there, enter the following commands one at a time:
```
dhcp
setenv serverip 192.168.1.254
tftpboot 0x01000000 zImage
tftpboot 0x02000000 dtb
bootz 0x01000000 - 0x02000000
```
- OpenWrt will now boot from ramdisk. Connect a computer to one of the lan ports (the Omnia will be at `192.168.1.1`).
- Download `openwrt-mvebu-turris-omnia-sysupgrade.img.gz` (the one you built locally) to `/tmp/` via scp (or wget if WAN connection is available):
```
scp openwrt-mvebu-cortexa9-cznic_turris-omnia-sysupgrade.img.gz root@192.168.1.1:/tmp
```
- do `openwrt-mvebu-cortexa9-cznic_turris-omnia-sysupgrade.img.gz`
- Wait another minute for the final OpenWrt image to be flashed. The Turris Omnia will reboot itself.

## SSH key

Once you flashed the new image, make sure to add an SSH public key to the list of authorized keys, so that you can later login with SSH.
You can do so on the web interface by navigating to `System -> Administration -> SSH-Keys`.

# Cross-compile prplMesh for the Turris Omnia

1. clone prplmesh

```bash
git clone https://github.com/prplfoundation/prplMesh.git
cd prplMesh
```

2. Prepare ~/external_toolchain.sh
```bash
cat ~/external_toolchain.sh
#!/bin/sh
export PRPLMESH_PLATFORM_TYPE=turris-omnia
export PRPLMESH_PLATFORM_BASE_DIR=<path_to_openwrt>
export PRPLMESH_PLATFORM_BUILD_NAME=target-arm_cortex-a9+vfpv3_musl_eabi
export STAGING_DIR=${PRPLMESH_PLATFORM_BASE_DIR}/staging_dir/${PRPLMESH_PLATFORM_BUILD_NAME}
export PRPLMESH_PLATFORM_TOOLCHAIN=toolchain-arm_cortex-a9+vfpv3_gcc-8.3.0_musl_eabi
export PRPLMESH_PLATFORM_TOOLCHAIN_PREFIX=arm-openwrt-linux-muslgnueabi-
export CMAKE_TOOLCHAIN_FILE=./tools/cmake/toolchain/openwrt.cmake
```

Replace <path_to_openwrt> to point to your local openwrt build.

3. Build prplMesh

```
source external_toolchain.sh
cmake -Bbuild -DCMAKE_TOOLCHAIN_FILE="${CMAKE_TOOLCHAIN_FILE}" -H.
make -C build
```

## Copy files to the device in `/opt/prplmesh`

If you can connect to your device through SSH, you can do something like this (replace `USER_DEVICE` with your username and device IP):

```sh
USER_DEVICE=root@192.168.1.1
ssh "$USER_DEVICE"  mkdir -p /opt/prplmesh
scp -r build/out/* "$USER_DEVICE":/opt/prplmesh
scp -r build/out/lib/* "$USER_DEVICE":/usr/lib
```


## Run it on the device

```sh
/opt/prplmesh/scripts/prplmesh_utils.sh start
```

On a repeater, only the agent should be started, which can be done with the following command.

```sh
/opt/prplmesh/scripts/prplmesh_utils.sh -m A start
```

Currently, there are a number of caveats for the device setup.

- Autoconfiguration doesn't work yet. Therefore, you should preconfigure the device with the required APs, and make sure the gateway and repeaters have the same configuration.
- Wireless backhaul hasn't been tested, so you should probably stick to wired backhaul. The default config file sets wired backhaul.
- The default configuration uses `br-lan` as the bridge inteface. Make sure that a bridge with that name exists, and that the APs and the wired backhaul link are in that bridge.
- The backhaul interface must have a different MAC address than the bridge interface. The (wired) backhaul interface is configured as `eth1` by default, so make sure the bridge has a different MAC address than eth1.


## Checking that it works

You can check the status with:

```sh
/opt/prplmesh/scripts/prplmesh_utils.sh status
```

It should say "XXX agent operational". If it doesn't, check if you wireless interfaces are up (either through the `luci` web interface, or with its command-line counterpart `uci`).


### CLI

If you want to use `beerocks_cli`:

```sh
/opt/prplmesh/bin/beerocks_cli
```

Once you're connected, you can check the content of the connection map by issuing `bml_conn_map`.

When the agent is started up in a repeater, it should show up in the connection map.

You can also try if connecting a client works by connecting a device to the advertised SSID, then check that it was added on the connection map (it should have been).

### beerocks_analyzer
You can also use the analyzer to check the connection map for changes.
You need to use the branch `bugfix/revive-beerocks_analyzer`, and follow [the README](https://github.com/prplfoundation/prplMesh/blob/bugfix/revive-beerocks_analyzer/tools/beerocks_analyzer/README.md).