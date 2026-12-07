# Class metadata from compiled class witnesses, thirty-fourth route (the cadencer, the rendering context, FX managers)

Versioned follow-up of [class-metadata-witness-33-20261207](../class-metadata-witness-33-20261207/README.md): the same
witness compile, gates, rules, bindings, emitter and replay; chunk prefix `class_metadata_witness_34a/`, measurement
variables `CW34_*`. Skeleton: `.local/wave13/CORE14/tools/mkw34.py` (with `rule34_layer.py.txt`, `tests34.py.txt`);
declarations: `mkdecl34a.py` .. `mkdecl34d.py` (helpers `lib34.py`, `.local/wave13/META19/tools/m19lib28.py`,
`.local/wave13/META13/tools/m13lib.py`). Every gate, rule and test of the thirty-third route is kept; the route adds
declarations and two COORDINATOR decisions of 2026-12-07:

* **Q-CORE14-1** (extension of Q-META13-4, strict form): a dword pair copy through ONE base register (S = D) is
  accepted when that register holds Self (`evidence.self_base`: a callee-saved register loaded by `mov S, eax` in the
  routine prologue before any jump / call / return, eax not written before, S written nowhere else in the installed
  routine except by epilogue pops), both sides are fields of the same declared class and the two 8-byte ranges do
  not overlap. Everything else of the strict form is unchanged (four consecutive movs, the other side a declared
  8-byte field of the same type with a real 8-byte access). Tests: the cadencer copy is accepted; refused: overlapping
  ranges (synthetic routine), the other side in another declared class, the other side without a real 8-byte access,
  a base register loaded from memory, rewritten in the routine, or not callee-saved (synthetic routines), with a
  synthetic Self copy accepted as control.
