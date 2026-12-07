# Class metadata from compiled class witnesses, thirty-fifth route (the material chain, FX managers)

Versioned follow-up of [class-metadata-witness-34-20261207](../class-metadata-witness-34-20261207/README.md): the same
witness compile, gates, rules (including Q-CORE14-1 and the Q-CORE14-2 alternative), bindings, emitter and replay;
chunk prefix `class_metadata_witness_35a/`, measurement variables `CW35_*`. Skeleton: `.local/wave13/CORE14/tools/mkw35.py`;
declarations: `mkdecl35a.py` .. `mkdecl35d.py` (helpers `lib34.py`, `.local/wave13/META19/tools/m19lib28.py`,
`.local/wave13/META13/tools/m13lib.py`). The route adds declarations and one parser fix (below); no new evidence rule or gate.

Declarations (unit OSWTexture unless named otherwise; all RTTI unit names):

* **TOSWShader** ($48): GLScene TGLShader's layout: Enabled (published), FLibMatUsers, FVirtualHandle, FShaderStyle
  (Create 0x4EB580, Destroy 0x4EB5E4), FUpdateCount, FShaderActive, FShaderInitialized (the shader routines of the
  unit). TOSWShaderStyle: the GLScene enumeration (no native TypeInfo of its own).
* **TOSWLibTexture** ($18): FTexture (TOSWTexture: Create 0x4F24F4 creates it), FName (InitTable string), FUserCount
  (the use / release routines 0x4F2570 / 0x4F2574); descriptive names.
* **TOSWTextureLibrary** ($20): FPath (InitTable string; the loader 0x4F26DC stores its path argument); descriptive.
* **TOSWMaterialLibrary** ($54): FDoNotClearMaterialsOnLoad (+$30), Materials, TexturePaths, OnTextureNeeded (+$40,
  8-aligned: +$3C is padding), FTexturePathList (+$48), FTag (+$4C, layout-only V5 field named by D-META19-1: GLScene
  declares FLastAppliedMaterial there; no installed routine accesses the dword), TextureLibrary (+$50).
  **Naturalness audit note (COORDINATOR 2026-12-07):** TOSWMaterialLibrary +$4C FTag is a neutral layout-only name;
  revisit it in the post-100% naturalness audit (GLScene's FLastAppliedMaterial: TGLLibMaterial is the likely
  original, but no access shows its type).
* **TOSWTextureImage** ($28): FOwnerTexture (Create 0x4EA078: `AOwner as TOSWTexture`), FOnTextureNeeded (+$20,
  TTextureNeededEvent; LoadFromFile 0x4EA144 tests and calls it; +$1C is padding). Names of the accepted OSWTexture
  revision (pascal-game-template-bodies-OSWTexture-20261205).
* **TOSWTexture** ($E0), complete layout: sixteen fields by published field accessors; FTextureHandle, FChanges,
  FMapS/T/R/QCoordinates, FOnTextureNeeded (+$48), FRequiredMemorySize, FTexWidth / FTexHeight,
  FTextureMatrixIsIdentity / FTextureMatrix (GLScene TGLTexture names) by Create 0x4EB9C0, Destroy 0x4EBAE8, the
  coordinate getters 0x4EC2A0.., the notification routines 0x4EBD54 / 0x4EBD60, DestroyHandles 0x4ED22C, PrepareImage
  0x4ED38C, Apply 0x4EC794 and the image event handler 0x4ED95C. The fork's additions, descriptive names:
  FClampToBorder (+$1E: PrepareParams 0x4ED658 takes the GL_CLAMP_TO_BORDER wrap table when it is set) and five
  method pointers +$68..+$8F (FOnPrepareImage, FOnPrepareParams, FOnApplyMappingMode, FOnUnApplyMappingMode,
  FOnApplyTextureMatrix), each tested and called by its routine instead of the routine's own work; their types come
  from the calls (TOSWTextureTargetEvent: Sender and the GL target in ecx; TOSWTextureHookEvent: no argument). +$64
  aligns the first of them. TOSWTextureChange(s): GLScene TGLTextureChange(s) with the fork's prefix (no native
  TypeInfo). The unit's texture enumerations and OSWMisc's TGLMinFilter / TGLMagFilter from their native TypeInfo.
  The unit's three type sections are merged so that TOSWMipmapControl and TOSWTexture refer to each other.
* **TOSWMaterial** ($4C): eleven fields by published field accessors; FBackProperties, FTexture, FTextureEx (lazily
  created by their getters), FTextureLibrary (+$24, descriptive: SetTextureLibrary / GetTextureLibrary).
  TBlendingMode, TFaceCulling, TMaterialOption from native TypeInfo; TMaterialOptions = set of TMaterialOption.
