# Real unit XHeightField for two template bodies (source revision, no byte credit)

`XHeightField.pas` declares the unit's named dynamic arrays and the first four classes of the unit in their native
order, each with its complete field layout: the build cache TXHeightFieldCacheInfo (VMT 0x81243C, parent TObject,
size 0x1CC), the face group TXHeightFieldFaceGroup (0x8124C4, TObject, 0x10), the sector TXHeightFieldSector
(0x812528, TObject, 0x30) and the height field scene object TXHeightField (0x8126AC, parent OSWScene's
TOSWBaseSceneObject, size 0x1A4). It implements two accepted bodies: TXHeightField.Destroy (0x812A54, 139 B, round
185) and TXHeightFieldCacheInfo.Destroy (0x81A978, 194 B, round 96).

The offsets and types follow routines of the unit itself (header comment of XHeightField.pas lists them) and the
accepted C3 views of the same objects (TBuildContext94/TSector94/TFaceGroup94 of sector-geometry-94,
TBuildPreparation96 and THeightFieldLinks96 of terrain-preparation-96, THeightFieldCache93, THeightCoordinates92).
The three events of TXHeightField at 0xB0/0xB8/0xC0 and the cache info's at 0x40/0x48 have the signatures their
call sites show (0x814692, 0x8185C0, 0x81AC54): the last two are GLScene's TGetHeightEvent/TGetHeight2Event of the
TGLHeightField the class forks; the colour mode and options take that class's types too. The three native
InitTables (0x81243C, 0x81275C) list exactly the managed fields declared here; TXHeightField has no published
properties and no field table, so its fields are private (it descends from a TComponent).

Field names are descriptive. Where a field's role is not evident from its accesses, the name states the offset
(FLinkA8, FFlag150, ...); fields of classes of other units are typed with their nearest declarable ancestor
(owner decision B2). The dword at CacheInfo+0x3C and the Boolean at TXHeightField+0x182 are layout-only (V5): no
instruction of the unit addresses them.

Other units:
* `OSWScene.pas`, `OSWMisc.pas`: the declarations of class-metadata-witness-8 (TOSWBaseSceneObject with its fields,
  size 0xA0), with one addition in OSWScene: `destructor Destroy; override;` of TOSWBaseSceneObject, an empty body
  bound to the installed destructor 0x4C980C (owner decision V2), which TXHeightField.Destroy calls as
  `inherited Destroy`.
* `OSWCollection.pas`, `OSWVectorTypes.pas`: `decomp/recovered/pascal/`, copied unchanged.
* `OSWPersistentClasses.pas`: the XPattern revision's copy of META4's declaration with one boundary method,
  TPersistentObjectList.dep_0089E1B4 (0x89E1B4), which TXHeightFieldCacheInfo.Destroy calls on its first list.

Anonymous TypeInfo: Delphi 7 numbers a unit's anonymous types in declaration order; every class declaration takes
one number before its fields, forward class declarations and named types none (measured: the dry build of this
layer emits exactly the native names). Hence TXHeightFieldCacheInfo `.1`, its FCells `array of TCacheCellsLine` `.2`
(0x8123CC), TXHeightFieldFaceGroup `.3`, TXHeightFieldSector `.4`, TXHeightField `.5` and its FSectors `.6`/`.7`,
FCornerHeights `.8`/`.9` and FCornerMarks `.10`/`.11` (native 0x812574..0x81263C; Delphi spells `.10` as `.01`).
The compiled records match the native kind, element size, element types, varType and unit, and the named dynamic
arrays come out in the native order (TMultMaterialVertexDataArray, TMultMaterialQuadDataArray,
TMultMaterialGroupDataArray, TCacheCellsLine).

Eliminated dependency: the borrowed views `GB00812A54.TX` (round 185) and `GB0081A978.TX` (round 96) for these
bodies. Remaining: the constructors, the cache, build and render routines and the other routines of the unit stay in
their template rounds with their views; the boundaries dep_008127D8 and dep_008185F0 (TXHeightField's own methods)
and the native parent destructor stay native. Behavior and source-edit tests: pending.
