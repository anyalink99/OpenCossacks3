# Terrain cell accessor 0x59B808 (source revision, no byte credit)

`GB0059B808.pas` is round 82's unit with the data stand-in replaced by a read of DefaultTerrainCell.V, now declared (with its value)
in the companion unit `GC0059B808.pas` and read through its imported-data cell ({$G+}, round 30's companion-unit route);
the default cell returned for out-of-range indices (identifier not evidenced in the game; value, type and placement proved by the compile, owner decision
Q-DATA9-1). Eliminated dependency: the cell stand-in. Behavior and source-edit tests: pending.
