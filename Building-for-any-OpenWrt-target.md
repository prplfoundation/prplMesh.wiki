# Building for any OpenWrt target

## Building an ipk locally using docker

You can build an ipk locally using for example the following command (replace netgear-rax40 by the target you want to build for) :
```
tools/docker/builder/openwrt/build.sh -v -d netgear-rax40
```

This will generate a prpkmesh*.ipk in your local directory.

Note that this command will first build the whole OpenWrt SDK, before building an ipk.
In other words, expect a long build time the first time you run it for each target, or every time you need to update the SDK.

On subsequent builds, Docker will use its cache and the build will be much faster (only the time it takes to cross-compile prplMesh + the overhead of using make + building the ipk).

