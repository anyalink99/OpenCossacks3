# Class metadata from compiled class witnesses, fifteenth route (unit from the segment's TypeInfo records)

Versioned follow-up of [class-metadata-witness-14-20261204](../class-metadata-witness-14-20261204/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V4 gates, memberless type-stub rule,
detached-TypeInfo unit and field evidence (Q-META10-1, Q-META11-1), bindings, emitter and replay; chunk prefix
`class_metadata_witness_31l/`, measurement variables `CW15_*`. Skeleton: `.local/wave13/META12/tools/mkw15.py`;
declarations: `tools/mkdecl15.py`, `mkdecl15b.py`, `mkdecl15c.py`, `mkdecl15d.py`, `mkdecl15e.py` (same directory).
Every gate and test of the fourteenth route is kept.

## New rule 1: unit from the TypeInfo records of the class's own unnamed IDR segment (Q-META12-1, coordinator)

A game class without vmtTypeInfo, metadata unit and detached class TypeInfo whose VMT the B1 check places in an
unnamed IDR segment `_UnitNNN` (every IDR method prefix of the class is that segment) takes the unit name U that every
unit-named TypeInfo record placed (B1) in the same segment carries (tkClass UnitName, tkEnumeration EnumUnitName,
tkDynArray DynUnitName, tkInterface IntfUnit; at least one record; all equal), when U is no named IDR unit.
[evidence.py](evidence.py): `typeinfo_unit`, `segment_typeinfo_names`, `segment_typeinfo_units` (unit evidence kind
`IDR segment TypeInfo unit`), `segment_unit_routines` (the segment's unit-level routines are the unit's routines for
the sixth-route "unit routine" field evidence); [discover.py](discover.py) `b3_state`. Delphi lays out each unit's code
(type information, VMTs, routines) contiguously, and only the unit that declares a type emits its TypeInfo, with its
own unit name: e.g. `_Unit100` holds the OSWContext enumerations, `_Unit84` OSWZipFile's records.

## New rule 2: the unit evidence decides forks in every witness group (Q-META12-2, coordinator)

The declarations group's unit evidence (RTTI unit, IDR method prefix, Q-META10-1, B1 named segment, Q-META12-1) is
applied to the fork test of every witness group (`discover.is_fork`); before, the code-layer groups used the RTTI /
IDR prefix units only, so a renamed template-harness copy of a segment-evidenced class (`GB004A1174_P6.TZipFile`,
`GB004A0F60_X2.TZipFile`: partial proof-harness layouts) counted as a witness and made TZipFile a mismatch. A
declaration in another unit than the native unit is no witness in any group; nothing else changed.

Tests ([tests.py](tests.py), 82/82): the fourteenth route's 70 plus 12 (segment units of XPattern / OSWPak /
OSWContext classes; refused: a class with other unit evidence, two unit names in one segment, an IDR method prefix of
another unit, a unit name that a named IDR unit has, a VMT in a named segment, the kind claimed outside the rule;
Q-META12-2: TZipFile's segment unit, the fork predicate in code-layer and declarations groups).

## Declarations and accepted units

| Unit | Classes (own fields, evidence) |
| --- | --- |
| [OSWContext](declarations/OSWContext.pas) (declared; `_Unit100` TypeInfo unit, Q-META12-1, or detached TypeInfo) | TOSWContextHandle (FRenderingContext: TObject B2 of TOSWContext, FHandle), TOSWVirtualHandle (FOnAllocate/FOnDestroy events, 8-aligned; FTag V5 layout-only), TOSWListHandle, TOSWTextureHandle, TOSWOcclusionQueryHandle (FActive), EOSWContext, EOSWShader; GLScene GLContext names (B3); code of the unit's installed routines |
| [OSWScene](declarations/OSWScene.pas) (amended) | TOSWBaseSceneObject.FListHandle now has its real class TOSWListHandle (the sixth route typed it TObject while the class had no unit evidence) |
| [OSWFileLWO](declarations/OSWFileLWO.pas) (declared; RTTI unit) | TOSWLWOVectorFile: FLWO (TObject B2 of TLWObjectFile), FPnts (TPersistent B2 of TLWPnts); GLScene TGLLWOVectorFile names |
| [XProperty](declarations/XProperty.pas) (extended) | TXActorProperty (4 published fields + FUseableMeshes: TBooleanDynArray, code of Get/SetCountUseableMeshes), TXMaterialProperty (FMeshMaterials), TXMeshChildrenProperty (FChildren; segment unit) - TPersistentObjectList created by the constructor; TXMoveProperty, TXRotateProperty, TXOffsetProperty, TXScaleProperty, TXDirectionUpProperty: each field named after the XML attribute its save routine writes (F<attribute>), typed by the Unit93 attribute helper (Single sub_00895F10, Integer sub_00895E58, Boolean sub_00895DFC, TAffineVector sub_008977B8 with 3 components, TVector sub_00896550; enumeration bytes without TypeInfo as Byte), code items from the constructor / Assign / save / load |
| accepted units | OSWZipFile, XRecordPackage, OSWPak, XTopology (code layers, unit names now evidenced by their segments' TypeInfo records) |

## Selection

Guarded inventory v6 of main 5648cf58c (C:/Temp/w13-META12-inv/inv-tfe = C:/Temp/integ10/inv-tfe): **300 B** in 46 ranges
(24 classes): InstanceSize of 24 classes (96 B), class names (152 B), InitTable field offsets of TZipFile, TXPackage,
TXPattern, TXTopology, TOSWPak (52 B). Q-META12-2 alone adds TZipFile (21 B).

Not declared yet (next route): the XProperty classes with undeclared PropTypes or unnamed fields
(TXCollisionMaskProperty, TXFrameAnimationProperty, TXCollisionMeshProperty +C0/+C4, TXSelectionProperty,
TXPFXProperty, TXStateMachineProperty, TXProperties), the other OSWContext classes, the `_UnitNNN` segments without
unit-named TypeInfo (XHash `_Unit322`, the TIE classes `_Unit356`, XScenario `_Unit319`).

## V2 / V4 / dead nil uses

None. Full EXE checkpoint, source-edit and runtime stages are pending.
