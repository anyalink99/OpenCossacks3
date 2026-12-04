# Source revision: TOSWWAVFile.CreateCopy in its real unit OSWSoundFileObjects

No byte credit. The accepted row 0x51323C (round 203, 59 B, `GB0051323C.TX.sub_0051323C`) moves into a second revision
layer of the real unit OSWSoundFileObjects (see [the unit README](../../recovered/pascal-game-template-bodies-OSWSoundFileObjects-20261204/README.md)).
The builder is round 315's (as in the XPatternMask revision) with the names changed; verify.py is the XPatternMask
revision's verifier with COUNT/BYTES 1/59. Dry build (2026-12-04): 1 function, 59 B proved.

Purpose: the compile emits the unit's anonymous dynamic-array TypeInfo `.4` (0x512BB4, the WAV data `array of Byte`)
with the native name and unit; the body's dynamic-array copy references it. The first OSWSoundFileObjects revision
(2026-12-02) left `.4` unowned because this body needed the fork's virtual TDataFile.CreateCopy, which owner decision
V2 (2026-12-03, virtual slot placeholders bound to the native bodies) now allows.

Bindings: TDataFile.CreateCopy 0x4C3DA0 by name (targets.json); the TypeInfo cell by d7-typeinfo-objects-v3.
Owner decisions used: V1, V2. Behavior and source-edit tests: pending.
