# Class metadata from compiled class witnesses, twenty-first route (declarations only)

Versioned follow-up of [class-metadata-witness-20-20261204](../class-metadata-witness-20-20261204/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V4 gates, memberless type-stub rule,
detached-TypeInfo unit and field evidence (Q-META10-1, Q-META11-1), segment TypeInfo unit (Q-META12-1), fork rule of
every group (Q-META12-2), sibling-build unit (sixteenth route), PACKAGEINFO unit (Q-META14-1), bindings, emitter and
replay; chunk prefix `class_metadata_witness_31r/`, measurement variables `CW21_*`. Skeleton:
`.local/wave13/META15/tools/mkw21.py`; declarations: `mkdecl21a.py` .. `mkdecl21k.py` (same directory; `mk21.sh`
rebuilds the directory; shared helpers `m15lib.py` and `.local/wave13/META13/tools/m13lib.py`).

No rule, gate or test changes: every gate, rule and test of the twentieth route is kept; the twenty-first route adds
declarations only. Field names come from the installed code that gives each field its role (constructor, destructor,
loaders and their attribute literals, setters, find / add routines), from the published properties of the class's
detached TypeInfo record (field accessors; for classes whose unit evidence is the record they are the evidence, for
the others the name only), from a child class's published property (TOSWCustomCadencedComponent.FCadencer) or from the
GLScene source that accepted layers install for the same routines (TGLCustomCadencedComponent, TGLParticleList).
Undeclared class types take their nearest declarable ancestor (B2, the real class in the field comment and
declarations.json). Two classes have a natural $A8 alignment hole before an 8-byte field (TXDateTimeManager +$04,
TXDecalSetManager +$34; `align: 8`, as for method pointers).

## Declarations

| Unit | Classes |
| --- | --- |
| [XHash](declarations/XHash.pas) (PACKAGE_SEGMENT, segment `_Unit322`; adds `uses Classes`) | TXReadMemoryStream (a TCustomMemoryStream; no own fields) |
| [XQueryMachine](declarations/XQueryMachine.pas) (new; IDR method prefix) | TXQueries (FItems: TPersistentObjectList; FOwner: B2 of TXQueryMachine, whose constructor passes Self), TXResults (FItems; FOwner: B2 of TXQuery) |
| [XStateMachineLibrary](declarations/XStateMachineLibrary.pas) (new; detached TypeInfo unit) | TXStateMachineLibrary (FStateMachines, FStateMachineArgs: TPersistentObjectList, filled by its add routines). Amends XProperty.TXProperties.FStateMachineLibrary (twentieth route: B2 TObject) to TXStateMachineLibrary |
| [XWideTable](declarations/XWideTable.pas) (new; detached TypeInfo unit) | TXWideTableList (FItems, FFileName), TXWideTable (FWideStack: B2 of TXWideStack; FMinCharCode / FMaxCharCode: the character code range of its strings; FFileName / FID: the 'FileName' / 'ID' attributes of the list loader) |
| [XTileSeason](declarations/XTileSeason.pas) (new; detached / segment TypeInfo unit) | TXTileSeasonLibrary (FItems, FFileName), TXTileSeason (FTexName, FSummer, FAutumn, FWinter, FSpring: the loader's attributes) |
| [XCastleGenerator](declarations/XCastleGenerator.pas) (IDR method prefix) | TXDonjonColor (FName, FRed, FGreen, FBlue: the loader's attributes; FDonjonPatterns: TXPatternFreqs) |
| [XTrigger](declarations/XTrigger.pas), [XGroupDataViewer](declarations/XGroupDataViewer.pas) (new; RTTI unit name) | TXTriggerEvents, TXGroupDataViewerCollection (TCollection; FOwner: B2 of the creating TXTrigger / TXGroupDataViewer) |
| [XMMPrimitives](declarations/XMMPrimitives.pas) (new; RTTI unit name) | TXMMPrimitiveCollection (FMaterial: B2 of TOSWMaterial; FMaterialTextureImage: the 'Material.Texture.Image' attribute) |
| [OSWCadencer](declarations/OSWCadencer.pas) (new; RTTI unit name) | TOSWCustomCadencedComponent (FCadencer: B2 of TOSWCadencer; read by the published Cadencer of TOSWCadencedComponent) |
| [OSWParticleFX](declarations/OSWParticleFX.pas) (new; RTTI unit name) | TOSWParticleList (FOwner: TOSWCustomCadencedComponent, B2 of TOSWParticleFXManager; FItemList; FDirectList: Pointer) |
| [XMaterialLibraryContainer](declarations/XMaterialLibraryContainer.pas) (new; detached TypeInfo unit) | TXMaterialLibraryContainer (FMaterialLibrary: B2 of TOSWMaterialLibrary; FTextureFileNames: TStringList) |
| [XPicked](declarations/XPicked.pas) (new; detached TypeInfo unit) | TXPickedObjects (FProject: B2 of TXProject; six record field accessors), TXPickedGameObjects (no own fields) |
| [XPHDR](declarations/XPHDR.pas) (new; detached TypeInfo unit) | TXPHDRCollection (FItems; FCurrentHDRIndex: record field accessor; FHDR, FLightShader, FLightPatterns: B2, by the setters) |
| [OSWTexture](declarations/OSWTexture.pas) (IDR method prefix) | TOSWMipmapControl (FOwner: B2 of TOSWTexture; FBaseLevel, FMaxLevel, FMinLOD, FMaxLOD: by the installed setters) |
| [XLightSourceManager](declarations/XLightSourceManager.pas) (new; detached TypeInfo unit) | TXLightSourceManager (FScene: B2 of TOSWScene; six record field accessors) |
| [XDateTimeManager](declarations/XDateTimeManager.pas) (new; detached TypeInfo unit) | TXDateTimeManager (FCurrentDateTime: TDateTime; FDeltaTime; FSpeedFactor; FNormalSpeedFactor; FEnabled; FFileName) |
| [XDecalSet](declarations/XDecalSet.pas) (IDR method prefix; new type section after the unit's own types; adds `uses OSWVectorLists`) | TXDecalSetManager (13 fields named by the record's field accessors and evidenced by Create / SetProject / the random routine; FRandKey: Int64) |
| [XTerrainData](declarations/XTerrainData.pas) (new; IDR method prefix) | TXTerrainSet (FSetName, FDefaultIndex, FMaterialLibrary, FNULLTileBlock, FNULLCliffBlockSet named by the record; FTileBlocks / FCliffBlockSets by the getters) |
| [XLocaleTable](declarations/XLocaleTable.pas) (new; detached TypeInfo unit) | TXLocaleTable (FStateMachineStack: B2 of TXStateMachineStack; FFileName / FID: set by the list's add routine and compared by its find routines) |

## Selection

Measured selection (stacked on class-metadata-witness-17 .. -20): C:/Temp/w13-META15-inv/inv-m15a = INTEG11's guarded
inventory inv-pack-A with the recovery-targets ranges of class-metadata-witness-17 .. -20 marked owned (69 ranges,
544 B): **96 B** in 24 ranges: the InstanceSize cells of the 24 classes (TXReadMemoryStream, TXQueries, TXResults,
TXStateMachineLibrary, TXWideTableList, TXWideTable, TXTileSeasonLibrary, TXTileSeason, TXDonjonColor,
TXTriggerEvents, TXGroupDataViewerCollection, TXMMPrimitiveCollection, TOSWCustomCadencedComponent,
TOSWParticleList, TXMaterialLibraryContainer, TXPickedObjects, TXPickedGameObjects, TXPHDRCollection,
TOSWMipmapControl, TXLightSourceManager, TXDateTimeManager, TXDecalSetManager, TXTerrainSet, TXLocaleTable); their
class names and type data are already owned. Install after class-metadata-witness-20; the final selection is
re-measured on the integrator's inventory of that main revision.

## V2 / V4 / dead nil uses

B2 fields as listed above; V4 items (other class methods): TOSWCustomCadencedComponent.FCadencer (SetCadencer of
TOSWCadencedComponent), TOSWParticleList.FOwner (TOSWParticleFXManager.Create), TXPickedObjects.FProject
(TXPickedGameObjects.GetGuiBaseControl). No V2 items and no dead nil uses. Full EXE checkpoint, source-edit and
runtime stages are pending.
