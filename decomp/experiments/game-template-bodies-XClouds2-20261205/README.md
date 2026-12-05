# Source revision: TXCloudsBlock.Destroy in its real unit XClouds (v2)

No byte credit. The accepted row 0x590DC4 (round 40, 59 B, `GB00590DC4.TV00590DC4.Destroy`) moves into one revision
layer whose unit is the real XClouds with TXCloudItem, TXCloudsCollection, TXCloud and TXCloudsBlock (see
[the unit README](../../recovered/pascal-game-template-bodies-XClouds2-20261205/README.md)). Revision v1
([game-template-bodies-XClouds-20261204](../game-template-bodies-XClouds-20261204/README.md), UpdateCloudLists) is
unchanged. The builder is v1's (round 315's) with the names changed; verify.py is v1's with COUNT/BYTES 1/59. Round
40's layer keeps its other rows (a partial revision).

Purpose: the static level `.6` (0x58FB0C, `array[0..3, 0..99]` of the `.5` dynamic arrays) is named only by the
block's InitTable (0x58FC18). The library body links the class (`Pointer(TXCloudsBlock)`, as in the XMapCover v1
revision; v1 does not link it), so the compile emits its VMT with the InitTable at the native distance 0xB0 (44
virtual slots), whose entry names `.6` with the native name. A compiled-typeinfo-tails batch with the InitTable
witness (Q-ANONJ-2, COORDINATOR) then owns the record.

Bindings (targets.json): `inherited` to the installed TOSWBaseSceneObject.Destroy 0x4C980C (as in the XHeightField
revision); TObject.Free and the System destructor helpers by name.

Owner/coordinator decisions used: V1 (companion units of the XCliff revision; the destructor boundary), V2 (slot
placeholders 41..43 of TOSWBaseSceneObject, as in the XPerformanceView revision), B2 (classes of undeclared units
typed with their nearest declarable ancestor), V5 (the layout-only Integer at 768), Q-META6-1 A (TXCloud as a type
stub), invented names of fields without RTTI. Behavior and source-edit tests: pending.
