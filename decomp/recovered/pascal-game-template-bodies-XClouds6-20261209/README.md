# Source revision XClouds6-20261209 of XClouds3-20261207 (CORE18, wave 14; no byte credit)

TXCloudsBlock publishes its native properties (Visible and twelve field properties); its object fields have their
real classes (type stubs in XMaterialLibraryInterface, XAir, XDateTimeManager, XColorTable); TOSWBaseSceneObject
declares GLScene's public Visible (default True). TXCloud re-publishes Visible. Everything else as the old layer:

# XClouds revision v3: TXCloud.Reset (source revision, no byte credit)

The real unit XClouds (declarations of revision v2 without its destructor) with TXCloud's own fields (A8..C0) and its
reset 0x59094C (before: save-replay-06, pascal-environment-state `C3EnvironmentState.TCloudItem.Reset`): invisible,
inactive, dispersion 0, billboard factor 5, alpha lerp distance 100, speed factor 1, size 4 x 4, position NullHmgPoint
(through the imported-data cell 0x8FC308; companion unit GCVectorGeometry), the material without face culling and with
the options `[moNoLighting]`: that one-byte set is the routine's literal pool 0x5909D0 (before: the DefaultCloudBlend
variable). New unit OSWTexture: TOSWMaterial's FaceCulling/MaterialOptions setters 0x4EF2A0/0x4EF140 (boundaries) with
GLScene's enumerations. OSWScene: SetVisible (virtual slot 14) takes its Boolean, Position/Visible/Material
properties, FMaterial typed TOSWMaterial. OSWMisc: TOSWCoordinates.AsVector with the setter 0x890D00 (boundary).
Remaining: the unit's other routines; the setters 0x5909D4..0x590A0C stay boundaries. Behavior and source-edit tests:
pending.
