# prplMesh EasyMesh Architecture
[[images/prplMesh-arch.png]]

# Main reasons to use prplMesh EasyMesh Stack

## Fully featured Mesh solution (including Controller)
* Includes optimized and tested Controller decision-making algorithms
* Working and tested Mesh system 
  * mobility/steering, channel selection, statistics, network map, BH optimization, DFS

## Security - Intel requires very strict security standards
* Solution arch complies with Intel’s strict security requirements for product grade
  * Threat model approval, service and permission segregation (compartmentalization), security code reviews, malware scans, static code analysis and more…


## IEEE 1905.1 stack
* Tested Intel proprietary stack, built for 32bit systems with all EasyMesh features
  * fragmentation, MID tracking, cookie, multicast, etc..

## Scalable architecture
* Designed to be easily ported to multiple SDK’s / Wi-Fi vendors / HW platforms
  * Using Platform, Wi-Fi and Management Adaptation Libraries
  * Already quickly ported to RDK-B (running) from UGW (OpenWRT-based)
* Micro-Service approach
  * Best fit for open source with a dispersed community of multiple developers / geos

## TLV Factory Library
* Major infrastructure capability, enabling automatic creation of 1905 message TLV Classes
  * Replaces monolithic BBF 1905 with a bus-based service (also used for IPC)
* Designed to easily add / modify message structures
  * All R1 messages supported
  * R2 messages can be added trivially
  * YAML inputs converted into C++ Classes with APIs to form & parse 1905 messages & TLVs
  * Internal messaging reuses the TLV factory (via YAML)
  * Serializes into any specific structure (unlike Google ProtoBuf) such as 1905
  * Valuable as standalone open-source

## prplMesh Agent architecture
[[images/prplMesh-agent-arch.png]]

## prplMesh Controller architecture
[[images/prplMesh-controller-arch.png]]

