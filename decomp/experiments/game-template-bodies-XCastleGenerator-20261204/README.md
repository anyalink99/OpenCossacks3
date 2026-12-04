# Source revision: TXCastleGenerator's cell grid reset in its real unit XCastleGenerator

No byte credit. The accepted row 0x72D1A8 (round 136, 85 B, `GB0072D1A8.TX.sub_0072D1A8`) moves into one revision
layer whose unit is the real XCastleGenerator with its classes up to the generator (see
[the unit README](../../recovered/pascal-game-template-bodies-XCastleGenerator-20261204/README.md)). The builder is
round 315's (as in the XClouds revision) with the names changed; verify.py is the XClouds revision's verifier with
COUNT/BYTES 1/85.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.17` (0x72917C, `array of
Boolean`) and `.18` (0x7291A8, `array of .17`, the generator's cell grid) with the native names and unit; the
routine's SetLength call references `.18`, whose element type is `.17`. A compiled-typeinfo-tails batch then owns
both.

Bindings (targets.json): none; the System helpers by name.

Owner decisions used: Q-META6-1 A (the earlier classes as type stubs), B2 (fields of classes of undeclared units typed
with their nearest declarable ancestor), invented names of fields without RTTI. Behavior and source-edit tests:
pending.
