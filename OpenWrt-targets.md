# Building for any OpenWrt target

## Built ipk

The CI currently builds ipks that can be directly deployed to the targets.
To get them, go to the [pipelines page](https://gitlab.com/prpl-foundation/prplMesh/pipelines?scope=branches&page=1), then click on the latest pipelines for the `master` branch. From there, you can choose the job that corresponds to your target.

On the jobs page, you can use the "browse" button on the left to browse the artifacts and find the ipk.


## Building an ipk locally using docker

You can build an ipk locally using for example the following command (replace netgear-rax40 by the target you want to build for) :
```
tools/docker/builder/openwrt/build.sh -d netgear-rax40
```

This example will generate a "prplmesh*.ipk" file in the `./build/netgear-rax40` directory.

Note that this command will first build the whole OpenWrt SDK, before building an ipk.
In other words, expect a long build time the first time you run it for each target, or every time you need to update the SDK.

On subsequent builds, Docker will use its cache and the build will be much faster (only the time it takes to cross-compile prplMesh + the overhead of using make + building the ipk).

## Deploying an ipk

The `tools/deploy_ipk.sh` is a script in `tools/` that allows you to:
- copy the ipk to the target
- remove any existing prplMesh version
- install the new one

It can be invoked like this:
```sh
tools/deploy_ipk.sh <path_to_ipk>
```

Make sure you're not running another opkg command at the same time.