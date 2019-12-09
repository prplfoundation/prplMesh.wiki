This guide will get you through setting up your development environment for building and running prplMesh on Ubuntu.
The steps for native Ubuntu are available in the [README.md](https://github.com/prplfoundation/prplMesh/blob/master/README.md) and are pretty straight forward.

Users who don't have a native Linux machine should refer to this guide, which explains how to set up a VM (Virtual Machine) running Ubuntu (or any other Linux distribution) for building and running prplMesh.
 
# Prerequisites

1. [Enable hyper_v](https://docs.microsoft.com/en-us/virtualization/hyper-v-on-windows/quick-start/enable-hyper-v) in your operating system
2. [Create Ubuntu 19.04 VM](https://docs.microsoft.com/en-us/virtualization/hyper-v-on-windows/quick-start/quick-create-virtual-machine) - Use the quick create and select **Ubuntu 19.04 LTS**
3. Once you get the prompt that "The virtual machine was created successfully", click **Edit settings**
4. For best performance:
   * Processor --> Use the maximum number of processors (directly affects build time) - "Percent of total system resources" should be 100
   * Keep network adapter using the **default switch** (we will set up proxy later if used by your organization)
   * Make sure that **Security --> Secure boot** is disabled
   * Click **Apply** --> **OK** --> **Connect** --> **Start**
6. Follow Ubuntu installation steps

At this point Ubuntu should start and have networking running. Follow the [README.md](https://github.com/prplfoundation/prplMesh/blob/master/README.md) to build prplMesh for the first time natively or skip it and use the [docker builder](https://github.com/prplfoundation/prplMesh/blob/master/tools/docker/builder/README.md) and [docker runner](https://github.com/prplfoundation/prplMesh/blob/master/tools/docker/runner/README.md) to build without updating your VM.

---
**NOTE**

If you are working behind a Proxy server - see proxy settings section

---

# Fixing network issues (proxy settings)

- Use the internal switch (hyper v configuration)
- Update proxy in the system - open network settings and set up manual proxy - check it is working in Firefox browser
- [Update proxy for apt](https://askubuntu.com/questions/257290/configure-proxy-for-apt) - needed for `apt` commands which use a different proxy than the system (don't ask me why)
- [Update proxy for docker](https://docs.docker.com/config/daemon/systemd/)
- [Update proxy for docker containers (see the second answer)](https://stackoverflow.com/questions/47827496/how-to-configure-docker-container-proxy)

---

**Example proxy settings**
```bash
http_proxy=http://proxy-blah.someorganization.com:911
https_proxy=http://proxy-blah.someorganization.com:911
```

---

# Fix resolution

hyper v display drivers have only one resolution option and can only be changed by editing grub.
Follow this [guide](https://blogs.msdn.microsoft.com/virtual_pc_guy/2014/09/19/changing-ubuntu-screen-resolution-in-a-hyper-v-vm/) to change the resolution (normally 1920x1080 should be sufficient)

# Fix snap issues

Snap (Snappy) is a replacement package manager used in Ubuntu, and many applications distributors are starting to shift towards using snap instead of dpkg.
For some reason, snap is broken in hyper v when you start but can be easily fixed:

```bash
sudo apt purge snapd
sudo apt install snapd
```

# install packages
After this step, you will have all you need to develop prplMesh in your newly created Ubuntu VM. We will install all packages needed for building and running prplMesh, as well as debugging tools (`gdb`, `wireshark`), `slack` (our main communication channel - ask to join `prplMesh-dev`), `vscode` (my preferred editor) and of course `docker` which we will use to simulate multiple nodes in the same VM by running multiple prplMesh instances in separate containers.
For more information on running prplMesh in containers, see [docker runner](https://github.com/prplfoundation/prplMesh/blob/master/tools/docker/runner/README.md).

```bash
sudo apt update
sudp apt upgrade
sudo apt install gdb curl gcc cmake binutils git autoconf autogen libtool pkg-config \
	libreadline-dev libncurses-dev libssl-dev libjson-c-dev libnl-genl-3-dev libzmq3-dev \
	python python-yaml python-paramiko repo docker.io
sudo apt install wireshark 
sudo snap install code
sudo snap install slack --classic
```

# Fixing disk size

Hyper V will create a dynamically sized virtual disk for your VM with 11GB size by default. You can change that, but it won't change the fact that the guest OS still thinks the disk size is 11GB. You will soon get to low disk space issues by building more than one prplMesh environment, but no worries - we can resize the main partition using `fdisk`.
We first need to convert the disk to a new disk with fixed size (see edit disk once the VM is shut down) and then follow this [guide](https://askubuntu.com/questions/116351/increase-partition-size-on-which-ubuntu-is-installed)

# Shared folders
Setting up a shared folder between the host and the guest is not as straight forward as it should be.
Here's how to make it work ([reference tutorial](https://linuxhint.com/shared_folders_hypver-v_ubuntu_guest/)):
1. Make sure SMB is enabled in your windows features
2. Share a folder -> properties -> sharing -> share folder
3. Write down the shared folder network path. For example, `\\MYLAPTOP\MyFolder`
4. On the VM, find our the IP address of your host
    - Method 1 - `nslookup <HOSTNAME>`
    - Method 2 - `ping <HOSTNAME>`
    
     Write it down - we'll refer to it as IPADDR
5. Install cifs-utils - `sudo apt install cifs-utils`
6. create the mount directory - `mkdir ~/SharedFolder`
7. mount it - `sudo mount -t cifs //<IPADDR>/<FOLDER> ~/SharedFolder -o user=<user>,domain=<domain>`
8. optional - enable automount - see https://wiki.ubuntu.com/MountWindowsSharesPermanently
To summarize - just add the following (replace your credentials) to `/etc/fstab`:
```bash
//<HOSTNAME>/<SHARE> <local folder> cifs user=<USER>,password=<PASSWORD>,domain=ger
```

For example:
```bash

//TBELIYAH-MOBL/Users/tbeliyah/Documents/work /home/tbeliyah/mnt cifs user=tbeliyah,password=*********,domain=ger
```
That's it! Hope you have shared folders and are as happy as I was.

# Final thoughts

At this point, you should be good to go! if you find a way to easily switch proxy settings, please let me know in the comments or edit this page. My current way is simply having 2 VMs - one for outside the office and one for the inside of it with proxy... Surely there's a better way :)