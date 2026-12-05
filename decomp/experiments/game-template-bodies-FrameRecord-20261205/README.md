# Source revision: a view refresh with its 32-byte record as an initialized variable

No byte credit. The accepted row 0x8520A8 (round 188, 418 B, `GB008520A8.TX.sub_008520A8`) moves into the revision
layer [pascal-game-template-bodies-FrameRecord-20261205](../../recovered/pascal-game-template-bodies-FrameRecord-20261205/README.md).
The round declared `dep_008FAB90: TG32` (two Integers, a Double and a 16-byte pad); the revision declares the
initialized variable FrameRecord: TG32 = (0, 0, 0.0, 0.0, 1.0) with the pad spelled as the two Doubles it holds (owner
decision Q-DATA9-1: identifier not evidenced - value, type and placement proved by the compile; the unit name stays the
round's stand-in, the native unit `_Unit340` is not identified). The builder is round 315's with the names changed;
verify.py is the FastcodeVendor revision's verifier with COUNT/BYTES 1/418. Purpose: the record (32 B) through an
initialized-globals-13 copy. Behavior and source-edit tests: pending.
