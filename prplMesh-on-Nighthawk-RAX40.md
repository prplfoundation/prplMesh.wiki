# Build

Follow this wiki to build prplWrt with prplMesh which is enabled by default and started automatically:

[Build prplWrt for RAX40 (Nighthawk)](https://git.prpl.dev/prplmesh/prplwrt/wikis/home)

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
export PRPLMESH_PLATFORM_TOOLCHAIN=toolchain-mips_24kc+nomips16_gcc-7.4.0_musl
export PRPLMESH_PLATFORM_TOOLCHAIN_PREFIX=mips-openwrt-linux-musl-
export CMAKE_TOOLCHAIN_FILE=</path/to/prplMesh>/tools/cmake/toolchain/openwrt.cmake
```

3. Build & Install

```bash
source ~/external_toolchain.sh
./tools/maptools.py build map -f CMAKE_BUILD_TYPE=Debug BUILD_TESTS=ON -G Ninja
```
