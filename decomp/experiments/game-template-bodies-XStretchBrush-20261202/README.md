# Source revision: TXStretchGroupInfo.Destroy in its real unit XStretchBrush

No byte credit. The accepted row 0x792260 (round 96, 51 B) moves into one revision layer whose unit is the real
XStretchBrush with the real class TXStretchGroupInfo (see [the unit README](../../recovered/pascal-game-template-bodies-XStretchBrush-20261202/README.md)).
The builder is round 96's with the names changed; verify.py is the RealUnits revision's with COUNT/BYTES 1/51.

Purpose: the revision's compile emits the unit's anonymous TypeInfo `.3` (0x7911AC, TXStretchGroupInfo's field at
0x6C) and its element `.2` (0x791184) with the native names and unit, which compiled-typeinfo-tails-5-20261202 then
owns through the body's patch and the element witness. The template readers compile the right ordinal (rounds 96 and
136) under `GB<VA>` units, so DynUnitName differs and the whole-record rule refuses them.
