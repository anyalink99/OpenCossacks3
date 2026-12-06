# Real unit OSWFileOSS: the OSS skinned-mesh loader (source revision, no byte credit)

`OSWFileOSS.pas` declares the native unit's only class, TOSWOSSVectorFile (VMT 0x558090, TypeInfo 0x5580D8, parent
TVectorFile of OSWVectorFileObjects, size 0x14, no fields of its own), and implements the accepted body of round 236
`GB0055817C_P11.TOSWOSSVectorFile.LoadFromStream` (0x55817C, 1,624 B; IDR `OSWFileOSS.sub_0055817C`, VMT slot 8) as
the override `TOSWOSSVectorFile.LoadFromStream`. The body is round 236's text unchanged; its records TVertexBoneWeight
and TOSSFrame (names not evidenced, no TypeInfo) and the four VMT self-slot cells it reads (dep_004F6480,
dep_004F67CC, dep_004A8C8C, dep_004F5904: TSkinnedMeshObject, TFGVertexNormalTexIndexList, TTexPointList,
TSkeletonFrame) are declared in the implementation section; a cell of another unit would be read through an imported
data cell, which the native code does not do.

Anonymous TypeInfo (DCC32 numbering; lab oracle DCC32 7.0 and 7.1 identical): the class `.1`, the implementation
section `.2`, then the loader's local dynamic arrays `.3` (`array of TVertexBoneWeight`, element size 8), `.4`
(`array of .3`) and `.5` (`array of TOSSFrame`, element size 28) with unit name OSWFileOSS: the native records
0x558110..0x55817B. No other anonymous type is declared in the unit (each would take a number).

Companion unit GB0055817C_P11: round 236's borrowed views (TBaseList, the vector lists, TMeshObjectList, the skeleton
frames, the face group, TSkinnedMeshObject, the scene object chain and TOSWBaseMesh) unchanged, plus the loader's
native parents TDataFile (OSWApplicationFileIO, VMT 0x4C3060, size 0x0C: FOwner, FResourceName; virtual slots 3..8
as abstract declarations, LoadFromStream at slot 8) and TVectorFile (VMT 0x4F6B7C, size 0x14; FNormalsOrientation as
GLScene, the frame step at 0x10, name not evidenced) with TVectorFile.dep_005091FC (Owner). Boundaries: round 236's
dep_<VA> targets (targets.json). Eliminated dependency: round 236's view TOSWOSSVectorFile (now the real class).
Remaining: the unit's other routines (Capabilities 0x558104, initialization, finalization) stay with their layers.
Behavior and source-edit tests: pending.
