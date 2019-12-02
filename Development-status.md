This page gives a high-level overview of the prplMesh development status

## Certifiable controller on Ubuntu NUC

All controller certification tests pass with the source code tag [`r1-controller-certifiable-1`](https://github.com/prplfoundation/prplMesh/releases/tag/r1-controller-certifiable-1).
Logs are kept in ownCloud, see https://ftp.essensium.com/owncloud/index.php/s/ketl3eFhIgwcweZ


## OpenWrt / Turris Omnia

For the OpenWrt targets, the Turris Omnia is the main platform, but we also test with GL.inet BL1300.

[A separate wiki page](prplMesh-on-Turris-Omnia) explains how to build and run on Turris Omnia.

On the controller side, the only feature that works is client steering using 11k beacon requests. Currently this is still using vendor-specific messages to some extent, but they are being converted to EasyMesh messages.

On the agent side, the following features work:

- Controller discovery
- Client connect/disconnect notifications
- ACL-based steering
- 11v-based steering

Only wired backhaul is tested at the moment.


## prplWrt / Netgear Nighthawk RAX40

We also do tests on the Netgear Nighthawk RAX40 using [prplWrt (i.e. OpenWrt with additional feeds)](https://git.prpl.dev/prplwrt/prplwrt/wikis/getstarted).

[A separate wiki page](prplMesh-on-Nighthawk-RAX40) explains how to build and run on Nighthawk RAX40.

The same features as OpenWrt are supported.


## RDK-B

Inside Intel, tests are done with RDK-B running on a Cougar platform. It uses a hostapd fork specific for the Intel WiFi chipset.

This supports all controller and agent features, using vendor-specific messages for the features that are not yet supported on the OpenWrt platform.

## Hardware Purchasing Options
### [Turris Omnia](https://www.turris.cz/en/omnia/)
1GiB or 2GiB of RAM, with wireless cards, black model or metallic 2019 refresh

Amazon: [US](https://www.amazon.com/Turris-RTROM01-2G-Omnia-2GB/dp/B01MG47OY3/) [DE](https://www.amazon.de/dp/B07XCKK146/) [UK](https://www.amazon.co.uk/Turris-hi-performance-printserver-virtual-dual-core/dp/B07XCKK146/) [ES](https://www.amazon.es/Turris-Omnia-RTROM01-CE-High-Performance-Source/dp/B07XCKK146/) [FR](https://www.amazon.fr/Turris-Omnia-RTROM01-CE-High-Performance-Source/dp/B07XCKK146/)

### [Netgear Nighthawk RAX40](https://www.netgear.com/home/products/networking/wifi-routers/RAX40.aspx)
A.K.A. AX3000, AX 4-stream

Amazon: [US](https://www.amazon.com/dp/B07PCMG75T) [DE](https://www.amazon.de/gp/product/B07NCR8696) [UK](https://www.amazon.co.uk/NETGEAR-Nighthawk-4-Stream-Router-Medium/dp/B01IX2AO48/) [ES](https://www.amazon.es/Netgear-RAX40-100PES-Nighthawk-Velocidad-standard/dp/B07NCR8696/) [FR](https://www.amazon.fr/NETGEAR-Nighthawk-Routeur-maisons-intelligentes/dp/B07NCR8696/)