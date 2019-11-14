# Analysis

With LTO (Link time optimization) + static linking, the libraries will take almost no extra space, so that leaves us with around 2MB controller, 2MB agent, and around 700KB for the rest. That’s 4.7MB.

We can cut off extra controller functionality if we want to compare it to the BBF code which doesn't have controller algorithms - so the controller can be brought down to ~500KB.

The CLI is not mandatory, so that's an additional 400KB - and if we don't need the CLI then we can cut off some BML features and save some more.

Finally, Intel VS messages can be removed for a non-Intel solution. This would save an additional ~500KB on the controller and agent (1MB total).

## Bottom line
 - GW running controller & agent (full solution) + controller algorithms - ~4MB or **3MB w/a Intel VS**
 - GW running controller & agent (full solution), no controller algorithms - ~2.5MB or **1.5MB w/a Intel VS**
 - Repeater / Extender - ~2MB or **1.5MB w/a Intel VS**

# Detailed code size analysis
Taken on master latest - [commit af1037](https://github.com/prplfoundation/prplMesh/commit/f9c09bfe674f2981135fac8c401027f370af1037)

## Binaries & Libraries sizes (Release build, no tests, stripped)

* 2.2 MiB [##########]  beerocks_controller
* 2.0 MiB [######### ]  beerocks_agent
* 392.0 KiB [#         ]  beerocks_cli
* 328.0 KiB [#         ]  beerocks_monitor
* 28.0 KiB [          ]  local_bus
* 28.0 KiB [          ]  ieee1905_transport
* 1.2 MiB [##########]  libbtlvf.so.1.4.0
* 576.0 KiB [####      ]  libtlvf.so.1.4.0
* 536.0 KiB [####      ]  libbml.so.1.4.0
* 476.0 KiB [###       ]  libbcl.so.1.4.0
* 268.0 KiB [##        ]  libelpp.so.1.4.0
* 184.0 KiB [#         ]  libieee1905_transport_lib.so.1.4.0
* 172.0 KiB [#         ]  mapfcommon.so.1.4.0
* 140.0 KiB [#         ]  libbwl.so.1.4.0
* 112.0 KiB [          ]  libbtl.so.1.4.0
* 64.0 KiB [          ]  libbpl.so.1.4.0
* 16.0 KiB [          ]  libieee1905_transport_messages.so.1.4.0

### Agent code size analysis
* 2.4 MiB [##########]  son_slave_thread.cpp.o
* 912.0 KiB [###       ] /platform_manager
* 676.0 KiB [##        ] /backhaul_manager
* 572.0 KiB [##        ]  ap_manager_thread.cpp.o
* 104.0 KiB [          ]  beerocks_slave_main.cpp.o
* 32.0 KiB [          ]  agent_ucc_listener.cpp.o
* 24.0 KiB [          ]  ap_wlan_hal_loader.cpp.o

### Controller code size analysis
* 1.9 MiB [##########] /tasks
* 1.2 MiB [######    ]  son_management.cpp.o
* 924.0 KiB [####      ]  son_master_thread.cpp.o
* 860.0 KiB [####      ] /db
* 184.0 KiB [          ]  son_actions.cpp.o
* 84.0 KiB [          ]  beerocks_master_main.cpp.o
* 52.0 KiB [          ]  controller_ucc_listener.cpp.o
* 48.0 KiB [          ]  beerocks_master_mrouter.cpp.o
