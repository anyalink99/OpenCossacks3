# Class metadata from compiled class witnesses, thirty-third route (the scene, the camera, the terrain set library)

Versioned follow-up of [class-metadata-witness-32-20261206](../class-metadata-witness-32-20261206/README.md): the same
witness compile, gates, rules, bindings, emitter and replay; chunk prefix `class_metadata_witness_32d/`, measurement
variables `CW33_*`. Skeleton: `.local/wave13/CORE14/tools/mkw33.py`; declarations: `mkdecl33a.py`, `mkdecl33b.py`;
helpers `.local/wave13/META19/tools/m19lib28.py`, `.local/wave13/META13/tools/m13lib.py`. Every gate, rule and test of
the thirty-second route is kept unchanged; the route adds declarations only. Tests: the two B2 negative tests
that mutated TOSWBaseSceneObject.FScene (now typed with its real class TOSWScene, no B2 field) mutate the other B2
field of the unit, TOSWCustomSceneObject.FMaterial (TOSWMaterial -> TOSWUpdateAbleObject); expectations unchanged.

* **OSWScene.TOSWScene** (RTTI unit; InstanceSize $6C, parent TOSWUpdateAbleComponent), complete layout. Fields
  evidenced by its constructor 0x4CFB8C and destructor 0x4CFC8C, by the scene routines of the unit OSWScene that IDR
  leaves unnamed (BeginUpdate 0x4CFEF4, EndUpdate 0x4CFEF8, IsUpdating 0x4CFED4, the second counter 0x4CFEDC /
  0x4CFEE0 / 0x4CFEEC, AddLight 0x4CFCD4, AddBuffer 0x4CFDCC, RemoveBuffer 0x4CFE34, RenderScene 0x4D02B4, the scene
  object render routine 0x4CD11C), by other classes' methods (V4: TXSkyDome 0x58D10C reads the current camera,
  TOSWCadencer.SetScene 0x50AD04 stores the cadencer, TXGameObject 0x7C3DC0 reads it) and by the published field
  accessors ObjectsSorting / VisibilityCulling / OnProgress. Names of GLScene TGLScene; descriptive names (identifiers
  not evidenced): FNotifyLockCount (+$34), FCadencer (+$68, typed TComponent: OSWCadencer uses OSWScene, so OSWScene
  cannot name TOSWCadencer), FTag (+$64: only the constructor clears it; D-META19-1 naming). B2 fields: FBaseContext
  (TOSWContext -> TObject), FCurrentBuffer (TOSWSceneBuffer -> TOSWUpdateAbleObject).
* **OSWScene.TOSWCamera** (RTTI unit; InstanceSize $E8, parent TOSWBaseSceneObject), complete layout: published field
  accessors (FocalLength, DepthOfView, NearPlaneBias, TargetObject, CameraStyle, SceneScaleX / Y, OnCustomApply,
  OnCustomPerspective; the two method pointers 8-aligned) and the camera routines of the unit for FNearPlane,
  FViewPortRadius, FLastDirection (GLScene TGLCamera names). Static setters and IsStored functions bound; Position /
  Direction / Up / OnProgress republished. New types: TOSWCameraStyle (native TypeInfo 0x4C828C), TOnCustomPerspective
  (parameters of the native method TypeInfo 0x4C82FC) and OSWGeometry.TRectangle (record as declared by the accepted
  XCameraTrack revision). TOSWScene.FCurrentGLCamera is typed TOSWCamera.
* **XCliff.TXCliffBlockSetLibrary** (IDR method prefix; already owned through the accepted XCliff2 layer, L1): declared
  so that the group has the PropType of TXTerrainSetLibrary.CliffBlockSetLibrary; names of the accepted revision,
  fields evidenced by its constructor / destructor, Assign 0x85086C, CreateNULLCliffBlockSet 0x850984 and the
  InitTable (string at $14).
* **XTerrainData.TXTerrainSetLibrary** (RTTI unit; InstanceSize $2C): four fields named by their published field
  accessors; static setters and the DefaultSet getter 0x82E594 bound.
* Amendments (B2 fields whose native class the group now declares): TOSWBaseSceneObject.FScene and
  TXLightSourceManager.FScene (TOSWScene), TXResource.FCliffBlockSetLibrary (TXCliffBlockSetLibrary),
  TXResource.FTerrainSetlibrary and TXSeasonSetLibrary.FTerrainSetLibrary (TXTerrainSetLibrary).

## Selection

12 bytes in 3 classes (3 fields / 3 ranges), measured on the guarded inventory v7 of main 1bab66dae
(C:/Temp/w14-META14-inv/inv-w32, 5,616,901):

| Class | Bytes | Row |
| --- | --- | --- |
| OSWScene.TOSWCamera | 4 | InstanceSize 0x4C83A8 |
| OSWScene.TOSWScene | 4 | InstanceSize 0x4C871C |
| XTerrainData.TXTerrainSetLibrary | 4 | InstanceSize 0x82D65C |

## Not taken

* TOSWCadencer (and with it TOSWCadencedComponent and the cadencer-typed managers): FCurrentTime (+$50, Double) is
  only moved as two dwords, by a field-to-field copy inside Self (0x50AE97) - the strict dword-pair rule (Q-META13-4)
  requires different base registers; question Q-CORE14-1.
* TOSWContext / TOSWWin32Context: FOnDestroyContext (+$20, an 8-byte TNotifyEvent) is accessed by no installed
  routine; V5 admits ordinal layout-only fields only; question Q-CORE14-2.

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
