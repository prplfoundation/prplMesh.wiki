This document is meant to share the configurations performed in order to test the optimal-path-task command in the beerocks_cli, as well as how to determine that the optimal path task completes successfully or fails.

**Introduction:**
The optimal-path-task collects measurements and selects the best “path” for a client – meaning the best AP it should be connected to.
As part of its operation, it checks if the current VAP the client is connected to is part of the group-of-vaps-to-steer-between. This group is a combination of all `hostap_iface_steer_vaps` param values available per radio in the UCI.

E.g.:
```
config wifi-device 'radio0'
    option hostap_iface 'wlan0'
    option hostap_iface_steer_vaps 'wlan0.1'
```

The `hostap_iface_steer_vaps` params are concatenated with `,` as a delimiter to form the mentioned-above group.
The optimal-path-task checks if the current VAP that the client is connected to is part of the group – otherwise it will stop its work for that client.
The optimal-path-task can decide that the current “path” is the best “path” for that client and hence no steering will be done.

**Common (to all platforms) required configurations and operations:**
1. Set same VAP SSID for the 2.4GHz and 5GHz VAPs listed in the group (see UCI configuration by ‘uci show prplmesh’)
2. Connect a client to the DUT (Device Under Test) using the configured SSID
3. Enable band_steering (needed on each prplmesh restart):

`/opt/prplmesh/bin/beerocks_cli -c “bml_enable_client_band_steering 1”`

4. Enable client roaming (needed on each prplmesh restart):

`/opt/prplmesh/bin/beerocks_cli -c “bml_enable_client_roaming 1”`

5. Retrieve the client mac using cml-conn-map:

`/opt/prplmesh/bin/beerocks_cli -c “bml_conn_map”`

6. Trigger the optimal_path_task to that client:

`/opt/prplmesh/bin/beerocks_cli -c “optimal_path_task <client-mac>”`

To monitor the  success/failure you can grep the beerocks_controller log file for “optimal_path_task”:
Example of a successful optimal path print:

`optimal_path_task: could not find a better path for sta`

**Platform Specific:**
In RAX40 the certification mode is enabled, thus the configuration of SSIDs is done using CAPI commands (this example is for GW-only, if you run the setup as agent and PC as Controller then adjustments are required (also to how you run prplmesh in the DUT) – but will not be covered in this description:

enter nc shell (`nc <bridge-mac> <port>`):

`>> nc 192.168.1.2 8002`

#configure ssid for agent (agent bridge mac is `<agent-bridge-mac>`, ssid=`nighthawk2`, pass=`enter-you-shall-not`) – this command sets both 2.4GHz radio (8x) and 5GHz radio (11x):

`dev_set_config,program,map,bss_info1,<agent-bridge-mac> 8x nighthawk2 0x0020 0x0008 enter-you-shall-not 0 1,bss_info2,<agent-bridge-mac> 11x nighthawk2 0x0020 0x0008 enter-you-shall-not 0 1`

#trigger an AP configuration renew (will  perform the configuration update for what was provided above – since we are in GW-Only mode – then both `<src-ALid>` of request and `<dst-ALid>` of request are the same (which is agent bridge mac)

`dev_send_1905,DestALid,<dst-ALid>,MessageTypeValue,0x000A,tlv_type1,0x01,tlv_length1,0x0006,tlv_value1,{<src-ALid>},tlv_type2,0x0F,tlv_length2,0x0001,tlv_value2,{0x00},tlv_type3,0x10,tlv_length3,0x0001,tlv_value3,{0x01}`

