
# Build prplMesh statically

## # 0) General config

a) FoldersINSTALL_FOLDER: /tmp/prpl as install folder. 
INSTALL_FOLDER_LIBS: Where the compiled libraries where installed 
b) Install toolchainSet the toolchain configuration in prplMesh

## 1) Dependencies
### 1a) Install static library dependencies
Install all dbg versions of the library dependencies to have the static ('.a') versions of the libraries. For 'dummy' linux target in Ubuntu this means:libzmq3-dev libjson-c-dev libssl-dev/libssl1.0-dev libreadline-dev
Other static library dependencies that might be necessary when building: libnorm-dev libpgm-dev libsodium-dev

### 1b) Cross compile dependencies (Econet)For the 'dummy'/linux implementation, the dependencies are:a) json-cb) zeromqc) openssl
For a) and b) I just used the master branch in some git repos online.git clone https://github.com/json-c/json-c.git
git clone https://github.com/zeromq/libzmq.git

For a) and b):
Configure: (set enable-shared=yes for dynamic library)
./configure --host=mipsel-linux-gnu --enable-shared=no --prefix=$INSTALL_FOLDER_LIBS
make V=1 install to install in INSTALL_FOLDER_LIBS.

For c) I copied the openssl 1.0.1p from the SDK (already configured):make INSTALL_PREFIX=$INSTALL_FOLDER_LIBS INSTALLTOP=$INSTALL_FOLDER_LIBS OPENSSLDIR=$INSTALL_FOLDER_LIBS  clean
make INSTALL_PREFIX=$INSTALL_FOLDER_LIBS INSTALLTOP=$INSTALL_FOLDER_LIBS OPENSSLDIR=$INSTALL_FOLDER_LIBS  install

## 2) Build prplmesh
### 2a) Build for Linux
cmake -DBUILD_TESTS=ON -DCMAKE_BUILD_TYPE=Debug  -H. -B./build  -DCMAKE_VERBOSE_MAKEFILE=1 -DCMAKE_INSTALL_PREFIX=/tmp/prpl/   -DBUILD_FULL_STATIC=ON 
make -C build/ -jmake -C build/ install

### 2b) Build for compiled dependencies

cmake -DBUILD_TESTS=ON -DCMAKE_BUILD_TYPE=Debug -DCMAKE_INSTALL_PREFIX=/tmp/prpl/ -H. -B./build  -DCMAKE_VERBOSE_MAKEFILE=1  -DCMAKE_TOOLCHAIN_FILE=tools/cmake/toolchain/econet.cmake  -DCMAKE_PREFIX_PATH=$INSTALL_FOLDER_LIBS -DCMAKE_FIND_ROOT_PATH=$INSTALL_FOLDER_LIBS -DPKG_CONFIG_PATH=$INSTALL_FOLDER_LIBS  -DPKG_CONFIG_PATH=/usr/bin/pkg-config -DBUILD_FULL_STATIC=ON
make -C build/ -j
make -C build/ install
This installs in /tmp/prpl/


**For Econet:**

## 3)  USB stick
USB stick for EconetTo prevent RAM usage by the binaries, a USB stick can be mounted on /tmp/prpl (EXT2 partitions work)

## 4) Install binaries
Pack and copy the contents of /tmp/prpl into the folder /tmp/prpl of the deviceE.g.: cd /tmp/prpl/ && tar czf ../prpl_inst.tgz * Copy prpl_inst.tgz to the root folder of the FTP server
If binaries were build statically nothing else needs to be copied (check!)
In the device prompt: cd /tmp/prpl
ftpget 192.168.1.2 prpl_inst.tgz prpl_inst.tgz -u test -p test
tar xzf prpl_inst.tgz
rm prpl_inst.tgz

## 5) Copy updated config if necessary:
cd config
ftpget 192.168.1.2 beerocks_agent.conf beerocks_agent.conf -u test -p test
ftpget 192.168.1.2 beerocks_controller.conf beerocks_controller.conf -u test -p test
cd ..

## 6) Free RAM (Optional)
When copying something under /tmp/ it is apparently using RAM. Remounting the USB drive (in /tmp/prpl) would free that memory
