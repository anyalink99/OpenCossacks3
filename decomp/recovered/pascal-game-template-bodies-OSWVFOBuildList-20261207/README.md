# Real unit OSWVectorFileObjects: the mesh object renderer (source revision, no byte credit)

`OSWVectorFileObjects.pas` declares the native unit's 32 classes in their VMT order (24 linked by the game and the C3
editor, 8 more from the Real Warfare / XIII Century builds of the same unit, owner decisions Q-ANONE-1 / Q-ANONL-2)
and implements the accepted body of round 146 `GB004FA860.TMO.sub_004FA860` (0x4FA860, 1,079 B) as
`TMeshObject.BuildList`. Evidence for every declaration is in the unit header.

* TBaseMeshObject / TMeshObject: the accepted mesh-geometry layer's layout (decomp/recovered/pascal-mesh-geometry),
  GLScene 2004 names where GLScene has the field. TFaceGroup: the round-353 revision's fields and its virtual slots
  +40 (CreateOwned, a V2 placeholder) and +44 (BuildList), after TPersistentObject's slots of the OSWPersistentClasses
  revision. TFaceGroups: GetFaceGroup (dep_00509074) as the default Items property. All other classes are member-less
  type stubs with their native parents (Q-META6-1 A).
* Anonymous TypeInfo: classes `.1`-`.32`, implementation section `.33`, `Gap` `.34`, BuildList's `gotTexCoordsEx`
  `.35` (unit OSWVectorFileObjects, element size 1): the native record 0x4FA834.

Owner decision 2026-12-07 (post-100% naturalness audit list): `Gap: record end;` (unit-level variable in the
interface) fills the one anonymous ordinal that no build explains. GLScene 2004's unit numbers the same local `.34`
(32 classes + implementation section; lab oracle with DCC32 7.0), the fork `.35`; the DRM-free image, the C3 editor,
GOG 5965, the oldest Steam depot 333422 and the Real Warfare / XIII Century builds keep no trace of the extra entity.
Its position before BuildList's local is unknown; the declaration stands after the class declarations.

Companion units: GB004FA860 (round 146's borrowed views of the render context, the state cache and the library
material; the accepted render-context declarations name +48/+4C materialLibrary/lightmapLibrary, but the native
mesh renderer stores the material library at +4C and the light-map library at +50, so the view keeps round 146's
offsets), GC004FA860 (round 146's GL cells and the GL import thunks), OSWPersistentClasses (the THUNK15 revision's
unit plus GLScene's TPersistentObjectList.Count read side), OSWApplicationFileIO (TDataFile of
class-metadata-witness-6 and the THUNK15 companion's boundary), OSWVectorLists (the base list of
class-metadata-witness-8/-9 with TAffineVectorList/TVectorList/TTexPointList and the Count/List read sides), and
OSWScene/OSWCollection/OSWMisc/OSWVectorTypes copied unchanged from the WideDelimiters revision (TOSWSceneObject, the
parent of TOSWBaseMesh).

Eliminated dependency: round 146's views TMO, TVL, TCL, TFG, TFGs and TLst and its anonymous options set. Remaining:
the render context, state cache and library material views; the unit's other routines stay with their layers.
Behavior and source-edit tests: pending.
