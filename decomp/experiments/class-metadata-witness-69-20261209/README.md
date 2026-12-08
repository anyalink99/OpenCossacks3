# Class metadata from compiled class witnesses, sixty-ninth route (render tree, terrain, dummy cube)

Versioned follow-up of ANON17's class-metadata-witness-68-20261208 (route 68: the declared-unit type stub rule
Q-ANON17-W67-2, route 60 merged, TXProject's property-type stubs): the same witness compile, gates, rules, bindings,
emitter and replay; chunk prefix `class_metadata_witness_69a/`, measurement variables `CW69_*`. The route contains the
declarations of routes 61-68 and must be installed after them and after FREE20's class-metadata-witness-80-20261208
(see below). Skeleton and declarations: ANON18 lab scripts (C:/Temp/w14-ANON17-lab) `w69/mkw69.py`, `w69/port80.py`,
`w69/port80t.py`, `w69/lib69.py`, `w69/mkdecl69a.py`, `w69/pins69.py`.

## Rule ported unchanged (COORDINATOR 2026-12-08, extension of Q-META6-1 A)

FREE20's route-80 equal-size stub rule, copied verbatim: a member-less class of an accepted code layer whose native
InstanceSize equals its parent's is a type reference of that layer, not a witness, when the class has a full
declaration in declarations.json (`evidence.equal_size_stub`, `discover.bad_classes`; the nine tests `80: ...`).
Without it the member-less TOSWImmaterialSceneObject of four accepted OSWScene layers marks the whole scene-object
subtree bad (FREE20's finding), and TOSWDummyCube / TXTerrain descend from it. No other gate changes.

## Declarations

* **OSWObjects.TOSWDummyCube** ($C8, parent TOSWCameraInvariantObject $AC; replaces route 68's stub): own block starts
  at $B0 (block alignment to 8, TOSWSphere precedent); published field accessors CubeSize, EdgeColor,
  VisibleAtRunTime, Amalgamate, OnVisibilityDetermination (new method type TOSWVisibilityDeterminationEvent, the
  signature of its tkMethod TypeInfo 0x8738F4); CamInvarianceMode promoted (`property CamInvarianceMode default
  cimNone;`), for which TOSWCameraInvariantObject now declares its public property (setter 0x4CED44; public, so no
  RTTI change of that class); FGroupList: TOSWListHandle (+$BC, created by the constructor 0x8753B8 from the
  TOSWListHandle class reference, freed by the destructor, used by SetAmalgamate; GLScene name of the same role).
* **OSWScene.TOSWSceneObject** ($A8): FREE20's route-80 declaration verbatim (parent of the TXTerrainBorders stub).
  Shared with route 80: install route 80 first; this route's claim does not cover its bytes.
* **XRenderer.TXRender** ($38, full from RTTI: Scene, RenderTree) and **XRenderer.TXRenderTree** ($164; 55 published
  properties, field accessors; static ShadowEnable / HDRType / FOWEnable accessors bound to installed bodies;
  FPHDRPrepared +$154 and FHDRSwitched +$155: Booleans from the render routine 0x5DB610, the constructor and the
  HDRType setter, descriptive names with the comment 'identifier not evidenced; role from code').
* **XTerrain.TXTerrain** ($F0, parent TOSWDummyCube): published field accessors; FShaderLODList +$E4 (B2 TObject,
  native TXShaderLODList created by the constructor, freed by the destructor), FTerrainBorders +$E8
  (TXTerrainBorders: the render tree routine 0x5DAB28 stores its published TerrainBorders into the terrain's +$E8).
* XTypes.TXHDRType = (htNone, htPseudoHDR) (EnumUnitName XTypes).
* Type stubs (Q-ANON17-W67-2) for the remaining property types: TOSWFOWRender, TXAIRegionViewer, TXArmiesViewer,
  TXArrowBrush, TXGroupDataViewer, TXHighlightRender (fully declared by META19's installed route 70 in XHighlight;
  not part of this lineage's group), TXHorizonRender, TXMiniMap, TXPHDR, TXPatternMask, TXPerfView, TXProgressBar,
  TXSelectionBrush, TXShadowMap, TXStretchBrush, TXTerrainBorders, TXViewFrustum, TXWorldViewer, TXHeightField
  (CORE17's class), TXWaterManager. Stubs are never compared and never credited.
* B2 nearest-ancestor fields of OSWTrail / OSWBaseMeshSilhouette / OSWGui whose native class descends from
  TOSWSceneObject now name TOSWSceneObject (layout unchanged).

TXProject stays deferred (COORDINATOR 2026-12-09, Q-ANON18-1): with META19's shared foreign filler module 22 of its 31
gap accesses are proved; 9 remain (constructor Self phi, sub_ routines without provable callers).

## Selection (discover on C:/Temp/integ15/inv-pack-8)

New in this route: **TXRender** and **TXRenderTree** (InstanceSize cells 0x5D9F48 / 0x5DA03C, 8 B). The cumulative
selection (80 B, 20 classes) also lists the InstanceSize rows of routes 63-67 (not yet in pack 8) and route 80's
TOSWSceneObject (0x4C7514; claimed by FREE20). TOSWDummyCube and TXTerrain are declared and pass every declaration
check but are not selected: their ancestor TOSWCameraInvariantObject is refused because the accepted layer
pascal-game-template-bodies-OSWSceneRenderPoint-20261207 declares TOSWImmaterialSceneObject as a member-less stub, so
that layer's TOSWCameraInvariantObject fails its ti.prop_count row. Skipping that row was refused as a prover
relaxation (COORDINATOR 2026-12-09, Q-ANON18-2); FREE20's OSWSceneRenderPoint revision (TOSWImmaterialSceneObject
with its published properties) fixes it naturally, after which a follow-up route reruns discover for TOSWDummyCube,
TXTerrain (and possibly TOSWCameraInvariantObject, coordinated with FREE20).

## Status

Byte-preserving class-metadata witnesses only; no runtime or source-edit stage is claimed. Results of the discover,
tests and `--check` runs are in proof/selection files of this directory and in ANON18/status.md.
