# Install the required packages (Debian)

```sh
sudo apt install subversion g++ zlib1g-dev build-essential git python time \
libncurses5-dev gawk gettext unzip file libssl-dev wget \
libelf-dev ecj fastjar java-propose-classpath python3-distutils
```

Check openwrt's page if you use another distro: <https://openwrt.org/docs/guide-developer/quickstart-build-images>


# Clone OpenWRT's repo

```sh
git clone https://github.com/openwrt/openwrt.git
cd openwrt
OPENWRT_DIR=$(pwd) # we will need it later
```


# Update and install the `packages` feed

```sh
./scripts/feeds update -a
./scripts/feeds install -p packages -a
./scripts/feeds install luci
```


# Copy the turris config file

Make a .config file with the following content:

```sh
CONFIG_TARGET_mvebu=y
CONFIG_TARGET_mvebu_cortexa9=y
CONFIG_TARGET_mvebu_cortexa9_DEVICE_cznic_turris-omnia=y
CONFIG_DEVEL=y
CONFIG_TOOLCHAINOPTS=y
CONFIG_BUSYBOX_CUSTOM=y
CONFIG_BUSYBOX_CONFIG_FEATURE_GETOPT_LONG=y
CONFIG_BUSYBOX_CONFIG_GETOPT=y
CONFIG_GCC_USE_EMBEDDED_PATH_REMAP=y
# CONFIG_GCC_USE_VERSION_7 is not set
CONFIG_GCC_USE_VERSION_8=y
CONFIG_GCC_VERSION="8.3.0"
CONFIG_GCC_VERSION_8=y
CONFIG_OPENSSL_ENGINE=y
CONFIG_OPENSSL_PREFER_CHACHA_OVER_GCM=y
CONFIG_OPENSSL_WITH_ASM=y
CONFIG_OPENSSL_WITH_CHACHA_POLY1305=y
CONFIG_OPENSSL_WITH_CMS=y
CONFIG_OPENSSL_WITH_DEPRECATED=y
CONFIG_OPENSSL_WITH_ERROR_MESSAGES=y
CONFIG_OPENSSL_WITH_PSK=y
CONFIG_OPENSSL_WITH_SRP=y
CONFIG_OPENSSL_WITH_TLS13=y
CONFIG_PACKAGE_cgi-io=y
CONFIG_PACKAGE_hostapd=y
CONFIG_PACKAGE_libiwinfo-lua=y
CONFIG_PACKAGE_liblua=y
CONFIG_PACKAGE_liblucihttp=y
CONFIG_PACKAGE_liblucihttp-lua=y
CONFIG_PACKAGE_libopenssl=y
CONFIG_PACKAGE_libstdcpp=y
CONFIG_PACKAGE_libubus-lua=y
CONFIG_PACKAGE_libzmq-nc=y
CONFIG_PACKAGE_lua=y
CONFIG_PACKAGE_luci=y
CONFIG_PACKAGE_luci-app-firewall=y
CONFIG_PACKAGE_luci-app-opkg=y
CONFIG_PACKAGE_luci-base=y
CONFIG_PACKAGE_luci-lib-ip=y
CONFIG_PACKAGE_luci-lib-jsonc=y
CONFIG_PACKAGE_luci-lib-nixio=y
CONFIG_PACKAGE_luci-mod-admin-full=y
CONFIG_PACKAGE_luci-mod-network=y
CONFIG_PACKAGE_luci-mod-status=y
CONFIG_PACKAGE_luci-mod-system=y
CONFIG_PACKAGE_luci-proto-ipv6=y
CONFIG_PACKAGE_luci-proto-ppp=y
CONFIG_PACKAGE_luci-theme-bootstrap=y
CONFIG_PACKAGE_rpcd=y
CONFIG_PACKAGE_rpcd-mod-file=y
CONFIG_PACKAGE_rpcd-mod-iwinfo=y
CONFIG_PACKAGE_rpcd-mod-rrdns=y
CONFIG_PACKAGE_strace=y
CONFIG_PACKAGE_uhttpd=y
CONFIG_PACKAGE_wpa-cli=m
CONFIG_PACKAGE_wpa-supplicant=y
CONFIG_PACKAGE_wpad-basic=m
CONFIG_TARGET_EXT4_BLOCKSIZE=4096
CONFIG_TARGET_EXT4_BLOCKSIZE_4K=y
CONFIG_TARGET_EXT4_RESERVED_PCT=0
CONFIG_TARGET_IMAGES_GZIP=y
CONFIG_TARGET_ROOTFS_EXT4FS=y
CONFIG_TARGET_ROOTFS_PARTSIZE=300
CONFIG_TARGET_ROOTFS_TARGZ=y
```

Then do:

```sh
make defconfig
```


# Build

```sh
make
```


# Cross-compile prplMesh for the Turris Omnia


## Checkout the Turris Omnia development branch:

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