# Class metadata from compiled class witnesses, twenty-fourth route (GLScene counterpart units, dword-pair Double fields)

Versioned follow-up of [class-metadata-witness-23-20261205](../class-metadata-witness-23-20261205/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V4 gates, memberless type-stub rule,
detached-TypeInfo unit and field evidence (Q-META10-1, Q-META11-1), segment TypeInfo unit (Q-META12-1), fork rule of
every group (Q-META12-2), sibling-build unit (sixteenth route), PACKAGEINFO unit (Q-META14-1), V3b cells (Q-META17-1),
selectable accepted layers (L1, Q-META17-2), bindings, emitter and replay; chunk prefix `class_metadata_witness_31u/`,
measurement variables `CW24_*`. Skeleton: `.local/wave13/META17/tools/mkw24.py`; rules: `mkrule24.py` (Q-META14-2,
Q-META13-4), `mkrule24b.py` (Q-META17-3); declarations: `mkdecl24a.py`, `mkdecl24b.py` (same directory; `mk24.sh`
rebuilds the directory; shared helpers `m17lib24.py` and `.local/wave13/META13/tools/m13lib.py`).

Every gate, rule and test of the twenty-third route is kept. Two owner decisions of 2026-12-05 and one coordinator
extension add one unit-evidence kind, one code-item kind and one routine set:

* **Q-META14-2** (owner, `evidence.GLSCENE` = 'GLScene counterpart unit', `evidence.glscene_unit`): a class without
  other unit evidence whose VMT lies in an unnamed IDR segment `_UnitNNN` takes unit U when its GLScene counterpart
  (the same name, or TGL + rest for a TOSW name) is declared in the GLScene unit G of a pinned GLScene archive
  (`GLSCENE_ARCHIVES` = url + SHA-256 of [history-archives.json](../glscene-scene-batch-20261025/history-archives.json);
  the `glscene` citation names archive, local path, unit file and its SHA-256, G, counterpart and G's class set; when the
  archive is present at the cited path it is re-read and the unit's interface section parsed, `evidence.glscene_classes`),
  U is G with GL -> OSW (or G itself) and exactly one PACKAGEINFO unit name that no IDR-named or TypeInfo-evidenced
  segment has, the counterpart's parent is the class's parent (same mapping), and the counterparts of G's classes
  cover every class of the segment (one counterpart each). One unit per segment, one segment per unit (sibling_units).
* **Q-META13-4, strict form** (owner, code item kind `dword pair`, `evidence.dword_pair`): an 8-byte Double / Int64
  field is evidenced by one copy of two dwords - four consecutive instructions of one installed routine
  `mov r1, [S+a]; mov [D+b], r1; mov r2, [S+a+4]; mov [D+b+4], r2` (dword operands without index, S <> D, r1 / r2 not
  S or D); the item's `side` names the field's side, and the other side is another declared field of 8 bytes, of the
  same type and at the other offset, whose own code items include a real 8-byte access (re-checked with its class).
* **Q-META17-3** (coordinator, extension of Q-META14-2 as Q-META14-1 has it for PACKAGE classes): the IDR unit-level
  routines of a GLSCENE class's segment are its unit's routines for the "unit routine" field evidence
  (`evidence.package_segment_routines`).

Tests (141 = the twenty-third route's 111 + 30): GLScene unit - the declared classes take their unit, the parser skips forward / class-of / commented /
implementation declarations, the archive is present and re-read; refusals for an unpinned archive, another unit file
hash, a class set that differs from the file, a unit that is not G with GL -> OSW, G itself when it is no PACKAGEINFO
name, another counterpart, no citation, another counterpart parent, two units in one segment, a class with other unit
evidence (TOSWTextureImageEditor) and a segment that G does not cover (EDDSException with the pinned 2005 DDS.pas:
TDDSImage32). Dword pair - the declared item passes; refusals (declared_fields once, evidence.dword_pair otherwise) for
the field itself as other side, a 4-byte other field, an undeclared other class, another type, a 4-byte field, vas from
the second instruction, non-consecutive vas, no valid side, the TLOSData +$50 copy (no declared other side), the
TLOSInfo-to-TLOSInfo copy, an instruction outside the cited routine and an other side without a real 8-byte access.
Segment routines - OSWBaseMeshSilhouette has sub_004F5594 and not OSWSilhouette's sub_004C5C94; citing the latter is
refused.

## Declarations

| Unit | Classes |
| --- | --- |
| [OSWTexture](declarations/OSWTexture.pas) (B1) | TOSWTextureImageEditor (TObject, InstanceSize 4, no own fields): the parent of the three editors |
| [OSWTextureImageEditors](declarations/OSWTextureImageEditors.pas) (new; Q-META14-2: segment _Unit356, GLScene GLTextureImageEditors) | TOSWBlankTIE, TOSWPersistentTIE, TOSWPicFileTIE (TOSWTextureImageEditor, no own fields) |
| [OSWTextureCombiners](declarations/OSWTextureCombiners.pas) (new; Q-META14-2: segment _Unit154, GLScene GLTextureCombiners) | ETextureCombinerError (Exception, no own fields) |
| [XFOWRender](declarations/XFOWRender.pas) (B1) | TLOSInfo (TObject, InstanceSize $20; the line-of-sight cell that TLOSData's resize routine sub_007622C4 creates): 08 FChangeTime: Double (Q-META13-4: the dword-pair copy 0x763970 .. 0x763979 into TFOWLerpInfo.FStartTime, whose fsub qword at 0x7639AC is a real 8-byte access; +04 is the $A8 alignment, which the copy routine sub_00762210 skips), 10 FSight, 14 FSightSource, 18 FAppliedSight, 1C FRunEnd: Integer (the unit's spread, update and fog routines); descriptive names |
| [OSWSilhouette](declarations/OSWSilhouette.pas) (new; Q-META14-2: segment _Unit103, GLScene GLSilhouette) | TBaseConnectivity (04 FPrecomputeFaceNormal), TConnectivity (08 .. 20: FEdgeVertices, FEdgeFaces, FFaceVisible (TByteList, B2 TBaseList), FFaceVertexIndex, FFaceNormal, FVertexMemory, FVertices; the constructor's class reference loads and stores in GLScene's order) |
| [OSWBaseMeshSilhouette](declarations/OSWBaseMeshSilhouette.pas) (new; Q-META14-2: segment _Unit111, GLScene GLBaseMeshSilhouette) | TFaceGroupConnectivity (24 FMeshObject: TMeshObject, B2 TPersistentObject; 28 FOwnsVertices), TOSWBaseMeshConnectivity (08 FGLBaseMesh: TOSWBaseMesh, B2 TOSWImmaterialSceneObject, evidenced by the segment routine sub_004F5594 = GLScene's SetGLBaseMesh (Q-META17-3); 0C FFaceGroupConnectivityList: TList) |

Field names and types of the GLScene-derived classes are GLScene's declarations (2004-06-30 archive); offsets and
widths are checked against the installed code.

## Selection

Measured selection (stacked on class-metadata-witness-23, META17-1): C:/Temp/w13-META17-inv/inv-m17b = INTEG13's
guarded pack E inventory C:/Temp/integ12/inv-pack-E (main e50791db9, 5,613,378) with witness-23's 36 claim ranges
(260 B) marked owned (C:/Temp/w13-META12-lab/mkinv.py): **101 B** in 11 ranges (11 fields, 6 classes, all from the
`declarations` group):

* InstanceSize cells (24 B): TOSWBlankTIE, TOSWPersistentTIE, TOSWPicFileTIE, ETextureCombinerError, TLOSInfo,
  TOSWBaseMeshConnectivity;
* class names (77 B): TOSWBlankTIE 13, TOSWPersistentTIE 18, TOSWPicFileTIE 15, ETextureCombinerError 22, TLOSInfo 9.

The InstanceSize and name bytes of TOSWTextureImageEditor, TBaseConnectivity, TConnectivity and TFaceGroupConnectivity
(and TOSWBaseMeshConnectivity's name) are owned already; their declarations are the parents and layouts that the
selected classes need (ancestor rule) or add development value. Witness classes 906 (witness-23: 897), accepted 774
(764); mismatches (11) and the three accepted-layer compile failures are those of the twenty-third route; unit forks
121 (122: TOSWBaseMeshConnectivity now has its native unit). No overlap with the pack F batches in main since
inv-pack-E (ofr16, rbl8, daf3, ig25, fill35, fill36). Install after class-metadata-witness-23; the final selection is
re-measured on the integrator's inventory of that main revision (expected numerator +101).

## V2 / V4 / dead nil uses

B2 fields: TConnectivity.FFaceVisible (TByteList as TBaseList, with the class reference load 0x4C5D03 as type_code),
TFaceGroupConnectivity.FMeshObject (TMeshObject as TPersistentObject), TOSWBaseMeshConnectivity.FGLBaseMesh
(TOSWBaseMesh as TOSWImmaterialSceneObject). No V2 items, no V4 items and no dead nil uses. Full EXE checkpoint,
source-edit and runtime stages are pending.

## Notes for later routes

* Q-META14-2 survey of the unnamed segments (2004 and 2005 trunk class sets): EDDSException (_Unit355) is refused -
  TDDSImage32 has no class in the pinned DDS.pas (TDDSImage, EDDSException); _Unit171 (TOSWSMFMOD) is not covered
  (TOSWFMODSAMPLE); _Unit96 (TCubicSpline, GLScene Spline) has no free PACKAGEINFO name; _Unit127 (TFileMD2) and
  _Unit132 (TFile3DS, TKeyFramer, TMaterialList, TObjectList) would take G itself (filemd2, file3ds), which B3 refuses
  as GLScene unit stems (and TObjectList is a library class name).
* TOSWSilhouette (_Unit103) is covered but not declared: its 26-byte packed record FParameters (+10 .. +29) has no code
  evidence of the route's kinds (mixed-width accesses inside one record field).
* TLOSData +50 (the progress time that sub_0076441C copies from TProgressTimes.newTime and the update routine copies
  into TLOSInfo.FChangeTime) is a dword-pair-only field: neither other side is a declared field with a real 8-byte
  access, so the strict Q-META13-4 refuses it; TLOSData also has 21 further unnamed fields.
* The witness-23 notes (XCameraTrack names, layers without published sections, unnatural layers) still apply.
