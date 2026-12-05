# Display adapter query 0x8D2FCC (source revision, no byte credit)

`GB008D2FCC.pas` is round 120's unit with the data stand-in replaced by a read of AdapterQueried, AdapterVendorKnown and KnownAdapterVendors, now declared (with its value)
in the companion unit `GC008D2FCC.pas` and read through its imported-data cell ({$G+}, round 30's companion-unit route);
the query flags and the PCI vendor table (identifier not evidenced in the game; value, type and placement proved by the compile, owner decision
Q-DATA9-1). Eliminated dependency: the cell stand-in. Behavior and source-edit tests: pending.
