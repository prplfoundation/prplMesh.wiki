# Build

Follow this wiki to build prplWrt with prplMesh which is enabled by default and started automatically:

[Build prplWrt for RAX40 (Nighthawk)](https://git.prpl.dev/prplmesh/prplwrt/-/wikis/home)

# Flash

[RAX40 (Nighthawk) Flashing](https://git.prpl.dev/prplwrt/prplwrt/wikis/RAX-40-flashing)

# Cross-compile prplMesh for the RAX40

prplMesh is built as part of prplWrt (In-Tree build).
But if you want to build a newer version, follow these steps:

1. clone prplmesh

```bash
git clone https://github.com/prplfoundation/prplMesh.git
cd prplMesh
```

2. Prepare ~/external_toolchain.sh
```bash
cat ~/external_toolchain.sh
#!/bin/sh

export PRPLMESH_PLATFORM_TYPE=ugw
export PRPLMESH_PLATFORM_BASE_DIR=</path/to/prplwrt>
export STAGING_DIR=${PRPLMESH_PLATFORM_BASE_DIR}/staging_dir/target-mips_24kc+nomips16_musl
export PRPLMESH_PLATFORM_BUILD_NAME=target-mips_24kc+nomips16_musl
export PRPLMESH_PLATFORM_TOOLCHAIN=toolchain-mips_24kc+nomips16_gcc-8.3.0_musl
export PRPLMESH_PLATFORM_TOOLCHAIN_PREFIX=mips-openwrt-linux-musl-
export CMAKE_TOOLCHAIN_FILE=</path/to/prplMesh>/tools/cmake/toolchain/openwrt.cmake
```

3. Build & Install

```bash
source ~/external_toolchain.sh
./tools/maptools.py build map -f CMAKE_BUILD_TYPE=Debug BUILD_TESTS=ON BWL_TYPE=DWPAL -G Ninja
```
4. Deploy - see https://github.com/prplfoundation/prplMesh/pull/676

After deployment, on target, restart prplMesh:

```bash
/etc/init.d/prplmesh restart
```

# Set up certification mode for agent

Running prplmesh agent in certification mode requires setting up the bridge to the ip address defined in the AllInitConfig.txt in the UCC laptop, adding eth1 to the bridge by default (for ethernet backhaul), and changing default values in the prplMesh UCI DB so it will start as Multi-AP agent in WDS-Repeater mode.

## Prerequisites (one time per setup unless reflashing uboot)

update ipaddr in uboot to the testbed AllInitConfig.txt setting.
For example, if the ip address is `192.168.250.141`:

```bash
setenv ipaddr 192.168.250.141
setenv serverip 192.168.250.1
saveenv
reset
```

Note - tftp server, in this case, should be configured with ip address `192.168.250.1`. Make sure there is no other entity in the testbed with the same ip address.

This will result in the `br-lan` ip address also set to 192.168.250.141 by default, and this will survive reboots and even firmware upgrade. The only way to change that is by changing uboot.

# Clean configuration

After/Before flashing a new image - use the `firstboot` to remove old configurations.
This is equivalent to `rm -rf /overlay` which is used on some of the other platforms for that purpose.

## Setting agent certification mode (after firmware upgrade)

```bash
/etc/init.d/prplmesh repeater_mode
```
