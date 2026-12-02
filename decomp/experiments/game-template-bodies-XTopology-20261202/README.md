# Source revision: TXTopology.Destroy in its real unit XTopology

No byte credit. The accepted row 0x7DAEF0 (round 231, 199 B) moves into one revision layer whose unit is the real
XTopology with the real classes TXTopZone and TXTopology (see [the unit README](../../recovered/pascal-game-template-bodies-XTopology-20261202/README.md)).
The builder is round 231's with the names changed; verify.py is the RealUnits revision's with COUNT/BYTES 1/199.

Purpose: the revision's compile emits the unit's anonymous TypeInfo `.5`..`.11` (0x7D9E44..0x7D9F1C: TXTopology's
zone map, path map, zone array and cell map) with the native names and unit, which compiled-typeinfo-tails-4-20261202
then owns through the body's patches and the element witness. Round 231's template compiles the right ordinals, but
under the unit `GB007DAEF0_Q2`, so DynUnitName differs and the whole-record rule refuses it.

Owner decision used: B2 of 2026-12-02 (fields typed as the nearest declarable ancestor) for the four object fields
whose classes no installed source declares.
