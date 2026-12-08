# Class metadata from compiled class witnesses, seventieth route (texture images, highlight renderer, script editor forms)

Versioned follow-up of CORE14's [class-metadata-witness-37-20261207](../class-metadata-witness-37-20261207/README.md)
(installed in main): the same witness compile, gates, rules (Q-CORE14-1, the Q-CORE14-2 alternative, the route-35 parser
fix, the route-36 filler kind, the route-37 indexed element form), bindings, emitter and replay; chunk prefix
`class_metadata_witness_70a/`, measurement variables `CW70_*`. The route adds declarations only (no new evidence form).
It is a sibling of ANON17's routes 61-63 (also copies of route 37 lineage) with disjoint classes. Generators
(`.local/wave13/META19/tools70/`): `mkw70.py` (skeleton), `lib70.py` (helpers on CORE14's lib34/lib36 and META19's
m19lib28), `mkdecl70a.py` .. `mkdecl70e.py`, `pins70.py`. Class list: META19/scope.md (META16/META18 scope released by
the coordinator, the OSWTexture image subclasses handed over by CORE14, 2026-12-08).

## Declarations

* **OSWTexture.TOSWRefTextureImage** ($2C): FTextureImage (+$28, TOSWTextureImage): the own virtual overrides forward to
  the same VMT slots of the referenced image.
* **OSWTexture.TOSWDDSImage** ($38): published DDSFileName (static setter dep_004EAF60) and IgnoreDDSDetailLevel;
  FBitmap (+$2C, TOSWBitmap32), FDDSImage (+$30, B2 TObject for TDDSImage32 of an unnamed unit),
  FImageLoaded (+$35, Boolean).
* **OSWGraphics.TOSWBitmap32** ($18, new declared unit): the fork of GLScene GLGraphics.TGLBitmap32 with its field
  names (FData, FWidth, FHeight, FDataSize, FVerticalReverseOnAssignFromBitmap), evidenced by Destroy / Assign and the
  unit routines 0x4C2458 / 0x4C2528.
* **XParticleFX.TXPFXSourceLibrary** ($1C): published PFXCollection. Amends XResource.TXResource.FPFXSourceLibrary (B2 ->
  TXPFXSourceLibrary).
* **XHighlight.TXHighlightRender** ($C4, new declared unit): published Size / Scaling / TexSize / RenderCount /
  MaterialLib (static setter dep_005D98CC); FDirection (+$A4, TAffineVector, three dword element copies in the
  constructor), FMaterialItems (+$C0, TPersistentObjectList). Amends XObjectEffect.TXHighlightEffect.FHighlightRender.
* **XMaterialLibraryInterface.TXMaterialLibraryInterfaceItem** ($1C): three published fields,
  FMaterialLibraryInterfaceLoaded (+$18, Boolean of the published property's static getter / setter), +$19..+$1B filler
  (owner decision 2026-12-07).
* **frmAIXArgsEditor.TAIXArgsEditor** ($30C) / **frmAIXVarsEditor.TAIXVarsEditor** ($318), new declared units: published
  components (FieldTable) and FEditedObject (+$308 / +$314, TObject: an object reference passed as Self to routines of
  the unnamed unit _Unit323; its class is not evidenced).
* **XDScriptEditor.TExecuteForm** ($30C, new declared unit): FNextTop (Integer), FOkButton / FCancelButton (TButton),
  FControls (TPersistentObjectList), FCurrentControl (TControl).
* **frmScriptFieldsList.TFrmScriptFields** ($310, new declared unit): published components, FFields
  (TDSBaseObjectList), FOnFieldSelect (+$308, 8-byte method pointer of the new method type TScriptFieldSelectEvent).

All non-published names except TOSWBitmap32's GLScene counterpart names are descriptive ("identifier not evidenced; role
from code"), as decided by the coordinator for all class witnesses (decision (A), 2026-12-08).

## Naturalness-audit list (new)

* Descriptive role names (listed above), each with the comment "identifier not evidenced; role from code".
* B2 type: TOSWDDSImage.FDDSImage.
* TObject for an object reference of no evidenced class (TAIXArgsEditor / TAIXVarsEditor.FEditedObject): META19
  extension of ANON17's TObject precedent (logged in META19/status.md).
* The method type TScriptFieldSelectEvent (type and parameter names descriptive).
* The filler TXMaterialLibraryInterfaceItem.FUnknown19 / FUnknown1A (owner decision 2026-12-07).

## Selection

40 B: the VMT InstanceSize rows of 10 declared classes (provenance declared; discover --check passed, tests 194/194
on inventory pack 7, 2026-12-08):

| Row (InstanceSize) | Class | Bytes |
|---|---|---|
| 0x4C1FD0 | OSWGraphics.TOSWBitmap32 | 4 |
| 0x4E7000 | OSWTexture.TOSWRefTextureImage | 4 |
| 0x4E7520 | OSWTexture.TOSWDDSImage | 4 |
| 0x5D9700 | XHighlight.TXHighlightRender | 4 |
| 0x5FA28C | XDScriptEditor.TExecuteForm | 4 |
| 0x75F304 | XParticleFX.TXPFXSourceLibrary | 4 |
| 0x87049C | XMaterialLibraryInterface.TXMaterialLibraryInterfaceItem | 4 |
| 0x89F068 | frmAIXVarsEditor.TAIXVarsEditor | 4 |
| 0x89F7EC | frmScriptFieldsList.TFrmScriptFields | 4 |
| 0x8C0B54 | frmAIXArgsEditor.TAIXArgsEditor | 4 |

Amended B2 fields: TXResource.FPFXSourceLibrary, TXHighlightEffect.FHighlightRender, TOSWDDSImage.FBitmap.
Deferred: TOSWDirectOpenGL (declarable; its ancestor TOSWImmaterialSceneObject is not witnessed while
pascal-game-template-bodies-WideDelimiters-20261205 mismatches its property list).

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
