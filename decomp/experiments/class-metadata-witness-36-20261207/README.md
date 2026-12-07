# Class metadata from compiled class witnesses, thirty-sixth route (FX renderers, material interface, filler kind)

Versioned follow-up of [class-metadata-witness-35-20261207](../class-metadata-witness-35-20261207/README.md): the same
witness compile, gates, rules (including Q-CORE14-1, the Q-CORE14-2 alternative and the route-35 parser fix),
bindings, emitter and replay; chunk prefix `class_metadata_witness_36a/`, measurement variables `CW36_*`. Skeleton:
`.local/wave13/CORE14/tools/mkw36.py`; declarations: `mkdecl36a.py` .. `mkdecl36c.py` (helpers `lib34.py`, `lib36.py`,
`.local/wave13/META19/tools/m19lib28.py`, `.local/wave13/META13/tools/m13lib.py`). The route adds declarations and one
field evidence kind, `filler` (below).

## Field evidence kind `filler` (OWNER DECISION 2026-12-07) - tooling version to share

**Tooling version: class-metadata-witness-36-20261207 (`evidence.filler_field`, `evidence.FILLER_TYPES`,
`evidence.FILLER_COMMENT`; generator `.local/wave13/CORE14/tools/mkw36.py` with `rule36_filler.py.txt`,
`rule36_filler_def.py.txt`, `tests36.py.txt`; declaration helper `lib36.fillers(start, end)`).** LIT15, ANON15 and
later routes: copy this route (or apply the three `.py.txt` inserts to their own versioned copy) to use the kind.

A never-accessed field span may be declared with the simplest unmanaged fields of its exact size. A field with
`evidence: "filler"` is accepted only if:

* its type is Integer, Word or Byte and its size is that type's size, on an offset aligned to it;
* it is the greedy simplest choice inside the span of consecutive filler fields that ends at the next declared field
  or at InstanceSize: an Integer per aligned dword, then Word / Byte for the remainders;
* its name is `FUnknown<OFFSET>` (hex offset) and its `comment` is exactly
  `no access in any build; type not evidenced; owner decision 2026-12-07` (the declaration unit repeats the comment on
  the field line);
* no InitTable field overlaps it (managed fields are always in the InitTable, so a managed span is never a filler);
* no instruction of the class's own methods, of the unit-level routines of its unit or of its property accessor bodies
  accesses any byte of it (`layout_accesses`: any base register but esp / ebp, any width, any displacement in
  [offset, offset + size)) - the same scan as the V5 layout-only kind.

Negative tests (tests.py, prefix `36:`), each refused by the filler rule itself: a filler over an accessed span (TOSWTexture.FTexWidth); a
filler of a managed type (String); a filler of an inconsistent size (Integer of 2 bytes at TOSWTexture +$60, a Word filler after it so that no hole hides the refusal); a Word on an aligned dword (same place)
(not the simplest field); another name; another comment. Scope limit: accesses from other classes' routines (V4) or
other units are not scanned by the gate; a declaration script must still type such fields from those accesses
(owner: "fields reached only by OSWScene render routines are accesses").

**Naturalness audit:** every filler use is listed here and in the `filler` entries of declarations.json. This batch
declares **no** filler: every class taken here is typed from accesses.

## Declarations

* **XTracerFX.TXTracerFXRenderer** ($C8): FManagerList (TPersistentObjectList: Create 0x883F47, Destroy 0x883F7E) and
  three TAffineVector camera axes FRightVector (+$A4), FUpVector (+$B0), FViewVector (+$BC) read by the effect draw
  method 0x8820E4 and BuildList (descriptive names).
