# Controller refactoring meeting

## controller task mechanism refactoring

### Plugin architecture or HL API?

* Depends on amount and speed of decisions
* Locally we can create faster decisions
* Some code reuse is enabled by plugins
* Some internal information can be exposed only to plugins
* We anyway need to refactor it so that it's more flexible and developer friendly
* Can write tasks as processes that interact with controller over the HL API?
    Might let integrator better tailor prplmesh to their platform
* Plugin infrastructure can be built bit by bit
* Using HLAPI for tasks helps define the HL API (see what we need for the HL API)

### Action items

* Start the refactoring right away so we can make them into plugins
    * This can then be exposed on the HL API as well


## controller database refactoring

* Simplify database into key/value store (string->string or string->{string or map})
* Split database into different parts
* Can provide only part of the DB to a plugin
* Persistency, storage handled for the plugins
* Connection between tasks and DB made more explicit
* Why not use an existing database?
    * Overkill? Maybe not, transactions and atomicity are actually useful
    * Small databases like sqlite could be useful
        * Or noSQL databases
* Do we need persistency? We will ...
    * Steering task for instance will need persistency (per-station policies)
* No tables, schema, filters, views ...
* Just use mutexes to guarantee concurrency and atomicity
* Use types -- radio, interface, station, ... are different and should be treated differently
    * So untyped (or string typed) K/V map is maybe not the best model
* Need to be able to update dynamic data

