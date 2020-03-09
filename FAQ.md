# prplMesh

## What value does prplMesh add? Why should I use it?

See [[prplMesh Architecture]]

## I want to port prplMesh to my own hardware. What should I take into account?

A porting guide is being developed, and should be available soon. Once it is, we will link to it here.

In the mean time, you can get support for your porting efforts on slack, on channel `#prplmesh-dev`.

## I want to get involved in your project! What should I do?

Great! We're constantly looking for new contributors.

Please send an e-mail to frederik.vanbogaert AT essensium dot com, and give me your name and github user id. I'll make sure you get access to slack (for project discussion, technical questions and support), and we may even give you repository write access if you prove yourself.

In the mean time though, all pull requests are welcome (if they provide a positive benefit to the project); don't hesitate to create them and share them with us.

Be sure to read [our contribution guidelines](https://github.com/prplfoundation/prplMesh/blob/master/CONTRIBUTING.md) thoroughly. It outlines the processes for creating a PR, what rules need to be followed, and what to expect.

## I keep seeing the name "beerocks" everywhere. What does it mean? (Also, what do "BPL", "BWL", "BML" ... stand for?)

"Beerocks" is the name of the project that eventually turned into the prplmesh project. 
It was originally an Intel internal project before being open sourced under the new name.

"BWL" and others stand for "Beerocks \<something\> Library", in this case "Beerocks Wireless Library".
See the [[Glossary]] for more info.

## I would like to have a high level understanding of the project components, what shall I do?

Take a look at [BeeRocks v1.4 Architecture](https://github.com/prplfoundation/prplMesh/blob/master/documentation/BeeRocks_v1_4_Architecture.pdf) and ask questions in the team chat.

# EasyMesh

## What version of the EasyMesh specification does prplMesh support/target?

At the time of writing (Feb 2020), we're aiming to complete support for the Wi-Fi EasyMesh R1 specification by June 2020.

After that, we'll focus our attention on making the project EasyMesh R2 compliant, which should be finished by the end of September 2020.

## What EasyMesh features does prplMesh support?


## What extra features do you (plan to) support?

## What are operating classes? I only know channels...

In WiFi, you typically work with channels (e.g. channels 1-14 in 2.4GHz, channels 36-64 in 5GHz). However, EasyMesh works with operating classes and a channel number within the operating class.

The operating classes are defined in an appendix of the 802.11 specification, and are used to cover different regulatory regions. Each operating class has specific constraints - on bandwidth, on tx power, regarding DFS, etc. Thus, an operating class + channel number summarizes the channel, the band, the bandwidth, the tx power constraint, the DFS limitation, etc.

The tables in the 802.11 specification are pretty hard to read, so [we summarized them](https://docs.google.com/spreadsheets/d/1J2IYuGjFX_OQQpgb4OgsyDx73klAUk6qSmeB4acJ5us). In practice, the only operating classes used are 81-84 and 115-130. This means there is a one-to-one mapping between the operating class + channel that we support and the channel + bandwidth.

# Technical

## Why are the auto-generated TLVs included in the git repository?

Since `tlvf.py` is not really readable (and not everyone is familiar with the .yaml file structure), it makes it easier to review the changes in the generated code.
It is particularly useful when the generator code itself is changed.

## Is it possible to add several TLVs of the same class into the same CMDU?
Yes. Just be sure to parse the correct insanse of TLV when parsing CMDU.

## Is there only one controller in the easymesh network?

Only one controller is allowed (MultiAP spec v1.0 section 4.1:
A Multi-AP network consists of two types of logical entities:
• One Multi-AP Controller and
• One or more Multi-AP Agents

## Is the controller always the gateway?

v2 specifies that if you have controller functionality, you should first search for a controller and disable your controller functionality if one is found.

Spec does not say that controller is always the gateway, but in practice (for a product) it makes the most sense.

There are cases where the controller should run in a repeater, for example when the gateway is used only for accessing the Internet. We call this 3rd party gateway and we actually support this mode today in prplmesh

The use case for this is for example, when you already have a gateway and you want EasyMesh in the home without purchasing a gateway device. It actually makes sense:)
What is not supported now and will probably remain like that is running controller only in any device - we currently can't do this since the controller always waits for the local radio agents (AKA beerocks son slaves) to get to operational state

## Do beerocks master and slave correspond respectively to controller and agent?

Yes, beerocks was there before EasyMesh, Actually the original beerocks architect helped define the standard.
So, we called it master and slave. The slave process includes son slave for each radio, backhaul manager and platform manager.
In the EasyMesh/MultiAP terminology, the master is the controller, the main slave including the backhaul manager and platform manager is the Agent, and the son slaves are the radio agents.

## Why do we have two implementations of the BPL subsystem (UCI and Linux)?

UCI exists only in openWRT and is not supported on Ubuntu.

## How is the agent divided into subfolders?

* monitor: there's a monitor for each Radio Agent, which is responsible for the wireless stations connected to this specific radio.
* slave/backhaul_manager: TODO
* slave/platform_manager: platform specific services (e.g. Reading platform DB [UCI or other], monitoring DHCP leases etc.)