* **OSWAnimatedSprite.TOSWAnimatedSpriteFXRenderer** ($A8): FManagerList; FLightShader (+$A4; B2 TOSWShader for the
  TXLightShader whose methods the manager's render routine 0x7F0244 calls; descriptive name).
* **OSWAnimatedSprite.TOSWAnimatedSpriteFXManager** ($74): FClients, FMaterialLists (+$44, descriptive), the published
  fields (four 8-aligned events); TAnimatedSpriteFXSorting from its native TypeInfo.
* **XMaterialLibraryInterface.TXMaterialLibraryInterface** ($48): FTextureNames (TStringList), FTextureFlags
  (TByteList), MaterialLibrary, FFileNameMaterialLibrary (InitTable), LinkToMaterialLibraryInterface,
  FLinkedInterfaces (descriptive names of the unpublished fields).
* **OSWVectorLists.TSingleList / TByteList**: FList (PSingleArrayList / PByteArray; Assign 0x4AA792 / 0x4AA86F and the
  buffer routines); TSingleArrayList / PSingleArrayList added to OSWVectorLists.
* **OSWFountainFX.TOSWFountainFXManager** ($54): FClients (TList), Cadencer, Renderer, ManagerName, FProgressTimes
  (+$40, TProgressTimes: the progress routine 0x879E5C takes its address and copies the 16-byte argument with four
  movsd, as TOSWFireFXManager; 8-aligned; descriptive name), MaterialLibrary.
* Amendments (B2 fields whose native class is now declared): TXResource.FBrushMaterialLibrary,
  TXResource.FPFXMaterialLibrary, TXCliffBlockSetLibrary.FMaterialLibraryInterface, TConnectivity.FFaceVisible,
  TXMaterialLibraryInterface.FTextureFlags.

## Naturalness-audit list (carried and new)

* TOSWMaterialLibrary +$4C FTag (route 35, layout-only V5 name; GLScene FLastAppliedMaterial likely).
* TOSWTexture's descriptive hook method types TOSWTextureTargetEvent / TOSWTextureHookEvent (route 35, no native
  TypeInfo; accepted by the coordinator 2026-12-07).
* Descriptive field names of this route: TXTracerFXRenderer FRightVector / FUpVector / FViewVector,
  TOSWAnimatedSpriteFXRenderer.FLightShader, TOSWAnimatedSpriteFXManager.FMaterialLists, TXMaterialLibraryInterface
  FTextureNames / FTextureFlags / FLinkedInterfaces, TOSWFountainFXManager.FProgressTimes.
* Filler uses: none in this route.

## Selection

20 bytes in 5 classes (5 InstanceSize cells), measured on the guarded inventory of main 962be831c
(compiled-typeinfo-tails-78, 5,617,794; ANON14 inv-main-ctt78), branch rebased on cf77eaeef:

| Class | Bytes | Rows |
| --- | --- | --- |
| OSWAnimatedSprite.TOSWAnimatedSpriteFXManager | 4 | InstanceSize 0x7EC8E8 |
| OSWAnimatedSprite.TOSWAnimatedSpriteFXRenderer | 4 | InstanceSize 0x7ECD00 |
| XMaterialLibraryInterface.TXMaterialLibraryInterface | 4 | InstanceSize 0x8702C8 |
| OSWFountainFX.TOSWFountainFXManager | 4 | InstanceSize 0x8794A4 |
| XTracerFX.TXTracerFXRenderer | 4 | InstanceSize 0x8817A8 |

TSingleList and TByteList compile to their native InstanceSize as well; their rows are already owned, so they add no
bytes (they are declared as the types of the other classes' fields). The new enumeration's TypeInfo record and the
classes' InitTables are already owned. Witness compile failures (pascal-game-template-bodies-81 / -89,
pascal-library-glscene-texture-matrix) are the same as in the thirty-fifth route.

## Not taken

* TOSWParticleFXRenderer ($8C0) and through it TXPFXItem / TXPFXCollection: its +$BD array of 128 packed 16-byte
  TPFXRegion records is reached only by indexed accesses (Destroy 0x88941C `[esi+edi*8+$C5/$C9]`, BuildList 0x8895B8
  `lea [edx+eax*8+$BD]`), which the code-item rule refuses (Q-CORE14-3).
* TOSWSceneBuffer ($1AC), TOSWNonVisualViewer, TXViewer: the buffer's layout is fully typed from its OSWScene routines
  (no filler needed), but its published InitiateRendering / WrapUpRendering have PropType TDirectRenderEvent, whose
  parameter TRenderContextInfo (record, no TypeInfo) is not declared in the witness group (Q-CORE14-4).
* TXDecal (needs TXHeightField, dynamic 2-D arrays) and TXCloudsBlock (indexed arrays, Q-CORE14-3).

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
