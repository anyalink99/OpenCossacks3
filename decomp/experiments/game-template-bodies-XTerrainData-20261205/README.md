# Source revision: the terrain unit's material library compaction routine and TXTerrainData.Destroy in their real unit XTerrainData

No byte credit. Two accepted rows move into one revision layer whose unit is the real XTerrainData (see
[the unit README](../../recovered/pascal-game-template-bodies-XTerrainData-20261205/README.md)):
0x82DB18 (round 118, 1160 B, `GB0082DB18.TX.sub_0082DB18`, IDR `XTerrainData.sub_0082DB18`) as
`XTerrainData.sub_0082DB18` and 0x82EA30 (round 315, 208 B, `GB0082EA30_OUT2.TXTerrainData.Destroy`) as
`XTerrainData.TXTerrainData.Destroy`. Rounds 118 and 315 keep their other rows (a partial revision). The builder is
the XCliff v2 revision's (round 315's) with the names changed; verify.py is XCliff v2's with COUNT/BYTES 2/1368.

Purpose: the compile emits the unit's anonymous dynamic arrays with the native names `.5` .. `.16` (TXTerrainData's
six two-level grids; Destroy references the six outer records) and `.18` (the routine's local `array of Integer`),
so a compiled-typeinfo-tails batch can own 0x82D7EC..0x82D9CC and 0x82DA8C..0x82DAB4. The missing number `.1` (the
former "gap `.4`": the anonymous numbers were counted from the classes) is the typed constant
`TerrainSizeNames: array[0..12] of string` declared before the classes, evidenced by its literals, cells and
finalization in the native unit and in the Cossacks 3 editor (DCC32 7.0/7.1 numbering oracle in the unit README).

Bindings (targets.json): round 118's and round 315's boundaries (36 native boundaries); runtime 12; TypeInfo objects
7 (the six outer grid records and `.18`). Dry build: 0x82DB18 and 0x82EA30 `ordinary full_pascal_exact`.

Owner/coordinator decisions used: Q-DATA9-1 (descriptive identifier of the typed constant), Q-META6-1 A (type stub
TXTerrainSetLibrary), B2 (TXTerrainSet.FMaterialLibrary typed with the nearest declarable ancestor), V1 (companion
units and boundaries), invented names of fields without RTTI. Behavior and source-edit tests: pending.
