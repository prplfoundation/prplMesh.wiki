## Flow for AP Configuration

1. Platform sets up backhaul link
2. Platform starts prplMesh
3. prplMesh backhaul manager retrieves backhaul info through bpl
4. prplMesh radio agent reads previous EasyMesh AP config through bpl
5. prplMesh radio agent runs through autoconfig flow
   - In case controller is found, update EasyMesh AP config through bpl.
   - In case controller is found but config is invalid, use previous EasyMesh AP config.
   - In case controller is not found, use previous EasyMesh AP config.
   - In case no previous EasyMesh AP config exists, it is considered as teardown; if the integrator wants to have a default, it should initialize the bpl database with this default.
   - Ideally, messages to controller should only go to backhaul link.
6. prplMesh radio agent applies EasyMesh AP config through bwl
   - Single bwl command for all VAPs
7. prplMesh radio agent detects that new VAP config has been applied and updates vap_list
   - vap_list is sent to backhaul manager and topology discovery
   - vap_list includes both EasyMesh VAPs and locally configured VAPs
8. prplMesh topology discovery sends vap_list to controller as part of topology response
   - change in vap_list triggers a topology notification

For UGW and CougarRun RDK-B, the credentials have to be stored in a separate database, not UCI. So bpl needs a specific function for storing/reading credentials, and it needs to be different for UGW/CougarRun than for retail OpenWrt.


