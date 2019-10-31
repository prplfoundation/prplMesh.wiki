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

## USB

Prepare a USB key with a FAT32 / ext2/3/4 / btrfs / XFS filesystem.
Note that not all USB keys are recognized by the device. 
If the device reboots very quickly after the flashing procedure began, try again with another USB key.

- Copy the generated medkit and sysupgrade files from `bin/targets/mvebu/cortexa9/` to the root of you USB key.
If you choose to rename the medkit file (you don't need to), make sure it still matches "omnia-medkit*.tar.gz".
- Disconnect every other USB key from the Turris Omnia and plug you USB key in.
- Power on the device and hold down the reset button until 4 LEDs are on, then release.
- Wait approximately 2 minutes for the Turris Omnia to flash itself with the temporary image, during which LEDs will change multiple times.

- Once the flashing is done, connect a computer to the Omnia and apply the sysupgrade:
```
 ssh root@192.168.1.1; mount /dev/sda1 /mnt; sysupgrade /mnt/openwrt-mvebu-turris-omnia-sysupgrade.img.gz
```
- Wait another minute for the final OpenWrt image to be flashed. The Turris Omnia will reboot itself and you can remove the flash drive.

## SSH key

Once you flashed the new image, make sure to add an SSH public key to the list of authorized keys, so that you can later login with SSH.
You can do so on the web interface by navigating to `System -> Administration -> SSH-Keys`.

# Cross-compile prplMesh for the Turris Omnia


## Checkout the Turris Omnia development branch:

From prplMesh's repo:

```sh
git checkout dev/turris-omnia-support

```

Edit `tools/cmake/toolchain/turris-omnia.cmake` and change `PLATFORM_BASE_DIR` to point to your openwrt local repo.


## Build prplMesh

Next, set the `STAGING_DIR` and build with the toolchain file (adapt the `STAGING_DIR` value if needed):

```sh
STAGING_DIR="${OPENWRT_DIR}/staging_dir/target-arm_cortex-a9+vfpv3_musl_eabi/" CMAKE_TOOLCHAIN_FILE=./prplMesh/tools/cmake/toolchain/turris-omnia.cmake ./prplMesh/tools/maptools.py build map -f MSGLIB=zmq BUILD_TESTS=ON CMAKE_BUILD_TYPE=Debug
```


## Copy files to the device in `/opt/beerocks`

If you can connect to your device through SSH, you can do something like this (replace `USER_DEVICE` with your username and device IP):

```sh
USER_DEVICE=root@192.168.1.1
ssh "$USER_DEVICE"  mkdir -p /opt/beerocks
scp -r build/install/* "$USER_DEVICE":/opt/beerocks
```


## Run it on the device

Currently, `LD_LIBRARY_PATH` has to be set to `/opt/beerocks/lib` to be able to use the binaries. That will be fixed in the future.

The `prplMesh` utils scripts already sets it for you, so you can just do:

```sh
/opt/beerocks/scripts/prplmesh_utils.sh start
```

On a repeater, only the agent should be started, which can be done with the following command.

```sh
/opt/beerocks/scripts/prplmesh_utils.sh -m A start
```

Currently, there are a number of caveats for the device setup.

- Autoconfiguration doesn't work yet. Therefore, you should preconfigure the device with the required APs, and make sure the gateway and repeaters have the same configuration.
- Wireless backhaul hasn't been tested, so you should probably stick to wired backhaul. The default config file sets wired backhaul.
- The default configuration uses `br-lan` as the bridge inteface. Make sure that a bridge with that name exists, and that the APs and the wired backhaul link are in that bridge.
- The backhaul interface must have a different MAC address than the bridge interface. The (wired) backhaul interface is configured as `eth1` by default, so make sure the bridge has a different MAC address than eth1.


## Checking that it works

You can check the status with:

```sh
/opt/beerocks/scripts/prplmesh_utils.sh status
```

It should say "XXX agent operational". If it doesn't, check if you wireless interfaces are up (either through the `luci` web interface, or with its command-line counterpart `uci`).


### CLI

If you want to use `beerocks_cli`:

```sh
LD_LIBRARY_PATH=/opt/beerocks/lib /opt/beerocks/bin/beerocks_cli
```

Once you're connected, you can check the content of the connection map by issuing `bml_conn_map`.

When the agent is started up in a repeater, it should show up in the connection map.

You can also try if connecting a client works by connecting a device to the advertised SSID, then check that it was added on the connection map (it should have been).

### beerocks_analyzer
You can also use the analyzer to check the connection map for changes.
You need to use the branch `bugfix/revive-beerocks_analyzer`, and follow [the README](https://github.com/prplfoundation/prplMesh/blob/bugfix/revive-beerocks_analyzer/tools/beerocks_analyzer/README.md).