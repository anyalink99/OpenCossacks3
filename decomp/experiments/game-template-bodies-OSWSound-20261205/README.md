# Source revision: the sound manager's category record store in its real unit OSWSound

No byte credit. One accepted row of round 136 moves into a revision layer whose unit is the real OSWSound (see
[the unit README](../../recovered/pascal-game-template-bodies-OSWSound-20261205/README.md)): 0x515E40 (85 B,
`GB00515E40.TX.sub_00515E40`, IDR `OSWSound.sub_00515E40`) as `OSWSound.TOSWSoundManager.sub_00515E40`. Round 136
keeps its other rows (a partial revision). The builder is the XTerrainData revision's (XCliff v2's, round 315's)
with the names changed; verify.py is the same with COUNT/BYTES 1/85.

Purpose: the compile emits the unit's anonymous dynamic array with the native name `.9` (0x5145B0), so a
compiled-typeinfo-tails batch can own its record 0x5145AC..0x5145CD. The number missing so far (one short: the
oracle gave `.8` with a named per-category record) is the inline record of TOSWSoundManager's per-category data,
the form the native anonymous numbering requires (owner decision Q-ANONM-1; DCC32 numbering oracle in the unit
README).

Bindings (targets.json): none (the body calls only the runtime); TypeInfo objects 1 (`.9`).

Owner/coordinator decisions used: Q-ANONM-1 (inline per-category record), Q-DATA9-1 (descriptive identifier of the
typed constant), Q-META6-1 A (type stubs), B2 (field typed with the nearest declarable class), invented names of
fields without RTTI (those of the accepted views, GLScene's or the offset). Behavior and source-edit tests: pending.
