This page collects questions about the future of the prplMesh architecture that have to be discussed and decided on between the architects.

## Testing of agent

To test the agent, we have a few options:

- using dummy bwl (like we're doing now);
- using nl80211 bwl, with a fake hostapd that stubs the commands;
- using nl80211 bwl, with mac80211_hwsim kernel module to simulate the wifi.