* **TOSWLibMaterial** ($84): GLScene TGLLibMaterial names userList, FNameHashKey, FTextureMatrixIsIdentity,
  FTextureMatrix, notifying, libMatTexture2 (Create 0x4EFDE0, Destroy 0x4EFF24, SetName 0x4F0798, Apply 0x4F00DC,
  NotifyUsers 0x4F054C, GetLibMaterial2 0x4F090C); the other nine by published field accessors.
* **TOSWTextureExItem** ($64): four published fields; FTextureMatrixIsIdentity, FTextureMatrix, FApplied (GLScene
  TGLTextureExItem) by Create 0x4EE328, Apply 0x4EE480, UnApply 0x4EE52C and the matrix routine 0x4EE638.
* **OSWTrail.TOSWTrailFXManager** ($48) and **OSWSpriteFX.TOSWSpriteFXManager** ($54): FClients (Create / Destroy)
  and the published fields (the sprite manager's OnEndTimeReached at +$48, +$44 padding; TSpriteFXSorting from its
  native TypeInfo).
* Amendments (B2 fields whose native class is now declared): TXResource.FGUITextureLibrary; FMaterialLibrary of
  TXCursorsCollection, TXMaterialLibraryContainer, TXTerrainSet, TXTileBlock; TOSWBTrailFX.FManager;
  TOSWMipmapControl.FOwner; TOSWLibTexture.FTexture; TOSWCustomSceneObject.FMaterial, TXSelectionProperty.FMaterial,
  TXMMPrimitiveCollection.FMaterial, TOSWImageGuiControl.FMaterial and the nine material fields of TXGuiBackground.
  B2 refresh: TXPHDRCollection.FLightShader (TOSWShader).

## Selection

36 bytes in 9 classes (9 InstanceSize cells), measured on a copy of the guarded inventory v7 of main 386f4bbc2
(META15W inv-w42, 5,617,556):

| Class | Bytes | Rows |
| --- | --- | --- |
| OSWTexture.TOSWShader | 4 | InstanceSize 0x4E7938 |
| OSWTexture.TOSWTextureExItem | 4 | InstanceSize 0x4E834C |
| OSWTexture.TOSWLibTexture | 4 | InstanceSize 0x4E8914 |
| OSWTexture.TOSWTextureLibrary | 4 | InstanceSize 0x4E89D0 |
| OSWTexture.TOSWMaterial | 4 | InstanceSize 0x4E8A9C |
| OSWTexture.TOSWLibMaterial | 4 | InstanceSize 0x4E8DA4 |
| OSWTexture.TOSWMaterialLibrary | 4 | InstanceSize 0x4E9088 |
| OSWSpriteFX.TOSWSpriteFXManager | 4 | InstanceSize 0x7F887C |
| OSWTrail.TOSWTrailFXManager | 4 | InstanceSize 0x801DE0 |

TOSWTexture and TOSWTextureImage compile to their native InstanceSize as well; their rows are already owned, so
they add no bytes (they are declared as the types of the other classes' fields). The new enumerations' TypeInfo
records and the classes' InitTables are already owned.

## Parser fix

`evidence.declared_methods` read the parameterless method pointer type `procedure of object`
(TOSWTextureHookEvent) as a method named `of` and refused the unit. The route's copy skips the reserved word `of`
after `procedure` / `function` (negative lookahead); nothing else changes. Tests (tests35.py.txt): such types
declare no method; a real non-dep_ method beside one and a method named `of_` are still refused. The three B2
tests of the sixth / seventh / thirty-third routes used TOSWCustomSceneObject.FMaterial, which this route amends
to TOSWMaterial; they now use TOSWBTrailFX.FTrail (TOSWTrail -> TOSWImmaterialSceneObject, three intermediates).

## Not taken

* TOSWFountainFXManager: its +$40 TProgressTimes (DoProgress 0x879E5C copies it with four movsd) has no qword access
  of its Double members anywhere in the unit, so the 8-byte members are not evidenced.
* TOSWAnimatedSpriteFXManager: its renderer TOSWAnimatedSpriteFXRenderer has a dword at +$A4 that only its
  constructor clears (no access shows its type).
* TXPFXItem, TXPFXCollection: published types TOSWParticleFXRenderer ($8C0), TXTracerFXRenderer,
  TOSWAnimatedSpriteFXRenderer and TXMaterialLibraryInterface are not declared yet.

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
