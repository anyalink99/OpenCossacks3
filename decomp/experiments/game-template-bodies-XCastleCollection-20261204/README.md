# Source revision: TXCastleWall.Destroy in its real unit XCastleCollection

No byte credit. The accepted row 0x74B6C0 (round 94, 138 B, `GB0074B6C0.TX.Destroy`) moves into one revision layer
whose unit is the real XCastleCollection with its classes up to the castle wall (see
[the unit README](../../recovered/pascal-game-template-bodies-XCastleCollection-20261204/README.md)). The builder is
round 315's (as in the XClouds revision) with the names changed; verify.py is the XClouds revision's verifier with
COUNT/BYTES 1/138.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.11` (0x749054, `array of
TXCastleWallCell`) and `.12` (0x749080, `array of .11`, the wall's cell grid) with the native names and unit; the
destructor's `:= nil` (_DynArrayClear) references `.12`, whose element type is `.11`. A compiled-typeinfo-tails batch
then owns both.

Bindings (targets.json): the wall's column count 0x74B05C and row count 0x74B068 as dep_<VA> placeholders;
TObject.Free, TObject.Destroy and the System helpers by name.

Owner decisions used: V1 (dep_<VA> placeholders bound to native bodies), Q-META6-1 A (the item classes and the wall
cell as type stubs), invented names of fields without RTTI. Behavior and source-edit tests: pending.
