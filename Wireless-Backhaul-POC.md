# Setup
[prplwrt-r1.0-prplmesh](https://git.prpl.dev/prplmesh/prplwrt/-/tree/prplwrt-1.0-rc1-prplmesh) on 2 AxePoints - one running controller + agent in certification mode, one running agent only.
AXE_GW - running controller + agent in certification mode (/etc/init.d/prplmesh certification_mode)
AXE_REP - running agent only in certification mode (/etc/init.d/prplmesh certification_mode agent)

---
**NOTE**

AXE_GW can be replaced by RAX40. The reason we need AXEPOINT for the REPEATER is that RAX40 contains an A0 chip, which doesn't support 4addr STA mode and hence cannot be used as 4addr STA which is what is needed for wireless backhaul.
The AxePoint has B0/A1 chip which doesn't have this issue.

---

# Setup configuration
Build an image with latest prplwrt firmware:
```
# build using prplmesh dev/prplmesh-wps-backhaul-sta-onboarding branch
./tools/docker/builder/openwrt/build.sh -v -d intel_mips
# OR 
# build native using https://git.prpl.dev/prplmesh/prplwrt.git
git clone https://git.prpl.dev/prplmesh/prplwrt.git
cd prplwrt
./scripts/gen_config.py intel_mips prpl debug
make -j24
```
**AXE_GW**
1. Flash prplwrt firmware (bin/targets/intel_mips/xrx500/AX6000_2000_ETH_11AXUCI-squashfs-fullimage.img)
1. Deploy prplmesh from the [dev/prplmesh-wps-backhaul-sta-onboarding](https://github.com/prplfoundation/prplMesh/tree/dev/prplmesh-wps-backhaul-sta-onboarding) branch
1. Configure one fronthaul VAP and one backhaul VAP using beerocks_cli:
// Change the MAC address to the wlan0 MAC address in the AXE_GW
```
bml_set_wifi_credentials  AC:9A:96:FB:36:D0 Multi-AP-fAP maprocks1 24g fronthaul
bml_set_wifi_credentials  AC:9A:96:FB:36:D0 Multi-AP-bAP maprocks1 24g backhaul
bml_update_wifi_credentials  AC:9A:96:FB:36:D0
```
**AXE_REP**
1. Flash prplwrt firmware (bin/targets/intel_mips/xrx500/AX6000_2000_ETH_11AXUCI-squashfs-fullimage.img)
1. Deploy prplmesh from the dev/prplmesh-wps-backhaul-sta-onboarding branch

# Test instructions
**AXE_REP:**
```
nc 192.168.1.1 8002
dev_reset_default,name,PrplmeshCTTDUT,program,map,devrole,agent,type,DUT
// change the RUID to the AXE_REP wlan0 MAC address
dev_set_config,name,PrplmeshCTTDUT,program,map,backhaul,0xac9a96fb2805
start_wps_registration,band,24G,WpsConfigMethod,PBC
```
**AXE_GW:**
```
hostapd_cli -iwlan0.0 wps_pbc
```

**Expected result**

WPS onboarding will be triggered by the backhaul manager. Once connected, it will put the wlan1 interface in the bridge, then move the MASTER_DISCOVERY state, and finally, autoconfiguration will complete successfully.

**Known issues**

WPS onboarding fails to succeed if the wlan1 interface is in the bridge during the connection attempt
Sometimes WPS onboarding completes but then the supplicant loses connection and goes back to scanning. If at this point the interface is put in the bridge already - the test will fail.
The workaround is to wait 10 seconds after getting the connected event in the backhaul manager, then proceed to the next phase only if it is still connected