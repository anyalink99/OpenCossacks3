# Terrain brush routine 0x59BAF8 (source revision, no byte credit)

`GB0059BAF8.pas` is round 78's unit with the data stand-in replaced by a read of TerrainSampleHeight, now declared (with its value)
in the companion unit `GC0059BAF8.pas` and read through its imported-data cell ({$G+}, round 30's companion-unit route);
the height sampled at the brush centre and applied to the selected vertices (identifier not evidenced in the game; value, type and placement proved by the compile, owner decision
Q-DATA9-1). Eliminated dependency: the cell stand-in. Behavior and source-edit tests: pending.
