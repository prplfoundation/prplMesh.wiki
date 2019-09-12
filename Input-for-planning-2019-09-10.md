The work for the basic "Certifiable Controller on Ubuntu NUC" milestone is almost done. 
During the coming month there are a number of areas in which we can work.
These can be roughly split into three goals.

1. Better demo at the prpl summit.
2. Start work on Certifiable Agent on Turris Omnia with OpenWRT mileston.
3. Work towards an actual product (which goes beyond purely certifiable).

In addition, there is a meta-goal 0 of process improvements.

Here is a list of epics we could work on in the coming month, with an indication of which goal (0-3) they work towards.

- **topology discovery**: current implementation is good enough for certification, but not really a workable solution.
(**3**)
- **beerocks_analyzer**: this is a Python script that uses the BML interface to query the controller database and graphically shows the topology.
It needs to be updated to work with the containers, and it hasn't been used in a while so it may be broken.
With this, a nice demo can be made of the prplMesh controller with an off-the-shelf agent.
(**1**)
- **controller tasks**: integrate the algorithms that already exist in beerocks master with the EasyMesh messages.
This includes triggering the existing tasks and generating EasyMesh messages instead of vendor specific.
(**1, 3**)
- **handle EasyMesh messages in controller**: for certification, we only implemented the creation of messages.
To have a useful controller, the EasyMesh messages should be handled and result in updates of the master database.
This is a requirement for both of the above epics.
(**1, 3**)
- **implement agent certification flows**: similar to how we did it for the controller, implement the agent flows according to the test plan.
Use shortcuts or dummy implementation where this saves time.
(**2**)
- **wifi driver: the agent has to interact with an actual radio**.
This is done through the bwl abstraction layer.
However, there is currently no bwl implementation for upstream hostapd.
In addition, hostapd will need to be patched to provide additional funtionality required by EasyMesh.
This includes upstreaming the hostapd patches.
This work is required for agent certification, but can also be used for the demo to show a partially-implemented and not-yet-certifiable prplMesh agent.
(**1, 2, 3**)
- **OpenWRT platform integration:** this is done through the bpl abstraction layer.
(**2**)
- **Extend CI for agent testing**: agent tests require a radio.
CI is done on a server so it has no radio.
There are several ways that we can add radios to CI: extending the dummy bwl implementation with a socket interface that interacts with the test script; or run with the mac80211_hwsim module and emulate the entire certification setup, including hostapd in the agent; or deploy to a Turris omnia that is dedicated to CI.
This is required for certifiable agent because we always want to be able to test our work.
(**0, 2**)
- **TLVF improvements:** a number of improvements can still be made to TLVF to make it easier to use and less error-prone.
Some of these have been documented in issues, but some just exist in the heads of the developers.
Implementing such improvements can speed up the development of the other epics, so in that sense it's better not to wait too long with it.
On the other hand, it's all optional, implementing such improvements just saves on typing and reduces the risk of bugs.
(**0**)
- **Generic refactoring:** while developing, we found various ways in which the code can be improved.
Some of these have been documented in issues, but some just exist in the heads of the developers.
Implementing such improvements makes the code more future-safe and lowers the barrier of entrance for new developers.
Obviously, though, all of this is optional.
(**0**)