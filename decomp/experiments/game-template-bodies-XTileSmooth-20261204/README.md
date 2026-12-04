# Source revision: TXTileSmooth.Create in its real unit XTileSmooth

No byte credit. The accepted row 0x72D808 (round 142, 77 B, `GB0072D808.TX.Create`) moves into one revision layer
whose unit is the real XTileSmooth with its tile map and the class TXTileSmooth (see
[the unit README](../../recovered/pascal-game-template-bodies-XTileSmooth-20261204/README.md)). The builder is round
315's (as in the XClouds revision) with the names changed; verify.py is the XClouds revision's verifier with
COUNT/BYTES 1/77.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.3` (0x72D67C, `array of
TXTileCover`, the class's cover list) with the native name and unit; the constructor's SetLength call references it.
A compiled-typeinfo-tails batch then owns it.

Bindings (targets.json): none; TObject.Create and the System helpers by name.

Owner decisions used: invented names of fields without RTTI; the companion XMapCover declares only the record the
class needs. Behavior and source-edit tests: pending.
