# Class metadata from compiled class witnesses, eightieth route (scene object, mesh; equal-size layer stubs)

Versioned follow-up of META19's [class-metadata-witness-70-20261208](../class-metadata-witness-70-20261208/README.md)
(installed in main): the same witness compile, gates, rules, bindings, emitter and replay; chunk prefix
`class_metadata_witness_80a/`, measurement variables `CW80_*`. Generators (`.local/wave13/FREE20/tools80/`): `mkw80.py`
(skeleton), `rule80.py` (the rule below and its tests), `lib80.py` (META19's lib70 helpers), `mkdecl80a.py`,
`mkdecl80b.py`, `pins80.py`; `runall80.sh` rebuilds the route from route 70. Class list: FREE20/scope.md (F1, the
CORE14-named classes without an active owner, coordinator 2026-12-08).

## Rule (COORDINATOR ruling 2026-12-08, extension of Q-META6-1 A)

Q-META6-1 A defines a memberless `class(TParent);` of an accepted code layer as a type stub; the tenth route skips such
a stub when the native class has own fields and keeps it as a witness when the native InstanceSize equals the parent's.
The eightieth route adds `evidence.equal_size_stub`: a memberless stub whose native InstanceSize equals its parent's is
no witness of the class (none of its rows is compared) when the class has a full declaration in this route's
declarations.json, which the declarations group compiles and compares on every witness row. Without a full
declaration nothing changes; a stub with any member is compared as before. The class verdict (a class is refused when
one of its unbound rows fails or differs from another observation) is factored out as `discover.bad_classes`, unchanged.
Tests (nine for this rule, `tests.py`, "80:"): stub beside a full declaration skipped (empty and blank body); a stub with one field,
a stub whose native class has own fields, a stub without a full declaration and an unknown body stay witnesses; a
skipped stub with a matching full declaration leaves the class good; a skipped stub with a MISMATCHING full
declaration and a compared mismatching stub both refuse the class.

Effect: TOSWImmaterialSceneObject and TOSWSceneObject, declared memberless by the accepted OSWScene layers
pascal-game-template-bodies-WideDelimiters-20261205, -OSWSceneRenderPoint-20261207, -OSWVFOBuildList-20261207 and
-OSWObjectsLines-20261207 (0 own published properties against 15 / 16 native), no longer veto the scene-object
subtree. TOSWCameraInvariantObject stays refused: OSWSceneRenderPoint declares it with a member (FCamInvarianceMode)
and no published properties (compared, mismatch).

## Extension (FREE20, logged): fully retired revision layers

Owner decision Q-ANONI3 lets a source revision v2 retire every row of its v1 layer; the retired layer stays in the
manifest without functions. `discover.retired_layer` skips such a layer as a witness group when a frozen revision's
selection.json names it (`revises`); a layer with functions, or one no revision names, is unchanged (four tests). The
camera revisions XCameraTrack2-20261209 and OSWSceneRenderPoint2-20261209 (FREE20) retire XCameraTrack-20261204 and
OSWSceneRenderPoint-20261207, whose v1 declarations lacked the published sections.

## Declarations

* **OSWScene.TOSWSceneObject** ($A8 = parent TOSWImmaterialSceneObject; GLScene TGLSceneObject): no own field. It
  introduces the published Material (field accessor $A0 = TOSWCustomSceneObject's FMaterial, setter 0x4CD0F4 = IDR
  OSWScene.TOSWSceneObject.SetMaterial, dep_004CD0F4 boundary) before the republished scene-object properties, in the
  native PropInfo order (Material NameIndex 17 first, as GLScene declares it). B2 refresh: TOSWBaseMeshConnectivity.
  FGLBaseMesh and TOSWBaseGuiTextControl.FSpaceText (TOSWImmaterialSceneObject -> TOSWSceneObject).
* **OSWMesh.TOSWMesh** ($C0, new declared unit; GLScene TGLMesh): FVertices (+$A8, B2 TOSWUpdateAbleObject for
  TVertexList: the constructor stores TVertexList.Create 0x4F2B70), published Mode (+$AC, TMeshMode) and VertexMode
  (+$AD, TVertexMode, default vmVNCT), FAxisAlignedDimensions (+$B0, TAffineVector: Single stores at +$B0/+$B4/+$B8 in
  the extents routine 0x4F3244, -1 into the first by the constructor and 0x4F32FC), FUnknownBC (+$BC, filler: no
  access in any build, owner decision 2026-12-07). B2 refresh: TOSWBTrailFX.FTrail (-> TOSWMesh, uses OSWMesh).
* **OSWMisc.TMeshMode / TVertexMode**: values and EnumUnitName OSWMisc from the native TypeInfo 0x88FE64 / 0x88FED0.

Non-published names are descriptive ("identifier not evidenced; role from code"), decision (A) of 2026-12-08.

## Audit items (after 100%)

* The memberless stubs TOSWImmaterialSceneObject / TOSWSceneObject of the four OSWScene layers above: unify with the
  full declarations of this route.
* FAxisAlignedDimensions as TAffineVector plus FUnknownBC (GLScene declares one TVector; its fourth element is never
  accessed) and the descriptive names FVertices / FAxisAlignedDimensions.

## Selection

Discovered on top of the two camera source revisions (FREE20, same branch, installed first): XCameraTrack2-20261209
(TXCameraTrackList's published section) and OSWSceneRenderPoint2-20261209 (TOSWImmaterialSceneObject's published
section). Discover on inv-pack-8: 52 B = the ten InstanceSize rows of route 70 (installed after that inventory; they
drop out on a newer base) + **12 B new**: InstanceSize of TOSWSceneObject (0x4C7514), TOSWMesh (0x4F2A24) and
TXCameraTrackList (0x5978B0; route 34's declaration, no longer contradicted by its layer), claim b890406e. With the
revisions TOSWCameraInvariantObject and TOSWRenderPoint are witnessed good as well (TOSWRenderPoint's rows: CLS20's
route, accepted-layer group).

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
