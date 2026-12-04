# Class metadata from compiled class witnesses, sixteenth route (unit from a sibling build's class TypeInfo)

Versioned follow-up of [class-metadata-witness-15-20261204](../class-metadata-witness-15-20261204/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V4 gates, memberless type-stub rule,
detached-TypeInfo unit and field evidence (Q-META10-1, Q-META11-1), segment TypeInfo unit (Q-META12-1), fork rule of
every group (Q-META12-2), bindings, emitter and replay; chunk prefix `class_metadata_witness_31m/`, measurement
variables `CW16_*`. Skeleton: `.local/wave13/META12/tools/mkw16.py`; rule: `mkrule16.py`; declarations:
`mkdecl16a.py` .. `mkdecl16e.py` (same directory). Every gate and test of the fifteenth route is kept.

## New rule: unit from the class TypeInfo of a sibling build (coordinator 2026-12-04, Q-ANONE-1 extension; Q-META12-3)

Some game classes have no unit evidence in the game image (no vmtTypeInfo, no RTTI unit, no detached class TypeInfo,
an unnamed IDR segment `_UnitNNN` without unit-named TypeInfo records), while another Delphi build of the same engine
(the Cossacks 3 editor, the Real Warfare editor, the XIII Century editor) publishes the class with RTTI.
[evidence.py](evidence.py) `sibling_units`:

* `sibling build RTTI unit`: the declarations.json entry cites, per sibling build, the build label, path, SHA-256,
  class TypeInfo VA, VMT, unit, InstanceSize and parent. At every run each citation must name the declared unit, the
  game class's InstanceSize and parent; when the build is present at the cited path with the cited SHA-256 its
  record is re-read (`sibling_record`: tkClass, name, unit, ClassType VMT, InstanceSize, parent) and must be equal.
  A build absent at verify time leaves the recorded citation as the evidence (as for the Q-ANONE-1 declarations).
  The class must have no other unit evidence, and the unit must not be a named IDR unit.
* `sibling build segment unit` (Q-META12-3): a class without other unit evidence whose VMT the B1 check places in
  the same unnamed IDR segment as sibling-evidenced classes (all IDR method prefixes that segment) takes their unit;
  all of them must agree.

The rule only supplies the unit; the witness compile, natural declarations and field evidence are unchanged.

Tests ([tests.py](tests.py), 92/92): the fifteenth route's 82 plus 10 (the declared classes take their cited unit;
refused: a citation of another unit / InstanceSize / parent, no citation, a present build re-read at another TypeInfo
address, a declared unit differing from the citations, the kind claimed by a class with other unit evidence; segment
mates without a sibling class of their segment or naming another unit).

## Declarations

| Unit | Classes (own fields, evidence) |
| --- | --- |
| [XScenario](declarations/XScenario.pas) (declared; `_Unit319`; TXAction's class TypeInfo in the C3 / RW / XIII editors, segment mates Q-META12-3) | TXAction (FCanPlayImmediately, FDeltaTime: Double, FScenario: TObject B2 of TXScenario, FScenarioStateName), TXActionCamera (FCameraName), TXActionCameraTrack (FCameraTrackName); names from the sibling builds' published properties and the XML attribute literals, code of the game's installed routines |
| [XRenderPool](declarations/XRenderPool.pas) (declared; `_Unit144`; RW / XIII editor RTTI, segment mate) | TXRenderPoolCollection, TXShaderPoolCollection (FItems: TPersistentObjectList created by the constructor), TXRenderShaderLODPoolCollection (FShaderPool0/1: TXShaderPoolCollection, FItems); descriptive names |
| [XProperty](declarations/XProperty.pas) (extended) | TXCollisionMaskProperty (published fields typed with the accepted XCollisionMask types; the two TStrings lists behind method accessors from installed code), TXFrameAnimationProperty (all fields published) |
| [XTypes](declarations/XTypes.pas), [XAnimation](declarations/XAnimation.pas) (declared enumeration units), [OSWVectorFileObjects](declarations/OSWVectorFileObjects.pas) (extended) | TXFrameAnimationSynchronizeOption, TXAnimationControllerSwitchAnimation, TActorAnimationMode in their native units (EnumUnitName of their native TypeInfo records) |
| [OSWZipFile](declarations/OSWZipFile.pas) (declared in place of the accepted revision) | the accepted revision's record types and TZipFile fields verbatim, plus EZipFileCRCError = class(Exception) (same segment `_Unit84`, Q-META12-1) |
| [XRecordPackage](declarations/XRecordPackage.pas) (declared in place of the accepted revision) | the accepted revision's EXPackageRead and TXPackage fields verbatim, plus TXPackageWriter = class(TXPackage) (same segment `_Unit207`, IDR TXPackageWriter.Create 0x5B3D50) |

## Selection

Final selection on the guarded inventory v6 of main f32c0ba0b (class-metadata-witness-15 installed): **92 B** in 13
ranges (10 classes): InstanceSize of the 10 declared classes (40 B) and the class names of TXActionCamera,
TXActionCameraTrack and EZipFileCRCError (52 B) - the same ranges as measured before on main 5648cf58c with the
ranges of class-metadata-witness-15 and vmt-header-pointers-3 marked owned.

Not declared yet (next route): the other XProperty classes (TXChildProperty, TXMeshMaterialProperty,
TXSelectionProperty, TXPFXProperty, TXStateMachineProperty, TXCollisionMeshProperty, TXProperties) and the other
OSWContext classes (TOSWContext, TOSWContextManager, TOSWRBOHandle, TOSWFBOHandle).

## V2 / V4 / dead nil uses

None. Full EXE checkpoint, source-edit and runtime stages are pending.
