# Source revision: TXWorld.sub_007D9A98 in its real unit XWorld

No byte credit. The accepted row 0x7D9A98 (round 133, 345 B, `GB007D9A98.TX.sub_007D9A98`) moves into one revision
layer whose unit is the real XWorld with TXCell, the grid types, TXQuadTree(s) and TXWorld (see
[the unit README](../../recovered/pascal-game-template-bodies-XWorld-20261202/README.md)). The builder is the
XTopology revision's (round 231's) with the names changed; verify.py is that revision's with COUNT/BYTES 1/345.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.3` and `.4` (0x7D700C, 0x7D702C:
TX3DArray's innermost and middle levels) with the native names and unit, which compiled-typeinfo-tails-14-20261202
then owns through the body's patches. Round 133 declares a view class with a gap array under the GB unit name.

Owner decisions used: V1 (the declared OSWPersistentClasses, META4's copy), B2 (objects of undeclared classes typed
as their nearest declarable ancestors), the invented names of records without TypeInfo (2026-12-01).
