# Source revision: TLOSData.GetRadius in its real unit XFOWRender

No byte credit. One accepted row moves into a revision layer whose unit is the real XFOWRender (see
[the unit README](../../recovered/pascal-game-template-bodies-XFOWRender-20261207/README.md)):

| VA | Bytes | Revised layer (rows kept) | Old symbol | New symbol |
| --- | ---: | --- | --- | --- |
| 0x762024 | 158 | game-template-bodies-100-20261123 (its other rows kept) | GB00762024.TX.sub_00762024 | XFOWRender.TLOSData.GetRadius |

IDR name `XFOWRender.sub_00762024`. The builder is the frmDWSDebugger revision's (THUNK15's OSWPersistentClasses
builder with the names changed); verify.py is that revision's with COUNT/BYTES 1/158.

Purpose: the compile numbers GetRadius's dynamic array local `.8` as natively, so compiled-typeinfo-tails-81 owns the
record 0x762004 and its self cell. Binding (targets.json): `XDMScript.dep_007059F0` 0x7059F0. Dry build: 1 fn / 158 B
full_pascal_exact. Owner decisions used: 2026-12-07 (a) unaccessed field fillers, (b) the gap local; Q-META6-1 A
(member-less type stubs). Behavior and source-edit tests: pending.
