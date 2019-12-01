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
4. Deploy

Create file `deploy.sh`:

```bash
#!/bin/sh
###############################################################
# SPDX-License-Identifier: BSD-2-Clause-Patent
# Copyright (c) 2019 Tomer Eliyahu (Intel)
# This code is subject to the terms of the BSD+Patent license.
# See LICENSE file for more details.
###############################################################

dbg() {
    [ "$VERBOSE" = "true" ] && echo "$@"
}

err() {
    printf '\033[1;31m'"$@\n"'\033[0m'
}

success() {
    printf '\033[1;32m'"$@\n"'\033[0m'
}

run() {
    dbg "$*"
    "$@" || exit $?
}


usage() {
    echo "usage: $(basename $0) [-hvsmdCD]"
}

main() {
    OPTS=`getopt -o 'hvdb:i:' --long verbose,help,deploy,build-dir:target-ip: -n 'parse-options' -- "$@"`

    if [ $? != 0 ] ; then err "Failed parsing options." >&2 ; usage; exit 1 ; fi

    eval set -- "$OPTS"

    while true; do
        case "$1" in
            -v | --verbose)       VERBOSE=true; shift ;;
            -h | --help)          usage; exit 0; shift ;;
            -d | --deploy)        DEPLOY=true; shift ;;
            -b | --build-dir)     BUILD_DIR="$2"; shift; shift ;;
            -i | --target-ip)     TARGET_IP="$2"; shift; shift ;;
            -- ) shift; break ;;
            * ) err "unsupported argument $1"; usage; exit 1 ;;
        esac
    done

    echo "Start"
    tmpdir=$(mktemp -d)
    mkdir -p ${tmpdir}/opt/prplmesh
    mkdir -p ${tmpdir}/usr

    cp -r ${BUILD_DIR}/out/* ${tmpdir}/opt/prplmesh
    mv ${tmpdir}/opt/prplmesh/lib ${tmpdir}/usr

    dbg "create prplmesh.tar.gz..."
    tar czvf ${BUILD_DIR}/prplmesh.tar.gz -C ${tmpdir}/ .
    rm -rf ${tmpdir}

    [ "$DEPLOY" = "true" ] && {
        echo "scp to target"
        scp -oUserKnownHostsFile=/dev/null -oStrictHostKeyChecking=no ${BUILD_DIR}/prplmesh.tar.gz root@192.168.1.1:/tmp/

        echo "untar prplmesh in target"
        ssh -oUserKnownHostsFile=/dev/null -oStrictHostKeyChecking=no root@192.168.1.1 'tar -xzvf /tmp/prplmesh.tar.gz -C /'

        echo "Deploy prplmesh completed, on target run /etc/init.d/prplmesh.sh restart for changes to take effect."
    }

    echo "Done"
}

VERBOSE=false
BUILD_DIR="build"
TARGET_IP="192.168.1.1"
DEPLOY=false

main $@
```

Deploy to target:

```bash
./deploy.sh -d
```

On target, restart prplMesh:

```bash
/etc/init.d/prplmesh.sh restart
```

