This page gives a high-level overview of the prplMesh development status.

# Development status

## Agile board
A [shorter-term sprint planning](https://github.com/prplfoundation/prplMesh/projects/1) is kept on an agile board.

### Team Anakin

[**Tomer**](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Atomereli)
[Coral](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Acoralmalachi)
[Gal](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Agalvien)
[Lior](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Alioramram)

### Team Obi-Wan

[**Arnout**](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Aarnout)
[Ran](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Aranregev)
[Anton](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Aabelog)
[Vlad](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3AVladyslavTupikin)

### Team Rebel Alliance

[**Raphaël**](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Armelotte)
[Mario](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Amariomaz)
[Vitalii](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Avitalii-komisarenko)
[Mila](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Amila-sh)

### Team Palpatine

[**Alex**](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Akantera800)
[Moran](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Amorantr)
[Adam](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Aadam1985d)
[Itay](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Aitayx)

### Individual contributors

[Denis](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Adob71)
[Eduardo](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Aedjaguilar)
[Frederik](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Afvbogaert)
[Juan](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Ajuanschroeder)
[Yuriy](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Ayuriymasechko)
[Ivan](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Amutespirit)
[Oleksii](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=assignee%3Aoponomar)
[_unassigned_](https://github.com/prplfoundation/prplMesh/projects/1?card_filter_query=no%3Aassignee)


## Scrum planning meeting

Scrum meetings occur every 2 weeks and mark the start and end of a sprint.
They are normally scheduled on a Monday, at 14:30 UTC (EU winter time) or 13:30 UTC (EU summer time). 
This time was chosen so that people on both sides of the Atlantic can join.
The meeting uses [Zoom](https://zoom.us/), in the zoom room with zoom ID 552-074-716

Last-1 scrum meeting: 2020-05-04 13:30 UTC 
**[Click here for the presentation](https://docs.google.com/presentation/d/1U4A7h4pVkBIAK1zDs1PgzClXmYwfXDzSu2fxA3-1gJI/edit?usp=sharing)**

Last scrum meeting: 2020-05-18 13:30 UTC
**[Click here for the presentation](https://docs.google.com/presentation/d/1rXBDMmN37331u1-1Pkk9HiY-wVGv_27Xis8EjM3xAv8/edit?usp=sharing)**

Next scrum meeting: 2020-06-01 13:30 UTC

## Planning estimates

[Milestone 2 gantt chart](milestone2_planning.gan)

# Details
## Table of Contents
1. [Certifiable controller on Ubuntu NUC](#Certifiable-controller-on-Ubuntu-NUC)
2. [OpenWrt](#OpenWrt)
3. [prplWrt](#prplWrt)
4. [RDK-B](#RDK-B)
5. [Hardware Purchasing Options](#Hardware-Purchasing-Options)
6. [Planning](#Planning)

## Certifiable controller on Ubuntu NUC

All controller certification tests pass with the source code tag [`r1-controller-certifiable-1`](https://github.com/prplfoundation/prplMesh/releases/tag/r1-controller-certifiable-1).
Logs are kept in ownCloud, see https://ftp.essensium.com/owncloud/index.php/s/ketl3eFhIgwcweZ


## OpenWrt

For the OpenWrt targets, the Turris Omnia is the main platform, but we also test with GL.inet B1300.

[A separate wiki page](prplMesh-on-Turris-Omnia) explains how to build and run on Turris Omnia.

The instructions, binaries and UCI configs for Gl.Inet B1300 can be found here:<br>
https://github.com/prplfoundation/prplMesh/tree/dev/glinet-b1300-support/documentation/glinet_b1300 <br>
(Note that the code is still on a branch)

On the controller side, the only feature that works is client steering using 11k beacon requests. Currently this is still using vendor-specific messages to some extent, but they are being converted to EasyMesh messages.

On the agent side, the following features work:

- Controller discovery
- Client connect/disconnect notifications
- ACL-based steering
- 11v-based steering

Only wired backhaul is tested at the moment.


## prplWrt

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

### [Gl.Inet B1300](https://www.gl-inet.com/products/gl-b1300/)
AC Gigabit Router, 400Mbps(2.4G)+867Mbps(5G) High Speed, DDR3L 256MB RAM/32MB Flash ROM

Amazon: [US](https://www.amazon.com/dp/B079FJKZV8) [DE](https://www.amazon.de/gp/product/B079FJKZV8) [UK](https://www.amazon.co.uk/dp/B079FJKZV8) [ES](https://www.amazon.es/dp/B079FJKZV8) [FR](https://www.amazon.fr/dp/B079FJKZV8)

Direct E-Mail order from Gl.Inet, OpenWRT preinstalled (click "Buy Minim Kit"): https://www.gl-inet.com/solutions/minim/

## Planning

### Single Code Base
**Update by Vitaly**

### CI/CD
**Update by Arnout/Raphael**

### MSGLIB
Bring up nng (not a priority, can be done by the user of prplmesh)

### Nighthawk RAX40

- prplMesh @prplWrt deliver to mainline - prplWrt,iwlwav,intel_feed - **John/Tomer**
- upgrade prplWrt RAX40 to Intel WAVE R7 release - scheduled to end of the year - **John**

#### Nighthawk tasks for passing the first test (4.2.1) in certification

##### Dark path (POC)

- Using https://github.com/prplfoundation/prplMesh/pull/531 + the following hacks we get to pass all steps but the last one (discovery response)
  1. Preconfigure /etc/config/wireless with test's SSIDs (Multi-AP-24G-1, etc.)
  2. Bypass autoconfiguration failures by using Intel controller in parallel with the testbed's one
  3. Use RUID=Radio MAC to fix onboarding issue

- Implement dummy discovery response in the agent, as we do for discovery notification (absolute minimum in order to pass certification) - **Gal**

Once this passes - we can start using the force and doing things the right way.

##### Using the force

###### UCC agent listener tasks
- mrouter refactoring - https://github.com/prplfoundation/prplMesh/issues/435 - Moran
- agent ucc listener refactor - reference PR https://github.com/prplfoundation/prplMesh/pull/531 - Gal/Moran
- add vap list update for backhaul (cfr [commit 926c0d6808b3cb32362d11e48133cff6a125e2a8](https://github.com/prplfoundation/prplMesh/pull/531/commits/926c0d6808b3cb32362d11e48133cff6a125e2a8))
- add vaps configuration map (cfr [commit b3f93177677e42f3acd4aed9b4610e2aaa1ed96e](https://github.com/prplfoundation/prplMesh/pull/531/commits/b3f93177677e42f3acd4aed9b4610e2aaa1ed96e))
- Fix dev_reset_default for agent
- Fix dev_get_config for agent

###### certification mode tasks

- move stop_on_failure to UCI
- add certificaiton_mode to UCI
- remove certification mode from controller.conf and agent.conf if we have it there
- In certification mode - stop_on_failure=0 so that the FSM will not stop if it doesn't find a controller (like in release mode)
- Add /etc/init.d/prplmesh_cert.sh which will be similar to prplmesh.sh but also make sure that certification mode is OK
  - ip addr add for br-lan UCC control IP
  - set stop_on_failure=0
  - etc.

###### Autoconfig WSC

- Non-Intel controller support
- Fix Intel controller & agent autoconfig when using prplWrt agent on Nighthawk RAX40
- ConfigData --> ap manager --> BWL --> Add/Modify/Remove/Teardown VAP ([PR #533](https://github.com/prplfoundation/prplMesh/pull/533))

###### BWL DWPAL
- implement the stubs left in PR #533 to be able to 
  - Teardown
  - Add/Modify/Remove VAP

### Other topics

- Discovery agent full support - Issues [525](https://github.com/prplfoundation/prplMesh/issues/525) and [300](https://github.com/prplfoundation/prplMesh/issues/300)

- TLVF automatic parsing
  - tlvList refactoring - Coral
  - VS parser
    - Add VS parser test to btlvf
    - Add VS parser
  - WSC parser
    - Add WSC parser test to tlvf
    - Add WSC parser
  - Enable autoparsing by default by default

### Refactoring

- AP Manager as part of the son slave
  - reason for separate thread is FAPI and DWPAL are blocking (same issue for the monitor)
  - add async wrappers for BWL common to DWPAL
    - pros - codesize reduction
    - cons - too much effort
  - BWL nl80211 implementation MUST use async approach

- The Great code removal part2


### Security

- Assets mapping
  - UCI DB mapping
    map all UCI DB parameters.
    Each parameter should include its usage in the system.
    Create a task to remove all parameters which are not needed - in github issues.
    0.5 SPs
  - Controller runtime DB
    map all of the controller database parameters. Each parameter should include its usage in the system.
    Create a task to remove all parameters which are not needed - in github issues.
    3SPs
  - Monitor runtime DB
    map all of the monitor database parameters. Each parameter should include its usage in the system.
    Create a task to remove all parameters which are not needed - in github issues.
    1 SPs
  - Controller conf file mapping
    map all beerocks_controller.conf parameters. Each parameter should include its usage in the system.
    Create a task to remove all parameters which are not needed - in github issues.
    0.5 SPs
  - Agent conf file mapping
    map all beerocks_controller.conf parameters. Each parameter should include its usage in the system.
    Create a task to remove all parameters which are not needed - in github issues.
    0.5 SPs
  - Based on the assets mapping, work with SDL leader (Ilan Meltser) to define the list of assets of interest to SDL

- APIs and events mapping
  - Map all BML APIs
    Each API should include its usage in the system.
    Create a task to remove all APIs which are not needed - in github issues.
    2 SPs
  - Map all BWL events which trigger action by prplMesh
    Create a task to remove all events which are not needed - in github issues.
    For example, client connected event from hostapd
    2 SPs

- Interface mapping
  - Map all interfaces between prplMesh components (UDS mode GW only)
    For example, controller <--> agent communicate via UDS, main agent <--> platform manager - UDS, etc.

**Delivery for each task is a document (or adding to existing document)**
