# Class metadata from compiled class witnesses, seventeenth route (declarations only)

Versioned follow-up of [class-metadata-witness-16-20261204](../class-metadata-witness-16-20261204/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V4 gates, memberless type-stub rule,
detached-TypeInfo unit and field evidence (Q-META10-1, Q-META11-1), segment TypeInfo unit (Q-META12-1), fork rule of
every group (Q-META12-2), sibling-build unit (sixteenth route), bindings, emitter and replay; chunk prefix
`class_metadata_witness_31n/`, measurement variables `CW17_*`. Skeleton: `.local/wave13/META13/tools/mkw17.py`;
declarations: `mkdecl17a.py` .. `mkdecl17f.py` (same directory; `mk17.sh` rebuilds the directory from them). No gate,
rule or test is added or changed: tests 92/92 as in the sixteenth route.

## Declarations

| Unit | Classes (own fields, evidence) |
| --- | --- |
| [XProperty](declarations/XProperty.pas) (extended; detached class TypeInfo records, Q-META10-1, or the TypeInfo records of the IDR segment `_Unit333`, Q-META12-1) | TXChildProperty (save routine 0x84312C) and TXMeshMaterialProperty (save routine 0x83E778): fields named after the XML attributes their save routines write from them and typed by the attribute helpers, String fields equal to the native InitTable, the TStringList fields from the constructors, TXChildProperty's option byte (converted to its name through a name table, no TypeInfo) as Byte; TXSelectionProperty (published fields; FMaterial: TOSWUpdateAbleObject, nearest declarable ancestor of TOSWMaterial, B2), TXStateMachineProperty (FStateMachine: TObject B2 of TXStateMachine; the four state index caches the <Name>StateIndex getters return), TXPFXProperty (the parser structures as TObject B2 of TOSWParserStruct, FRunProg: TDSBaseObject B2 of TDSProgram), TXCollisionMeshProperty (57 fields named after the XML attributes of its save routine 0x83B9D4, enumeration bytes without TypeInfo as Byte; two descriptive cache fields cleared by the CollidedStateName / UncollidedStateName setters, Pointer), TXProperties (published fields, Q-META11-1; FStateMachineLibrary behind the published method-accessor property, TObject B2). TXBaseProperty.FOwner now has its real class TXProperties (amended). |
| [XTypes](declarations/XTypes.pas) (extended) | TXSelectionOption, TXStateMachineProgressOption, TXStateMachineProgressChildrenOption (EnumUnitName XTypes of their native TypeInfo records) |
| [OSWContext](declarations/OSWContext.pas) (extended; Q-META12-1) | TOSWRBOHandle and TOSWFBOHandle with descriptive field names (no build names them; honest comment in the unit; the render buffer's after GLScene's TGLRenderbuffer roles), evidenced by the classes' constructors / DoDestroyHandle overrides and the unit's storage, bind and attach routines ("unit routine"); enumeration TOSWAntiAliasing (EnumUnitName OSWContext) |
| [XSchemeObject](declarations/XSchemeObject.pas), [XCastleScheme](declarations/XCastleScheme.pas), [XDecalSet](declarations/XDecalSet.pas), [XMapCover](declarations/XMapCover.pas), [XStretchBrush](declarations/XStretchBrush.pas) (extended), [XSeason](declarations/XSeason.pas) (new) | TXSchemeObject, TXCastleScheme, TXDecalSet, TXLightPatternItem, TXFormationLogicPoint, TXSeasonSetLibrary: `$M-` classes of the game (no class TypeInfo) that a sibling build of the same unit (Cossacks 3 / Real Warfare / XIII Century editor.exe, SHA-256 in the citations) publishes with the same InstanceSize, unit name and field offsets: names F<Property> and types from those published properties (Q-META13-1, extension of the sixteenth route's TXAction declarations), every field evidenced by installed game code; undeclared class PropTypes as their nearest declarable ancestor (B2). |

The unit of each class is the game's own unit evidence (RTTI unit, IDR method prefix, IDR unit segment B1, detached
class TypeInfo, segment TypeInfo unit); the sibling builds only name and type the fields. Classes whose sibling builds
publish only part of the own fields, or leave String / dynamic-array fields of the native InitTable unpublished, are
not declared (mkdecl17f.py prints the reason per candidate).

## Selection

Final selection on the guarded inventory v6 of main 5f538019d (class-metadata-witness-16 installed): **99 B** in 17
ranges (15 classes): InstanceSize of the 15 declared classes (60 B) and the class names of TXCollisionMeshProperty and
TXSchemeObject (39 B); identical to the measurement on inv-tfe-w16 (main 5648cf58c with class-metadata-witness-15,
vmt-header-pointers-3 and class-metadata-witness-16 marked owned).

Not declared: TOSWContext (its FOnDestroyContext method pointer is accessed by no installed routine; Q-META13-3) and
TOSWContextManager (its notification array is an anonymous dynamic array of an unmanaged record; Q-META13-2).

## V2 / V4 / dead nil uses

None. Full EXE checkpoint, source-edit and runtime stages are pending.
