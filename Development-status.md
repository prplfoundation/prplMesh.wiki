This page gives a high-level overview of the prplMesh development status

## Certifiable controller on Ubuntu NUC

See https://github.com/prplfoundation/prplMesh/milestone/4 for details.

Almost all features required for controller certification are finished. Only one remains open, see https://github.com/prplfoundation/prplMesh/pull/266

Most tests have passed, logs are kept in ownCloud, see https://ftp.essensium.com/owncloud/index.php/s/ketl3eFhIgwcweZ


## OpenWrt / Turris Omnia

For the OpenWrt targets, the Turris Omnia is the main platform, but we also test with GL.inet BL1300.

For the time being, the setup is still a little bit complicated. It is explained on [a separate wiki page](prplMesh-on-Turris-Omnia). The changes needed for this are on a separate branch and are being merged into master. Both controller and agent work on OpenWrt.

On the controller side, the only feature that works is client steering using 11k beacon requests. Currently this is still using vendor-specific messages to some extent, but they are being converted to EasyMesh messages.

On the agent side, the following features work:

- Controller discovery
- Client connect/disconnect notifications
- ACL-based steering
- 11v-based steering

Only wired backhaul is tested at the moment.


## prplWrt / Netgear Nighthawk RAX40

We also do tests on the Netgear Nighthawk RAX40 using prplWrt (i.e. OpenWrt with additional feeds). See https://git.prpl.dev/prplwrt/prplwrt/wikis/getstarted for setting up.

This work has just started.

The same features as OpenWrt are supported.


## RDK-B

Inside Intel, tests are done with RDK-B running on a Cougar platform. It uses a hostapd fork specific for the Intel WiFi chipset.

This supports all controller and agent features, using vendor-specific messages for the features that are not yet supported on the OpenWrt platform.
