# Wi-Fi Alliance terminology

Certain domain-specific terminology is used in this project. 
In particular, this glossary is adapted from the Wi-Fi Easymesh certification test plan document:

<dl>
<dt>CAPI</dt><dd>Wi-Fi Test Suite Control API</dd>
<dt>UCC</dt><dd>Wi-Fi Test Suite Unified CAPI Console</dd>
<dt>DUT</dt><dd>device under test</dd>
<dt>MCUT</dt><dd>Multi-AP Controller Under Test (**Controller**)</dd>
<dt>MAUT</dt><dd>Multi-AP Agent Under Test (**Agent**)</dd>
<dt>CTT</dt><dd>Certification Test Tools?Test bed equipment. </dd>
<dt>ALID</dt><dd>Abstraction layer ID</dd>
<dt>BSN</dt><dd>Backhaul sniffer (BSNe: ethernet BSN, BSNw: wireless BSN)</dd>
<dt>FSN</dt><dd>Fronthaul sniffer</dd>
<dt>BSS</dt><dd>Basic Service Set (bBSS: backhaul BSS)</dd>
<dt>DFS</dt><dd>Dynamic frequency selection</dd>
<dt>HE</dt><dd>High Efficiency (802.11ax)</dd>
<dt>HT</dt><dd>High Throughput (802.11n) [WiFi 4]</dd>
<dt>VHT</dt><dd>Very High Throughput (802.11ac) [WiFi 5]</dd>
<dt>VS</dt><dd>Vendor Specific (CMDU or TLV)</dd>
<dt>PB</dt><dd>Push Button</dd>
<dt>RUID</dt><dd>Radio Unique ID</dd>
<dt>WTS</dt><dd>WiFi Test Suite</dd>
</dl>

<dl>
<dt>Device Info files</dt><dd>Certification system database input supplied by the DUT vendor</dd>
<dt>Downlink</dt><dd>WiFi traffic from the AP to the associated STA or bSTA</dd>
<dt>Uplink</dt><dd>WiFi traffic from the STA or bSTA to its associated AP</dd>
<dt>Onboarding</dt><dd>The process of connecting a new Multi-AP agent to the Multi-AP controller (sometimes also called "pairing" in analogy of WPS pairing, but this can cause confusion)</dd>
</dl>

<dl>
<dt>CMDU</dt><dd>Control Message Data Unit</dd>
<dt>Radio</dt><dd>Each supported radio is represented by one or more wireless interfaces (in case of VAPs - Virtual APs).</dd>
</dl>

# Project-specific terminology

<dl>
<dt>ACS</dt><dd>Automatic Channel Selection</dd>
<dt>Beerocks</dt><dd>Original name for the prplMesh project (from when it was an Intel internal project)</dd>
<dt>BCL</dt><dd>Beerocks Common Library: Project standard library covering logging, network/socket operations, threads, strings and some more os abstractions.</dd>
<dt>BTL</dt><dd>Beerocks Transport Library: Builds on top of BCL to provide easier threaded socket-based communication between processes and devices.</dd>
<dt>BWL</dt><dd>Beerocks Wireless Library: Abstracts 80211 internals and dealing with WiFi chipsets</dd>
<dt>DCS</dt><dd>Dynamic Channel Selection: do channel selection during operation, not just at startup</dd>
<dt>Klocwork (KW)</dt><dd>A static code analysis tool used for checking the source code</dd>
<dt>TLVF</dt><dd>TLV Factory: Common code for formatting messages as TLVs (Type-Length-Value tuples typically used with the IEEE1905 protocol)</dd>
<dt>ZMQ</dt><dd>a.k.a. ZeroMQ, a message queueing library</dd>
</dl>