* **Q-CORE14-2, alternative** (the V5 method-pointer extension was refused): field evidence kind `accepted layer`
  (`evidence.layer_field`, `layer_class`): a field of a declared class is named and typed by the declaration of the
  same class in a source unit of a selectable accepted layer (L1, `accepted_layers`; the unit pinned by the layer's
  manifest sources, SHA-256; the unit is the class's evidenced unit) that declares the class with the same parent and
  exactly the same field list (names and types in order). Used for one field, TOSWContext.FOnDestroyContext, whose
  offset the neighbouring code-evidenced fields fix. Tests: refused for another field name / type, an extra field,
  another parent, a layer outside `accepted_layers`, a unit outside the layer, another unit of the layer, a class the
  unit does not declare.

Declarations:

* **OSWCadencer.TOSWCadencer** (RTTI unit; InstanceSize $D4, parent TComponent), complete layout: fifteen fields by
  published field accessors; FSubscribedCadenceableComponents, FOriginTime, FProgressing, lastTime, downTime,
  lastMultiplier (GLScene TGLCadencer names) by Create 0x50AAE0, SetEnabled 0x50ACA8, SetTimeMultiplier 0x50AD44 and
  the unit routines Subscribe 0x50ABAC, Progress 0x50B090, the time step 0x50AE4C, GetCurrentTime 0x50B6A8;
  FCurrentTime (+$50, Double) by its dword pair copy inside Self 0x50AE97 (Q-CORE14-1). Descriptive names:
  FTooFastCounter (+$94; GLScene keeps this counter in its ASAP handler), FDeltaTime / FNewTime (+$C0 / +$C8; locals of
  GLScene's Progress). New enumerations TOSWCadencerMode, TOSWCadencerTimeReference.
* **OSWCadencer.TOSWCadencedComponent** (no own field): publishes the protected Cadencer of
  TOSWCustomCadencedComponent (setter 0x50B7A4 bound). Amendment: TOSWCustomCadencedComponent.FCadencer
  (TOSWCadencer); B2 refresh: TOSWParticleList.FOwner (TOSWParticleFXManager) now names TOSWCadencedComponent.
* **OSWContext.TOSWContext** (IDR segment TypeInfo unit; InstanceSize $44): the layout of the accepted
  OSWWin32Context revision (pascal-game-template-bodies-OSWWin32Context-20261202/OSWContext.pas), in the group's unit
  OSWContext: sixteen fields by installed code (Create 0x4BFA64, Destroy 0x4BFB00, the setters 0x4BFDDC / 0x4BFE48 /
  0x4C0070, CreateContext 0x4C0110, Deactivate 0x4C04C8), FOnDestroyContext by the accepted layer (Q-CORE14-2
  alternative); FManager B2 (TOSWContextManager -> TObject). Enumerations of the unit (TOSWRCOption with the set
  TOSWRCOptions, TOSWContextAcceleration, TOSWPBufferTextureFormat, TOSWPBufferTextureTarget).
* **OSWWin32Context.TOSWWin32Context** (IDR segment TypeInfo unit; InstanceSize $68): FRC, FDC, FShareContext,
  FHPBuffer, FiAttribs / FfAttribs / FPAttribs (names of the accepted revision) by installed code; FInDoCreateContext
  (+$64, descriptive: 0x578B58 sets it around its DoCreateContext call). The own field block starts at $48
  (block_align: TOSWContext.FOnDestroyContext is a method pointer, 8-aligned under $A8); +$44..+$47 is that alignment
  padding, not a field (the accepted revision, compiled with $A4, declared a layout-only F44 there).
* **XTrigger.TXTriggerManager** ($40): Cadencer, DateTimeManager, Enabled; FTriggers (+$30, descriptive) by Create,
  Destroy and the trigger getter 0x860FB4.
* **OSWAtmosphere.TOSWAtmosphereFXManager** ($40): Cadencer, Renderer, ManagerName; FClients (GLScene FX manager name)
  by Create, Destroy and RegisterClient 0x7FFCF0. Amendment: TOSWBAtmosphereFX.FManager.
* **XCameraTrack.TXCameraTrackList** ($48): names of the accepted XCameraTrack revision (L1); FTracks by Create, five
  published fields, CurrentTrackName by its getter / setter (bound).
* **OSWThorFX.TOSWThorFXManager** ($4C): FClients, FThorpoints (PThorpointArray), NP (GLScene TGLThorFXManager
  names) by Create, Destroy and the point routine 0x87E704; Cadencer, MaxPoints, Renderer, ManagerName. GLScene types
  TThorpoint / PThorpointArray (stride 20).
* **OSWFireFX.TOSWFireFXManager** ($98), complete layout: twenty published fields; FClients, FFireParticles, IntervalDelta,
  NP (GLScene TGLFireFXManager names) by Create, Destroy, SetMaxParticles; FProgressTimes (+$88, descriptive: DoProgress
  0x88592C copies its TProgressTimes parameter there; 8-aligned, +$84 is padding). GLScene types TFireParticle /
  PFireParticleArray (stride $2C) and OSWMisc.TProgressTimes.

## Selection

52 bytes in 7 classes (13 fields / 8 ranges), measured on the guarded inventory v7 of main 9c36a8fec
(C:/Temp/w14-CORE14-inv/inv-w33, 5,617,384):

| Class | Bytes | Rows |
| --- | --- | --- |
| OSWCadencer.TOSWCadencer | 4 | InstanceSize 0x50A228 |
| OSWCadencer.TOSWCadencedComponent | 4 | InstanceSize 0x50A5E0 |
| OSWWin32Context.TOSWWin32Context | 28 | InstanceSize 0x577AAC; InitTable field types / offsets 0x577B12..0x577B2A |
| OSWAtmosphere.TOSWAtmosphereFXManager | 4 | InstanceSize 0x7FEA70 |
| XTrigger.TXTriggerManager | 4 | InstanceSize 0x85FCC0 |
| OSWThorFX.TOSWThorFXManager | 4 | InstanceSize 0x87DDFC |
| OSWFireFX.TOSWFireFXManager | 4 | InstanceSize 0x884D70 |

TOSWContext and TXCameraTrackList compile to their native InstanceSize as well; their rows are already owned
(TOSWContext through the accepted OSWWin32Context layer group, L1), so they add no bytes. The new enumerations'
TypeInfo records are already owned.

## Not taken

* TOSWTrailFXManager, TOSWFountainFXManager, TOSWSpriteFXManager, TOSWAnimatedSpriteFXManager, TXPFXItem,
  TXPFXCollection: their MaterialLibrary property needs TOSWMaterialLibrary (the material chain, next route).
* TXAIRegionManager, TXProject: further undeclared property types (TXAIRegion(s), TXPlayers, TXSpacePartition, ...).

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
