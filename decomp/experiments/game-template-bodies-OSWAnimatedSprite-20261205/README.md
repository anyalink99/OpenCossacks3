# Source revision: the animated sprite effect's frame list parser in its real unit OSWAnimatedSprite

No byte credit. One accepted row of round 120 moves into a revision layer whose unit is the real OSWAnimatedSprite
(see [the unit README](../../recovered/pascal-game-template-bodies-OSWAnimatedSprite-20261205/README.md)): 0x7F16C8
(736 B, `GB007F16C8.TX.sub_007F16C8`, IDR `OSWAnimatedSprite.sub_007F16C8`) as
`OSWAnimatedSprite.TOSWBAnimatedSpriteFX.sub_007F16C8`. Round 120 keeps its other rows (a partial revision). The
builder is the XTerrainData revision's (XCliff v2's, round 315's) with the names changed; verify.py is the same with
COUNT/BYTES 1/736.

Purpose: the compile emits the unit's anonymous dynamic array with the native name `.41` (= 14, 0x7F16A0), so a
compiled-typeinfo-tails batch can own 0x7F169A..0x7F16C8 (with its alignment). The three numbers missing so far (the
oracle gave `.11` from the nine classes and the implementation) are the three typed constants of the enumerations'
value names declared after the classes, evidenced by their literals, cells, readers and finalization in the native
unit (DCC32 7.0/7.1 numbering and placement oracle in the unit README).

Bindings (targets.json): round 120's boundaries (7 native targets); TypeInfo objects 1 (`.41`).

Owner/coordinator decisions used: Q-DATA9-1 (descriptive identifiers of the typed constants), Q-META6-1 A (type
stubs), B2 (field typed with the nearest declarable class), V1 (companion units and boundaries), invented names of
fields without RTTI (named by offset). Behavior and source-edit tests: pending.
