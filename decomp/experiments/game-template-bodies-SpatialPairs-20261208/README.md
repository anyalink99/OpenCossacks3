# Source revision: the collision pair predicates in their real unit SpatialPairs100

No byte credit (source revision v1). The dispatch table at 0x8FA6B4 (16 code pointers, 64 B, DATA14W's blocked cells,
COORDINATOR 2026-12-08) points at 16 pair predicates of one unit: 5 were accepted as SpatialPairs100 routines
(fast-engine-100), 11 as template bodies (`TX.sub_<VA>` methods of borrowed views with `dep_` stubs, rounds 94 and 82).
This revision writes all 16 as plain interface routines of SpatialPairs100 (see
[the unit README](../../recovered/pascal-game-template-bodies-SpatialPairs-20261208/README.md)), so that one unit file
names every table entry; a later initialized-globals batch can then declare the table from `code_entries`.

Table layout (index = 8 * margin + pair): the first 8 entries take `(A, B: TChild)`, the last 8 add the Single
`Margin` (on the stack, `ret 4`); pairs: rectangle/rectangle, rectangle/circle, circle/rectangle, circle/circle,
box/box, box/sphere, sphere/box, sphere/sphere.

| # | VA | Bytes | Routine | Revises |
| ---: | --- | ---: | --- | --- |
| 0 | 0x81EF34 | 46 | RectanglesOverlapNoMargin | game-template-bodies-94 GB0081EF34.sub_0081EF34 |
| 1 | 0x81EF64 | 77 | RectangleCircleOverlapNoMargin | game-template-bodies-94 GB0081EF64.TX.sub_0081EF64 |
| 2 | 0x81F038 | 77 | CircleRectangleOverlapNoMargin | game-template-bodies-94 GB0081F038.sub_0081F038 |
| 3 | 0x81EFB4 | 132 | CirclesOverlapNoMargin | game-template-bodies-94 GB0081EFB4.TX.sub_0081EFB4 |
| 4 | 0x81F088 | 46 | BoxesOverlapNoMargin | game-template-bodies-94 GB0081F088.TX.sub_0081F088 |
| 5 | 0x81F0B8 | 51 | BoxSphereOverlapNoMargin | game-template-bodies-94 GB0081F0B8.TX.sub_0081F0B8 |
| 6 | 0x81F138 | 51 | SphereBoxOverlap | fast-engine-100 |
| 7 | 0x81F0EC | 75 | SpheresOverlapNoMargin | game-template-bodies-82 GB0081F0EC.TX.sub_0081F0EC |
| 8 | 0x81F16C | 53 | RectanglesOverlap | fast-engine-100 |
| 9 | 0x81F1A4 | 83 | RectangleCircleOverlap | game-template-bodies-94 GB0081F1A4.TX.sub_0081F1A4 |
| 10 | 0x81F284 | 83 | CircleRectangleOverlap | fast-engine-100 |
| 11 | 0x81F1F8 | 140 | CirclesOverlap | fast-engine-100 |
| 12 | 0x81F2D8 | 53 | BoxesOverlap | fast-engine-100 |
| 13 | 0x81F310 | 58 | BoxSphereOverlap | game-template-bodies-94 GB0081F310.TX.sub_0081F310 |
| 14 | 0x81F3A0 | 58 | SphereBoxOverlapMargin | game-template-bodies-94 GB0081F3A0.TX.sub_0081F3A0 |
| 15 | 0x81F34C | 81 | SpheresOverlap | game-template-bodies-94 GB0081F34C.TX.sub_0081F34C |

fast-engine-100 keeps its other 3 rows (TChild.AxisPositionX/Y, TChild.SetBox; v1 requires a revised layer to keep
one). Native targets ([targets.json](targets.json)): fast-engine-100's bindings plus `NativeBoxSphere` 0x4C5608 (the
box/sphere intersection, called by entries 5 and 13) and TChild.AxisPositionX/Y 0x81FA30/0x81FA54 (installed
fast-engine-100 bodies, called here). The builder is the LiteralRevisions revision's, unchanged except for the names;
verify.py is that revision's with COUNT/BYTES 16/1164.

Dry build (worktree of main 4b5486b73): 16 fn / 1,164 B, every body full_pascal_exact on the first compile. The names of
the 11 new routines are descriptive (the original names are unknown); behaviour and source-edit tests are pending.
