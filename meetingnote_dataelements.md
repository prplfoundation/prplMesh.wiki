

# Data elements kick-off meeting

## Agenda

- Situation
- Requirements discussion
- Gap analysis
- Meeting scheduling for next meeting(s)

## Situation

### What do we need? (I.e. what are data elements)

Interface between data elements and TLVs
Controller <-> DE
Gateway, multiple extenders -> collecting all the information from all the radios from all devices
    Interface to TR-069

- Any entity in IEEE1905 can poll
- But in practice, it needs to be the controller
- Not sure: how often to poll, what to poll etc

Data Elements do not specify how recent the results should be
- Just "latest copy"
- Agent is configured with a polling interval
- Client will query the polling interval from agent

One agent per subscriber

USPA agent implementation: TR181 data model should be suported
- Same parameters as DE

What does the DE Agent do?
- Polling? -> Done by controller?
- DE Agent = Prplmesh controller

DE Collector = client, does the request

Move DE Agent to MultiAP Controller?
- Would simplify a lot
- Bad for modularity?
- Otherwise, what do we use for the interface?
- Callback interface in controller
- DE Agent polls controller regularly
- It then works independently
- Tomer: Using BML makes sense
- 

TR-369 USP (Remote mgmt protocol), get to interface of high-level interface

Assign to appropriate elements

Data Elements and USP are two different presentation layers for the same data?




### When do we need it? (I.e. major deadlines, project integration milestones etc)

Easymesh R2 requires some specific functionality to be implemented which is necessary for DE

Does not actually require DE

M5 implies DE

USP contribution schedule? Will proxy the request for DE vs going to the controller directly

DE Agent within prplmesh group


### Why do we need it? (Acertain motivation & priority of project, key actors pushing for DE work, etc)


## Requirements


## Gap analysis


## Meeting schedule

2020-03-16 10:30 UTC Follow-up meeting to define prplmesh interface
later: follow-up meeting to discuss this interface + other unresolved points

## Action points

Timeline for high-level API

Interface needs to be available

local bus (BWRT controller and agent)

Deep dive at parameters

microservice on external bus

Follup meetng?





