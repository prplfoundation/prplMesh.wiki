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
```


# Update and install the `packages` feed

```sh
./scripts/feeds update -a
./scripts/feeds install -p packages -a
./scripts/feeds install luci
```


# Copy the turris config file

Make a .config file with the following content:

```
CONFIG_TARGET_mvebu=y
CONFIG_TARGET_mvebu_cortexa9=y
CONFIG_TARGET_mvebu_cortexa9_DEVICE_cznic_turris-omnia=y
CONFIG_DEVEL=y
CONFIG_TOOLCHAINOPTS=y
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

Edit `tools/cmake/toolchain/turris-omnia.cmake` and change `PLATFORM_BASE_DIR` to point to your openwrt repo (adapt `PLATFORM_BUILD_NAME` and `PLATFORM_TOOLCHAIN` if needed).


## Build prplMesh

First export STAGING<sub>DIR</sub> to OpenWRT's staging directory, something like:

```sh
export STAGING_DIR=/home/$USER/openwrt/staging_dir/target-arm_cortex-a9+vfpv3_musl_eabi/
```

Next, build with the toolchain file:

```sh
./prplMesh/tools/maptools.py build map -f MSGLIB=zmq BUILD_TESTS=ON CMAKE_BUILD_TYPE=Debug CMAKE_TOOLCHAIN_FILE=./prplMesh/tools/cmake/toolchain/turris-omnia.cmake 
```

Currently the builds fails on undefined references, I'll update this page when it's working.