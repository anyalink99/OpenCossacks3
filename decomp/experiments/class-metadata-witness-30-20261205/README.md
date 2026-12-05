# Class metadata from compiled class witnesses, thirtieth route (LAN records, water and mesh library classes)

Versioned follow-up of [class-metadata-witness-24-20261205](../class-metadata-witness-24-20261205/README.md) (the route
numbers 25 .. 29 are left to META17's line): the same witness compile, provenance kinds, natural() gate, ancestor rule,
property gate, V2/V4 gates, memberless type-stub rule, detached-TypeInfo unit and field evidence (Q-META10-1,
Q-META11-1), segment TypeInfo unit (Q-META12-1), fork rule of every group (Q-META12-2), sibling-build unit (sixteenth
route), PACKAGEINFO unit (Q-META14-1), V3b cells (Q-META17-1), selectable accepted layers (L1, Q-META17-2), GLScene
counterpart unit (Q-META14-2), dword pairs (Q-META13-4 strict), GLSCENE segment routines (Q-META17-3), bindings,
emitter and replay; chunk prefix `class_metadata_witness_32a/`, measurement variables `CW30_*`, physical module prefix
`class_witness32a_`. Skeleton: `.local/wave13/META18/tools/mkw30.py` (a copy of the twenty-fourth route with the new
names); declarations: `mkdecl30a.py`, `mkdecl30b.py`, `mkdecl30c.py`, `mkdecl30d.py` (same directory; `mk30.sh` rebuilds the
directory; shared helpers `m18lib30.py` and `.local/wave13/META13/tools/m13lib.py`).

No rule, gate or test changes: the route adds declarations only. Tests: the twenty-fourth route's 141.

## Declarations

| Unit | Classes |
| --- | --- |
| [XLan](declarations/XLan.pas) (new; Q-META12-1: TypeInfo records of the IDR segment _Unit208) | TSendData (TObject, $14): 04 FSenderID, 08 FReceiverID: Integer, 0C FSocket: TCustomWinSocket, 10 FPackage: TXPackageWriter - the queued network send of TSendDataThread (queue routine sub_005BB2C4, TSendDataThread.Execute -> sub_005B41B8); descriptive names |
| | TXLanClientInfoBase (TObject, $1C): 04 FPlayerName, 08 FHostName: String, 0C FSpectator: Boolean, 10 FID: Integer, 14 FTeam: Byte, 18 FScore: Integer - names after the installed script functions LanGetClientPlayerNameByIndex / LanSetClientPlayerNameByIndex, LanGetClientHostByIndex / LanGetClientNameByIndex, LanGetClientSpecByIndex, LanGetClientIDByIndex, LanClSetMyTeam, LanClSetMyScore / LanSrvSetClientScore |
| | TXLanServerInfoBase (TObject, $2C): 04 FName, 08 FMapFile: String, 0C FMaxPlayers: Integer, 10 FHost: String, 14 FSecured: Boolean, 18 FPassword: String, 1C FID, 20 FProtocolVer: Integer, 24 FBattleFieldMode: Byte, 25 FFogOfWarMode: Boolean, 28 FMoney: Integer - seven names after the parser attributes that its own method sub_005B4EF0 writes (LanGetServerInfoToParser), three after the script setters LanSrvSetBattleFieldMode / LanSrvSetFogOfWarMode / LanSrvSetMoney, FPassword descriptive (agamepsw of LanCreateGame / LanJoinGame) |
| [XLanManager](declarations/XLanManager.pas) (new; Q-META12-1: segment _Unit321) | TXLanClientInfo (TXLanClientInfoBase, $20): 1C FIsServer: Boolean (set in the own record in the server modes by sub_007370B0), 1D FStartStage: Byte (the game-start handshake stage 0 / 1 / 2 of the package handler sub_00736BEC); descriptive |
| [XWater](declarations/XWater.pas) (new; Q-META12-1: segment _Unit340) | TXWaterCollection (TObject, $28): 04 FItems: TPersistentObjectList, 08 FMaterialLibrary (TOSWMaterialLibrary as TOSWCadenceAbleComponent, B2, type_code 0x8533B5), 0C FMaterialLibraryFileName: String, 10 FDefaultWaterIndex, 14 FTag: Integer, 18 FVertexProgramFileName, 1C FFragmentProgramFileName, 20 FVertexProgramLODFileName, 24 FFragmentProgramLODFileName: String - names after the XML attributes of the load routine sub_00853150 |
| | TXWaterItem (TObject, $FC): all 49 fields named after the XML attributes that the load routine sub_00852298 reads (04 FName, 08 .. 14 FMax/MinDepth, FMax/MinAlpha, 18 FDeepColor / 28 FShallowColor: TVector, 38 .. 60 eleven Single factors, 64 / 6C FWaveDir0/1: TVector2f, 74 FSpeed, 78 / 7C material names, 80 .. 88 FWidth, FHeight, FOffset, 8C FLayerCount, 90 .. C0 the Custom*, HeightMap* and ShadowMapEnable settings, 98 FCustomUniforms (TXDynamicUniforms as TObject, B2), C4 FShaderUniforms (TXWaterUniforms as TObject, B2), C8 .. D0 texture units, D4 FBlendingMode: TBlendingMode, D8 / E8 FDiffuseTexScale0/1: TVector, F8 FTextureCombiners); the constructor 0x852C7C initializes every field; TVector2f = array[0..1] of Single is declared in XWater (GLScene VectorTypes' name; OSWVectorTypes has no two-Single type) |
| [OSWTexture](declarations/OSWTexture.pas) (earlier routes) | enumeration TBlendingMode (bmOpaque .. bmModulate) from its native TypeInfo 0x4E87CC (EnumUnitName OSWTexture; its bytes are owned): the type of TXWaterItem.FBlendingMode, whose load routine converts the attribute with the same names |
| [XWaterField](declarations/XWaterField.pas) (new; IDR method prefix / RTTI unit name) | TXWaterFields (TObject, $10): 04 FItems: TPersistentObjectList, 08 FParentSceneObject: TOSWBaseSceneObject, 0C FWaterManager (TXWaterManager as TObject, B2) - +8 / +C after the published properties of the Real Warfare and XIII Century editors; TXWaterField (TOSWBaseSceneObject, $B0): A0 FName: String, A4 FHeight, A8 FWidth: Single, AC FWaterFields: TXWaterFields - after the sibling builds' published properties (they add OffsetY at +AC) |
| [XMeshObjectsLibrary](declarations/XMeshObjectsLibrary.pas) (new; detached TypeInfo unit, Q-META10-1) | TXMeshObjectsLibrary (TObject, $10): 04 FItems: TPersistentObjectList, 08 FMemoryViewer (TOSWMemoryViewer as TComponent, B2, type_code 0x55B795), 0C FClassItems: TPersistentObjectList; descriptive |

## Selection

Measured selection (stacked on class-metadata-witness-24, in main as 660da5f72): C:/Temp/w13-META18-inv/inv-m18c =
INTEG13's guarded pack E inventory C:/Temp/integ12/inv-pack-E (main e50791db9, 5,613,378) with the claim ranges of the
batches installed or READY since then marked owned (C:/Temp/w13-META12-lab/mkinv.py: class-metadata-witness-23 and -24,
data-alignment-fill-3, initialized-globals-25, linker-alignment-fill-35/-36/-37, linker-alignment-fill-typed-12,
owned-field-relocations-16/-17, relocation-block-layout-8, compiled-typeinfo-tails-70, c-layer-data-tails-1), measured
on main fea051d7f: **62 B** in 11 ranges (11 fields, 9 classes, all from the `declarations` group):

* InstanceSize cells (36 B): TSendData, TXLanClientInfoBase, TXLanServerInfoBase, TXLanClientInfo, TXWaterCollection,
  TXWaterItem, TXWaterField, TXWaterFields, TXMeshObjectsLibrary;
* class names (26 B): TSendData 10, TXLanClientInfo 16.

The other name bytes, the InitTables (TXWaterCollection, TXWaterItem, TXWaterField, TXLanClientInfoBase,
TXLanServerInfoBase) and the TBlendingMode TypeInfo are owned already; the witness compares them all (equal). Witness
classes 938 (the twenty-fourth route on its base: 906), accepted 789; the 27 mismatches are accepted template-bodies
layers of main (OSWContext, OSWTexture, XProgressBar, WideDelimiters, OSWImposter revisions), not declared classes; the
three accepted-layer compile failures are those of the earlier routes. Install after class-metadata-witness-24; the
final selection is re-measured on the integrator's inventory of that main revision (expected numerator +62).

## V2 / V4 / dead nil uses

B2 fields: TXWaterFields.FWaterManager (TXWaterManager as TObject), TXMeshObjectsLibrary.FMemoryViewer
(TOSWMemoryViewer as TComponent), TXWaterCollection.FMaterialLibrary (TOSWMaterialLibrary as
TOSWCadenceAbleComponent), TXWaterItem.FCustomUniforms (TXDynamicUniforms as TObject) and FShaderUniforms
(TXWaterUniforms as TObject). No V2 items, no V4 items and no dead nil uses. Full EXE checkpoint, source-edit and runtime
stages are pending.

## Notes for later routes

* TXWaterManager (XWater, $20) is not declared: its +1C is only stored (-1 by the constructor and by sub_0085208C after
  the default water is selected) and never read in the game or in the C3 editor build, so no role names it. Its other
  fields are evidenced: 04 the reflection mode byte (XProject reads the attribute 'WaterReflection' with the names
  wrmLow .. wrmUltra into it through sub_00851D04), 08 the TXWaterCollection, 0C the current TXWaterItem (the editor's
  TFormWaters.CurrentWater getter reads it), 10 the TXWaterShader, 14 a _Unit144 render object, 18 the TXMap. Once it
  is declared, TXWaterFields.FWaterManager must take the type TXWaterManager (B2 ancestor rule), and TXWaterProxy
  (XCliff; published WaterManager: TXWaterManager) becomes declarable.
* TXMeshObjectsData (XMeshObjectsLibrary, $2C): 04 owned list, 08 TMeshObjectList, 0C name (SameText lookup), 10 the
  owning TXMeshObjectsLibrary (the destructor removes itself from its FItems), 14 reference count (sub_0055B730 /
  sub_0055B740); +18 .. +24 are four owned objects freed by the destructor and +28 is only cleared - no role found.
* TXLan ($E4) and TXLanManager ($F0) are not declared; the script functions LanSetMyEmail / LanSetMyPassword /
  LanSetMyCountry / LanSetMyCDKey / LanSetMyProfInfo name TXLan +88 / +8C / +90 / +94 / +C0.
