# Source revision: the AI region's two script notifications in their real unit XAIRegion

No byte credit. Two accepted rows of round 133 move into one revision layer whose unit is the real XAIRegion (see
[the unit README](../../recovered/pascal-game-template-bodies-XAIRegion-20261205/README.md)):
0x7682C4 (186 B, `GB007682C4.TX.sub_007682C4`, IDR `XAIRegion.sub_007682C4`) as `XAIRegion.TXAIRegion.sub_007682C4`
and 0x7683A4 (186 B, `GB007683A4.TX.sub_007683A4`, IDR `XAIRegion.sub_007683A4`) as
`XAIRegion.TXAIRegion.sub_007683A4`. Round 133 keeps its other rows (a partial revision). The builder is the
XTerrainData revision's (XCliff v2's, round 315's) with the names changed; verify.py is the same with COUNT/BYTES
2/372.

Purpose: the compile emits the unit's two anonymous dynamic arrays with the native names `.6` (0x7682A4) and `.7`
(0x768384), so a compiled-typeinfo-tails batch can own 0x76829D..0x7682C4 and 0x76837E..0x7683A4 (with their
alignment). The number missing so far (one short: the oracle gave `.5`/`.6` from the classes and the implementation)
is the typed constant `array[TXAIRegionScanMode] of string` of the scan mode names, declared after the classes,
evidenced by its literals, cells, readers and finalization in the native unit (DCC32 7.0/7.1 numbering and placement
oracle in the unit README).

Bindings (targets.json): round 133's boundaries (5 native targets); TypeInfo objects 2 (`.6`, `.7`).

Owner/coordinator decisions used: Q-DATA9-1 (descriptive identifier of the typed constant), Q-META6-1 A (type stubs
TXAIRegions, TXAIRegionManager), B2 (fields typed with the nearest declarable class), V1 (companion units and
boundaries), invented names of fields without RTTI (named by offset). Behavior and source-edit tests: pending.
