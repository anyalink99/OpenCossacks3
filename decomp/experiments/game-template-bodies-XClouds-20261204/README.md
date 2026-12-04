# Source revision: TXCloudsBlock.UpdateCloudLists in its real unit XClouds

No byte credit. The accepted row 0x591904 (round 120, 715 B, `GB00591904.TX.sub_00591904`) moves into one revision
layer whose unit is the real XClouds with TXCloudItem, TXCloudsCollection, TXCloud and TXCloudsBlock (see
[the unit README](../../recovered/pascal-game-template-bodies-XClouds-20261204/README.md)). The builder is round 315's
(as in the XCliff revision) with the names changed; verify.py is the XCliff revision's verifier with COUNT/BYTES
1/715.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.5` (0x58FAEC, `array of Word`,
the dynamic level of the block's cloud lists) with the native name and unit; the routine's `:= nil` (_DynArrayClear)
and SetLength calls reference it. A compiled-typeinfo-tails batch then owns it. The static level `.6` (0x58FB0C) is
referenced only by the class InitTable and stays with the InitTable route.

Bindings (targets.json): the collection's item reader 0x590364 (TXCloudsCollection), the integer clamp 0x4A6E54 and
the rounding 0x4A6A5C (OSWGeometry), as dep_<VA> placeholders; TCollection.GetCount and the System helpers by name.

Owner decisions used: V1 (companion units of the XCliff revision; dep_<VA> placeholders bound to native bodies), B2
(classes of undeclared units typed with their nearest declarable ancestor), V5 (the layout-only Integer at 768),
Q-META6-1 A (TXCloud as a type stub), invented names of fields without RTTI. Behavior and source-edit tests: pending.
