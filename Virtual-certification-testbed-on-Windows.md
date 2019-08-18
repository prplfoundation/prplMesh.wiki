# Overview

Building and running prplMesh on Windows host is required for testing with WiFi Alliance WTS application which can run only on Windows.

This wiki explains how to run the certification testbed *virtually* on a single Windows machine in "dummy" mode.
In this mode, `C:\WiFi-TestSuite\cmds\WTS-MAP\AllInitConfig_MAP.txt` is updated so that all devices are on `127.0.0.1` (localhost), each on a different port.
We run a python script which replies `STATUS RUNNING\r\n` followed by `STATUS, SUCESS\r\n` on every command received and run it on all ports *except* for the DUT port.
We build and run prplMesh using Docker desktop for Windows, create a container mapping port 5000 to the Windows host which is configured as the DUT port in the `AllInitConfig_MAP.txt` file.
Finally, we run the `wts.exe` application, which starts sending CAPI commands to all of the testbed devices. Each device but the DOT is handled by the `wts-dummy.py` script. The DUT commands are received by prplMesh WTS CLI which runs on port 5000.

# Prerequisites

- Install [Docker Desktop](https://docs.docker.com/docker-for-windows/install/)
- Install [git for Windows](https://git-scm.com/download/win)
- Install [Python3 for Windows](https://www.python.org/downloads/)
- Install [WiFi-Test suite 10.6.0 for EasyMesh](https://www.wi-fi.org/members/certification-testing/wi-fi-test-suite)
- Copy [AllInitConfig_MAP.txt](https://github.com/prplfoundation/prplMesh/blob/dev/windows/framework/wfa/AllInitConfig_MAP.txt) to `C:\WiFi-TestSuite\cmds\WTS-MAP\`
- Open Git bash
- Login to docker - `docker login`
- pull prplMesh-runner:windows - `./tools/docker/image-pull.sh -t windows` *

---
**NOTE**

In order to run prplMesh on Windows, we use Docker for windows, and the windows image from [prplfoundationinc/prplmesh-runner](https://cloud.docker.com/u/prplfoundationinc/repository/docker/prplfoundationinc/prplmesh-runner).
This image contains all the tools for both building and running prplMesh from within the container.

---

# Building & Running

## Creating a container

In order to build and run, we first need to create the container from the `prplmesh-windows` image:

```bash
docker container run -v //c/Users/prplMesh/dev1/:/work/dev1 --privileged -p 5000:5000 --expose 5000 --name gateway -d --user=0:0 --interactive --tty --entrypoint bash --rm prplmesh-windows
```

This command creates a new container and mounts `C:\Users\prplMesh\dev1` to `/work/dev1` in the container. The container is run in privileged mode (needed for prplmesh_utils.sh to set up dummy interfaces), maps and port 5000 to the host which will be used for receiving the CAPI commands from the WTS application.

---
**NOTE**

If you are unable to share folders to docker (due to firewall), remove the `-v //c/Users/prplMesh/dev1/:/work/dev1` part and do `git clone https://github.com/prplfoundation/prplMesh.git` inside the container.

---

## Building

Log into the container using `docker container exec -it gateway bash`.
If this is the first time, clone prplMesh (or don't, if you have it mounted), then build directly using `maptools.py`:

```bash
git clone https://github.com/prplfoundation/prplMesh.git # skip this step if prplMesh is mounted
git checkout dev/windows # development branch
./prplMesh/tools/maptools.py build map -f CMAKE_BUILD_TYPE=Debug BUILD_TESTS=ON
```

## Running prplMesh

Once `prplMesh` is built, start it using prplmesh_utils.sh:

```bash
./build/install/scripts/prplmesh_utils.sh start
```

At this point prplMesh is running. Verify it is running using:

```bash
./build/install/scripts/prplmesh_utils.sh status
```

Now we can start the cli ucc listener on port 5000, to get CAPI commands which will be sent from the WTS application running on the Windows host:

```bash
./build/install/bin/beerocks_cli -u 5000
```

## Running ucc-dummy.py
Run `ucc-dummy.py` in the host from PowerShell or git bash:

```bash
python3 prplMesh/framework/wfa/ucc-dummy.py
```

The script will listen for all CAPI commands coming from the `wts.exe` application and reply with `STATUS, RUNNING\r\n` followed by `STATUS, COMPLETED\r\n`. Only the port used for the DUT (e.g. prplMesh) is not used.

## Running WiFi-TestSuite wts.exe application

Open PowerShell and navigate to `C:\WiFi-TestSuite\bin`.
Run any test case - for example:

```batch
.\wts.exe --prog MAP --testcase MAP-5.6.1
```

The WTS application will start and send commands to all devices in the testbed. The `wts-dummy.py` script will reply on behalf of all devices except for the DUT.
prplMesh running in the container will receive commands and respond to the WTS application.

Debug and hack away!