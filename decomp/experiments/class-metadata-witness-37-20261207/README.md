# Class metadata from compiled class witnesses, thirty-seventh route (render context record, particle renderer, indexed element items)

Versioned follow-up of [class-metadata-witness-36-20261207](../class-metadata-witness-36-20261207/README.md): the same
witness compile, gates, rules (Q-CORE14-1, the Q-CORE14-2 alternative, the route-35 parser fix, the route-36 filler
kind), bindings, emitter and replay; chunk prefix `class_metadata_witness_37a/`, measurement variables `CW37_*`.
Skeleton: `.local/wave13/CORE14/tools/mkw37.py`; declarations: `mkdecl37a.py`, `mkdecl37b.py` (helpers `lib34.py`,
`.local/wave13/META19/tools/m19lib28.py`, `.local/wave13/META13/tools/m13lib.py`). Stacked on the route-36 READY line
(its five classes are re-declared here unchanged; their bytes are credited by route 36).

## Code item kind `indexed element` (COORDINATOR answer Q-CORE14-3, 2026-12-07)

An array field may cite accesses `[base + index * scale + disp]` (item `kind: "indexed element"`; the plain code item
rule still refuses any index register). `evidence.indexed_element` accepts the item only if:

* the field's type is `array[...] of T` with `element_type` T and `element_size` E, T is a record that the group's
  declaration units declare exactly once (`record_layout`: scalar members of SCALAR_SIZES or pointer types `P = ^X` of
  the same unit; no variant part, no nested record; unpacked members aligned to their size, packed members not), its
  SizeOf is E and E divides the field size;
* scale * 2^k = E for some k >= 0;
* disp - field offset lies inside the first element, on a declared member's offset, and the access width equals that
  member's size (a `lea` accesses nothing: the member boundary only);
* base and index differ and base holds Self by the self_base rule of Q-CORE14-1 (`self_base37`: a destructor's
  prologue may call System.@BeforeDestruction 0x404954, which returns the instance in eax, between its pushes and the
  load `mov reg, eax`; then the rule applies from the instruction after that call).

Tests (`37:`): the TOSWParticleFXRenderer FRegions items are accepted; refused: a displacement outside the field, a
displacement on no declared member boundary, a width that differs from the member (record text with a Word member), a
base register that is not Self (BuildList 0x889CBD, edx), an element type the group does not declare, a scale that does
not reach the element size (a 24-byte element with scale 8), and the indexed accesses cited as plain code items.

## Declarations

* **OSWTexture.TRenderContextInfo** (Q-CORE14-4 (A); record, no TypeInfo, adds no bytes) with TGLSize and TDrawState
  (native TypeInfo 0x4E6C54, four values with dsCustom); OSWGeometry PMatrix, THmgPlane, TFrustum,
  TRenderContextClippingInfo (as the accepted XDecal revision). SizeOf $108 from TOSWScene's render routine 0x4CE23C
  (FillChar(rci, $108, 0)); each member with its native access sites in the unit. Fork members: +$48
  currentLibMaterial (XGameObject 0x7C3DC0 stores the TOSWLibMaterial it applies), +$5C guiRenderIndex (OSWGui
  0x869330), +$105 partitionRendering (XSpacePartition 0x827814); materialLibrary +$4C / lightmapLibrary +$50 (ANON15's
  finding); drawState / objectsSorting / visibilityCulling at +$60..+$62. Shared with ANON15 for TOSWSceneBuffer.
* **OSWParticleFX.TOSWParticleFXRenderer** ($8C0): GLScene TGLParticleFXRenderer: FManagerList, FLastSortTime (+$A8),
  FLastParticleCount, the published Z* / BlendingMode fields, FRegions (+$BD, array[0..cPFXNbRegions - 1] of the
  packed TPFXRegion, by the indexed element items of Destroy 0x88941C); TPFXSortAccuracy.
* **XParticleFX.TXPFXItem** ($14) and **TXPFXCollection** ($50): published fields, FCadencer (getter / setter),
  TXRayCastFunction (native method TypeInfo 0x75E9A4), TXPFXType. Amendment: TXResource.FPFXCollection.

## Naturalness-audit list (new)

* TRenderContextInfo: descriptive currentLibMaterial (+$48) and partitionRendering (+$105); GLStates typed TObject
  (TOSWStateCache not declared, B2-style).
* TPFXRegion particleRef / particleOrder typed Pointer (GLScene's array pointer types not evidenced).
* OSWScene keeps its own `PMatrix = ^TMatrix` (sixth route) beside OSWGeometry's.
* Filler uses: none.

## Selection

32 bytes in 8 InstanceSize cells measured on the guarded inventory of main 962be831c (ANON14 inv-main-ctt78,
5,617,794), of which 20 B are route 36's five classes (credited by its READY line). New with this route: 12 B,
claimed separately:

| Class | Bytes | Rows |
| --- | --- | --- |
| XParticleFX.TXPFXItem | 4 | InstanceSize 0x75EA08 |
| XParticleFX.TXPFXCollection | 4 | InstanceSize 0x75ED20 |
| OSWParticleFX.TOSWParticleFXRenderer | 4 | InstanceSize 0x88799C |

Installed after route 36, discover --check on that inventory selects exactly the 12 B. TRenderContextInfo, TGLSize,
TFrustum, TRenderContextClippingInfo and TPFXRegion are records without TypeInfo; TDrawState's, TPFXSortAccuracy's
and TXPFXType's TypeInfo records are already owned.

## Not taken

* TOSWSceneBuffer (ANON15), TOSWNonVisualViewer and TXViewer (need the full buffer).
* TXDecal (needs TXHeightField) and TXCloudsBlock ($76C; TXAir, TXCloudsCollection, TXColorTableInterface).

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
