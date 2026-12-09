# Source revision XClouds5-20261209 of XClouds2-20261205 (CORE18, wave 14; no byte credit)

TXCloudsBlock publishes its native properties (Visible and twelve field properties); its object fields have their
real classes (type stubs in XMaterialLibraryInterface, XAir, XDateTimeManager, XColorTable); TOSWBaseSceneObject
declares GLScene's public Visible (default True). Everything else as the old layer:

# Real unit XClouds, revision v2: the clouds block's destructor (source revision, no byte credit)

`XClouds.pas` declares the unit's four classes in their native order as revision v1
([game-template-bodies-XClouds-20261204](../pascal-game-template-bodies-XClouds-20261204/README.md); its
UpdateCloudLists and the collection's item reader stay installed there and are not declared here): TXCloudItem (VMT
0x58F554, size 0x44), TXCloudsCollection (0x58F83C, 0x1C), TXCloud (0x58F928, a type stub) and TXCloudsBlock
(0x58FB68, 0x76C), the first, second and fourth with complete field layouts (evidence in the unit header). It
implements one accepted body of round 40: TXCloudsBlock.Destroy (0x590DC4), which frees the material library
interface (B4) and the cloud collection (B8) and calls the inherited destructor. Lab check (DCC32 7.0, layer flags):
20 instructions, 0 differences; InstanceSize 0x76C and InitTable distance 0xB0 (String C8, String E8, `.6` EC)
equal the native VMT.

Anonymous TypeInfo: TXCloudItem `.1`, TXCloudsCollection `.2`, TXCloud `.3`, TXCloudsBlock `.4`, the cloud lists'
dynamic level `.5` (0x58FAEC, already owned) and static level `.6` (0x58FB0C, tkArray 1600
B, 400 x `.5`), measured in the compiled image. The library body links the class, so the compile emits its VMT,
whose InitTable names `.6`; a compiled-typeinfo-tails batch with the InitTable witness (Q-ANONJ-2, COORDINATOR) then
owns the record.

Companion units: v1's (the XCliff revision's OSWCollection, OSWPersistentClasses, OSWVectorTypes, OSWMisc and
OSWScene) with TOSWBaseSceneObject's virtual slots 41..43 added as in the XPerformanceView revision (V2 placeholders
0x4CB948, 0x4CB8DC, 0x4CC514), so the block's InitTable follows its VMT at the native distance; v1's OSWGeometry is
not needed.

Boundary: TOSWBaseSceneObject.Destroy 0x4C980C (targets.json, as in the XHeightField revision). Eliminated
dependencies: round 40's view TV00590DC4 for this body. Remaining: the unit's other routines (their rounds), the
published interfaces of TXCloud and TXCloudsBlock. Behavior and source-edit tests: pending.
