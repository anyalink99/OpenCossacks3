# Routine 0x55F5B0 (source revision, no byte credit)

`GB0055F5B0.pas` is round 110's unit with the data stand-in replaced by a read of ZAxisVector, now declared (with its value)
in the companion unit `GC0055F5B0.pas` and read through its imported-data cell ({$G+}, round 30's companion-unit route);
the unit Z axis (identifier not evidenced in the game; value, type and placement proved by the compile, owner decision
Q-DATA9-1). Eliminated dependency: the cell stand-in. Behavior and source-edit tests: pending.
