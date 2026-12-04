# Class metadata from compiled class witnesses, fourteenth route (fields from a detached class TypeInfo's PropInfo)

Versioned follow-up of [class-metadata-witness-13-20261204](../class-metadata-witness-13-20261204/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V4 gates, memberless type-stub rule,
detached-TypeInfo unit evidence (Q-META10-1), bindings, emitter and replay; chunk prefix `class_metadata_witness_31k/`,
measurement variables `CW14_*`. The skeleton was made by `.local/wave13/META11/tools/mkw14.py`, the declarations by
`.local/wave13/META11/tools/mkdecl14.py`. Every gate and test of the thirteenth route is kept.

## New rule: field evidence from the PropInfo of a detached class TypeInfo (Q-META11-1, approved 2026-12-04)

A `$M-` class whose class TypeInfo the compiler emits for a published property of another class carries, in that
record, its own published PropInfo records (PropType, field or method accessors, name) exactly as a `$M+` class does;
only vmtTypeInfo does not link it. [evidence.py](evidence.py):

* `declared_fields` accepts the unit evidence kind `detached TypeInfo unit`: the class must be one that
  `detached_class_units` (Q-META10-1, unchanged) evidences, with exactly the declared unit
  (`detached_class_records` returns the same mapping with the record address);
* for such a class the PropInfo list used for "PropInfo field accessor" evidence is that record's own PropInfo, and
  each such field must additionally pass `detached_prop_field`: exactly one published property has a field accessor at
  the field's offset, the field is named F<Property>, its declared type is the PropType's type name and its size is
  the PropType's width (`prop_type_size`: OrdType / FloatType / reference widths).

The classes stay `$M-` in the witness (vmtTypeInfo = nil in both images), so the declared units publish nothing and
the property gate does not apply to them; no other gate changed. Code-evidenced fields keep the fifth-route checks.

Tests ([tests.py](tests.py), 70/70): the thirteenth route's 62 plus 8: the XProperty declarations pass; refused: a
field not named F<Property>, a declared type other than the PropType, a field wider than the PropType, another unit
name, the detached unit claimed by a class with a linked TypeInfo; no evidence: an offset without a field accessor,
two properties on one field offset.

## Declarations

[declarations/XProperty.pas](declarations/XProperty.pas) (unit XProperty, IDR `_Unit333`; unit from the detached class
TypeInfo records, e.g. TXBaseProperty 0x836BEC):

| Class | Own fields (evidence) |
| --- | --- |
| TXBaseProperty | FOwner: TObject +4 (code: virtual constructor slot 2 0x839408 stores the owner argument; the owner is the TXProperties instance, 0x84610C / 0x8460C8; rule B2 nearest declarable ancestor, TXProperties not declared; descriptive name), FEnabled: Boolean +8, FStatic: Boolean +9 (code: slot 0 0x83959C reads the XML attributes 'Enabled' / 'Static' into them, slot 3 Assign 0x839454 copies, slot 4 0x839468 tests FStatic) |
| TXMainProperty | 9 published fields (CustomName, RaceName, BaseName, PlayerID, PlayerName, Priority, PlayableObject, StaticObject, TargetObject) |
| TXDebugProperty | DebugShowAxes, DebugShowBoundingBox |
| TXDesignProperty | VisibleAtDesignTime, DesignPriority |
| TXStringProperty | CategorieName, Description, Classification (TStringList), StringTag |
| TXSoundProperty | SoundLibraryName, SoundSourceName, SoundRadius, SoundVolume |
| TXDispersitionProperty | RandomDispersition, DefaultDispersition, MaxDispersition |
| TXDecalProperty | RandomDecal, DefaultDecalName, AutoDestroyDecal, DecalLibraryNames (TStrings) |
| TXAutoChildrenProperty | MeshList (TPersistentObjectList, declared OSWPersistentClasses), Custom |
| TXCmdsProperty | Cmds (TXCmds, declared XCmd) |

Two further units, one class each (all own fields published in the class's detached TypeInfo; tools/mkdecl14.py `EXTRA`):

| Unit | Class: own fields |
| --- | --- |
| [XMapGenerator](declarations/XMapGenerator.pas) | TXGlobalParams (record 0x71C198): 24 published fields +04..+60 (Parent: TObject, Size, StartRange, ... MaxCellIndex) |
| [XSkyDome](declarations/XSkyDome.pas) | TXSkyDomeBand: StartAngle, StopAngle, StartColor/StopColor (TOSWColor, declared OSWTexture), Slices, Stacks, StartAngleUV, StopAngleUV |

Selected (wave 13 META11, guarded inventory v6 of main 082211925, C:/Temp/integ10/inv-m10): **96 B** - the InstanceSize
of the 12 classes (48 B) and the class names of TXMainProperty, TXDebugProperty, TXDesignProperty (48 B). The other
class names, TypeInfo/PropInfo and InitTable bytes of these classes are already owned.

Not declared yet (next steps of the same rule): the other XProperty descendants have own fields without a published
property (TXCollisionMaskProperty +2C, TXActorProperty +18, TXStateMachineProperty, TXMoveProperty, ...) or published
types that are not declared (TXCmds, TOSWParserStruct, TDSProgram, TXCollisionMask, enumerations of
TXFrameAnimationProperty / TXSelectionProperty); TXProperties itself (24 published properties of these classes).

## V2 / V4 / dead nil uses

None. Full EXE checkpoint, source-edit and runtime stages are pending.
