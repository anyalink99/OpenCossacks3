# Source revision: TXEditManager.Destroy in its real unit XManager

No byte credit. One accepted row moves into a revision layer whose unit is the real XManager (see
[the unit README](../../recovered/pascal-game-template-bodies-XManager-20261208/README.md)):

| VA | Bytes | Revised layer (rows kept) | Old symbol | New symbol |
| --- | ---: | --- | --- | --- |
| 0x73C2E8 | 61 | game-template-bodies-94-20261123 (its other rows kept) | GB0073C2E8.TX.Destroy | XManager.TXEditManager.Destroy |

IDR name `sub_0073C2E8`. The builder is the OSWObjects revision's (XFOWRender / frmDWSDebugger / OSWPersistentClasses
builder with the names changed); verify.py is that revision's with COUNT/BYTES 1/61. The DPR keeps the destructor and
the class reference (VMT, InitTable and the records' TypeInfo).

Purpose: the compile emits the tkRecord TypeInfo records of TXEventGameObject/TXEventDecalPaint/TXEventPatternPaint
(XManager, 0x73BB24/0x73BB4C/0x73BB74) and TXBrushGameObject/TXBrushDecalPaint/TXBrushPatternPaint (XBrush,
0x574270/0x5742A0/0x5742C8) with the native sizes and managed-field tables, so a compiled-typeinfo-tails batch owns
their tails (wave 14 ANON17, coordinator order 2026-12-08: taken over from META16).

Bindings (targets.json): round 94's boundary 0x89E1B4, now TPersistentObjectList.dep_0089E1B4 (OSWPersistentClasses).
Dry build: 1 fn / 61 B full_pascal_exact; compiled InstanceSize $2F0 and InitTable (five fields) equal the native
ones. Owner decisions used: 2026-12-07 (a) (+$D6 filler), 2026-12-08 (A) (width-typed members). Behavior and
source-edit tests: pending.
