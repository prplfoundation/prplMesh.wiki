
# Design session: topology discovery

- What is it?
- What is needed?
- What is needed for certification?
- How to plan it?


## What is it?


Point is to discovery which agents ("management entities") exist in the IEEE1905.1 network
Also, controller and G.hn devices (all devices that implement 1905.1)

MultiAP doesn't say much about topology discovery
Just adds some stuff about ...


1905 devices, each has interfaces

devices interact, 1905.1 devices implement 1905.1 protocol

topology discovery protocol has to be implemented by 1905.1
Allows any entity to discover devices connected to any 1905.1 device and get notified when they get changed.

Uses LLDP messages

## How does it work?

Topology discovery message: Muticast message to all 1905 messages (local link multicast)
Neighbouring device receiving it now knows that its neighbour
Only part that is mandatory in 1905.1

Topology query message: Any device can send a query to any device it knows about
Replies with a list of neighbours + interface over which device it's connected.

Sender can then repeat the process for any new devices

MultiAP: different. Agent will do onboarding with controller, so will start out with autoconfiguration search message,
when controller receives this, controller can already do topology query directly.

Final part: topology notification when something changes (link goes up/down, ...)
Topology notification message (multicast) -> will be relayed from neighbour to neighbour (?)

Topology response also includes list of non-1905 devices behind each interface.
If access point with mutiple clients: each client is a non-1905 neighbour
Each time a new client connects: new topology notification
Topology notification doesn't say what changed: need to send a query

MultiAP extends topology notification with TLV to indicate which station connects/disconnects
Controller doesn't need to do topology query

"report the diect neighbor devices connected using a local underlying technology"

##  What is needed for certification?

- Devices in cert testbed expect you to comply with it
- Testplan itself doesn't say much about topology discovery

- Topology query and response are tested
- Topology notification with TLV is tested?

- Mainly just extensions for multiAP are tested


## Tasks

Moran is working on it

See https://github.com/prplfoundation/prplMesh/issues/925



