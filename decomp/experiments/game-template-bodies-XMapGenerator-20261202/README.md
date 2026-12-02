# Source revision: TXMapGenerator.Destroy in its real unit XMapGenerator

No byte credit. The accepted row 0x71D67C (round 315, 544 B) moves into one revision layer whose unit is the real
XMapGenerator with its first types in native order (see
[the unit README](../../recovered/pascal-game-template-bodies-XMapGenerator-20261202/README.md)). The builder is round
315's with the names changed; verify.py is round 290's revision verifier with round 315's Delphi 7.0 settings and
COUNT/BYTES 1/544.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo with the native names and unit:
`.1` (0x71C08C, TXHeightMap's inner level) and TXHeightMap's own element and unit fields (0x71C0B4), and
`.4`/`.5` (the local parameter map), `.8`..`.13` (the three masks), which the destructor's SetLength calls reference
or reach through the element witness; XTileSmooth `.1` (0x72D628) and TXTileMap's unit field come with the
declared XTileSmooth unit. compiled-typeinfo-tails-13-20261202 then owns them. `.6`/`.7` (the two curves) are not
referenced by the destructor. Round 315 compiled the records under the GB unit with other numbers.

Ordinals: TXHeightMap's inner level `.1`, the class TXGlobalParams `.2`, the class TXMapGenerator `.3`, its
dynamic-array fields `.4`..`.13` in field order (a forward class declaration takes no ordinal). This resolves the
"untraced" `.2`/`.3` of ANONU2's blocker list: they are the two classes.

Owner decisions used: B2 of 2026-12-02 for the objects of other units; V5 for TXMapGenerator's dword at 0x3C.

Full EXE checkpoint, source-edit and runtime stages are pending.
