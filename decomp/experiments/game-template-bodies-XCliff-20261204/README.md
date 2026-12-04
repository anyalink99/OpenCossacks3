# Source revision: TXCliffBlockSet.Init in its real unit XCliff

No byte credit. The accepted row 0x84FCE4 (round 239, 254 B, `GB0084FCE4_P12.TXCliffBlockSet.Init`) moves into one
revision layer whose unit is the real XCliff with TXCliffBlock and TXCliffBlockSet (see
[the unit README](../../recovered/pascal-game-template-bodies-XCliff-20261204/README.md)). The builder is round 315's
(as in the OSWLensFlare revision) with the names changed; verify.py is the OSWLensFlare revision's verifier with
COUNT/BYTES 1/254. Dry build (2026-12-04): 1 function, 254 B proved.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.3` (0x84E528, `array of
TXCliffBlock`) and `.5` (0x84E55C, `array of TList`) with the native names and unit; Init's SetLength calls reference
them (bound by d7-typeinfo-objects-v3 through the element class's parent chain and PropCount). A
compiled-typeinfo-tails batch then owns them.

Bindings: TXCliffBlock.Create 0x84F2C4 and the typed constant CliffBlockKinds 0x8FA8C4 by name (targets.json); the
class reference TXCliffBlock by its real name and shape (d7-data-refs-v1 class_ref); TList by the stock class; AddChild
through the VMT.

Owner decisions used: V1 (companion units of the OSWLensFlare revision), V2 (virtual and dynamic slot placeholders of
TOSWBaseSceneObject and the published accessors of TXCliffBlock bound to native bodies), B2 (classes of undeclared units
typed with their nearest declarable ancestor: TOSWBaseMesh, TOSWMaterialLibrary, TXCliffBlockSetLibrary), V5
(layout-only FFileName/FModified), invented names of fields without RTTI. Behavior and source-edit tests: pending.
