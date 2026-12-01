# Real units for three template bodies (source revision, no byte credit)

`XWideTable.pas`, `XCollisionMask.pas` and `OSWGui.pas` declare the real classes TXWideStack (VMT 0x5DE7BC, size 8),
TXCollisionMask (VMT 0x849970, size 0x20) and TOSWGuiHitMask (VMT 0x8670A4, size 0x14), each with parent TObject
and the complete field layout of the accepted views, and implement one accepted body each: TXWideStack.sub_005DEA50
(0x5DEA50), TXCollisionMask.Create (0x849FCC) and TOSWGuiHitMask.Create (0x86D4D4). The other methods they call stay
native and are declared as `dep_<VA>` boundaries, as in every template round. Field names are the template's
`F<offset>` names; neither they nor the method names reach the image (these classes have no class TypeInfo).

Each class's dynamic-array field is the source of its unit's anonymous TypeInfo records: XWideTable `.2`,
XCollisionMask `.2`/`.3`, OSWGui `.2`/`.3` (the native ordinals: the class is the first ordinal of its unit).

Eliminated dependency: the borrowed views `GB005DEA50.TX`, `GB00849FCC.TXCollisionMask` and
`GB0086D4D4.TOSWGuiHitMask` for these three bodies. Remaining: the other methods of these classes live in other
template layers with their own views (TXCollisionMask: rounds 94 and 175; TOSWGuiHitMask: rounds 87 and 131;
TXWideStack: round 162); the units' other declarations (for example TXCollisionTestUnitOption, TOSWVAlign) are not
declared here. Behavior and source-edit tests: pending.
