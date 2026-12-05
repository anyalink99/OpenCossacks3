# Source revision: the progress section's script notification in its real unit XPlayer

No byte credit. One accepted row of round 136 moves into a revision layer whose unit is the real XPlayer (see
[the unit README](../../recovered/pascal-game-template-bodies-XPlayer-20261205/README.md)): 0x78D8D8 (142 B,
`GB0078D8D8.TX.sub_0078D8D8`, IDR `XPlayer.sub_0078D8D8`) as `XPlayer.TXProgressSection.sub_0078D8D8`. Round 136
keeps its other rows (a partial revision). The builder is the XTerrainData revision's (XCliff v2's, round 315's)
with the names changed; verify.py is the same with COUNT/BYTES 1/142.

Purpose: the compile emits the unit's anonymous dynamic array with the native name `.11` (0x78D8B8), so a
compiled-typeinfo-tails batch can own 0x78D8B4..0x78D8D8 (with its alignment). The number missing so far (one short:
the oracle gave `.10` from the eight classes and the implementation) is the typed constant `array[0..6] of string`
declared before the classes, evidenced by its literals, cells, imported-data reader and finalization in the native
unit (DCC32 7.0/7.1 numbering and placement oracle in the unit README).

Bindings (targets.json): round 136's boundary (1 native target); TypeInfo objects 1 (`.11`).

Owner/coordinator decisions used: Q-DATA9-1 (descriptive identifier of the typed constant), Q-META6-1 A (type stubs),
B2 (field typed with the nearest declarable class), V1 (companion unit and boundary), invented names of fields
without RTTI (those of the accepted views or the offset). Behavior and source-edit tests: pending.
