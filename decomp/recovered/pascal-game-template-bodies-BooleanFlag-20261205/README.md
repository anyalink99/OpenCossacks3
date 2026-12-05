# Boolean getter 0x611250 (source revision, no byte credit)

`GB00611250.pas` is round 9's unit with the data stand-in replaced by a read of BooleanFlag, now declared (with its value)
in the companion unit `GC00611250.pas` and read through its imported-data cell ({$G+}, round 30's companion-unit route);
the flag the getter returns (identifier not evidenced in the game; value, type and placement proved by the compile, owner decision
Q-DATA9-1). Eliminated dependency: the cell stand-in. Behavior and source-edit tests: pending.
