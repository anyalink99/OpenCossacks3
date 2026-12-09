# OSWObjects: TOSWLines.BuildList in its real unit (source revision, no byte credit)

v2 (ANON20, wave 14): TOSWLineBase / TOSWNodedLines / TOSWLines publish their native properties (field readers,
dep_<VA> writers and stored functions of the installed bodies, native order, defaults and stored); the companion
OSWScene takes FREE20's OSWSceneRenderPoint2 sections (TOSWBaseSceneObject public properties, Hint,
TOSWImmaterialSceneObject's 15 published properties). Everything else as v1.

`OSWObjects.pas` declares the unit's 16 classes in native VMT order (11 linked by the game or the C3 editor, five more
from the Real Warfare / XIII Century builds of the same unit, owner decisions Q-ANONE-1 / Q-ANONL-2) and revises the
accepted body 0x877F38 (round 236, `GB00877F38_P11.TOSWLines.BuildList`, 1,752 B) as `TOSWLines.BuildList`. Evidence
for every declaration is in the unit header.

* TOSWLineBase / TOSWNodedLines / TOSWLines: complete field layouts ($DC / $100 / $114): the published properties'
  fields and the fields typed by the classes' own routines (SetupLineStyle/RestoreLineStyle's saved GL state, the
  old node colour, the NURBS order/tolerance/knots). TOSWLinesNode: FColor. TOSWPlane (C3 editor): its published
  fields and the mesh field whose two-level dynamic array consumes the anonymous ordinals `.3`/`.4`.
* All other classes are member-less type stubs with their native parents (Q-META6-1 A).
* Anonymous TypeInfo: TOSWDummyCube `.1`, TOSWPlane `.2`, the mesh `.3`/`.4`, the other classes `.5`-`.18`, the
  implementation section `.19`, `Gap` `.20`, BuildList's nodeBuffer `.21` and colorBuffer `.22` (unit OSWObjects,
  element sizes 12 and 16): the native records 0x877EF4/0x877F18.

Owner decisions 2026-12-07 (post-100% naturalness audit list):
* (b) `Gap: record end` (BuildList's first local) fills the one anonymous ordinal that no build explains: the C3
  editor numbers the same records, Real Warfare / XIII Century number their single local `.19` with the same
  shortfall of one; GOG 5965 and the oldest Steam depot 333422 have the same class lists and records.
* (a) TVertexRec (the plane's mesh element, 56 bytes): `FUnknown0C`..`FUnknown2C` (nine Integers, +0C..+2F) between
  the accessed Position (+00) and TexCoord (+30): no access in any build (the plane is linked only by the editors).
  The rule is applied to the element record of a class's field (extension of the class-field rule, logged).

Companion units: GB00877F38 (round 236's borrowed views of the render context and the state cache; the accepted
render-context declarations are shifted by one field at +48..+50, see the OSWVFOBuildList revision), GC00877F38
(round 236's GL/GLU and vector boundaries, VectorGeometry's TTexPoint), OSWTexture (TOSWColor of
class-metadata-witness-5 with GLScene's Color read side and the AsAddress boundary), OSWSpline (the XCameraTrack
revision's TCubicSpline plus the SplineXYZ boundary), OSWMisc (the OSWVFOBuildList revision's copy plus TOSWNodes'
GetItems/CreateNewCubicSpline and TOSWNode's AsAffineVector boundaries), OSWScene (plus the member-less
TOSWCameraInvariantObject), OSWVectorLists (plus TSingleList with FList/List), and OSWCollection,
OSWPersistentClasses, OSWApplicationFileIO, OSWVectorTypes copied unchanged from the OSWVFOBuildList revision.

Eliminated dependency: round 236's views TOSWLines, TOSWLinesNode, TOSWNode, TOSWNodes, TOSWColor, TOSWCubicSpline and
TOSWSingleList of this body. Remaining: the render context and state cache views; the unit's other routines stay
with their layers. Behavior and source-edit tests: pending.
