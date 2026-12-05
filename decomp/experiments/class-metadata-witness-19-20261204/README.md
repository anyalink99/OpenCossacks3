# Class metadata from compiled class witnesses, nineteenth route (declarations only: script library classes)

Versioned follow-up of [class-metadata-witness-18-20261204](../class-metadata-witness-18-20261204/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V4 gates, memberless type-stub rule,
detached-TypeInfo unit and field evidence (Q-META10-1, Q-META11-1), segment TypeInfo unit (Q-META12-1), fork rule of
every group (Q-META12-2), sibling-build unit (sixteenth route), bindings, emitter and replay; chunk prefix
`class_metadata_witness_31p/`, measurement variables `CW19_*`. Skeleton: `.local/wave13/META14/tools/mkw19.py`;
declarations: `mkdecl19a.py` (same directory; `mk19.sh` rebuilds the directory; the shared helpers `.local/wave13/META13/tools/m13lib.py`). No gate,
rule or test is added or changed: tests 92/92 as in the eighteenth route.

## Declarations

Classes of the script library (units dsBase, dsCommon) without RTTI. Every field is evidenced by installed game code:
the class's own methods, unit-level routines of its unit (named IDR unit: "unit routine") or methods of another game
class (V4); the names are descriptive after the role the code shows (declarations.json `name_evidence`).

| Unit | Classes (own fields) |
| --- | --- |
| [dsBase](declarations/dsBase.pas) (extended; IDR method prefix) | TDSConstant (a script constant: FText: string, FIntValue: Integer, FBoolValue: Boolean, FFloatValue: Single, FValue: Variant - 8-aligned at +$30 - from the constructor TDSConstant.Create 0x5205FC, which converts its Variant argument by the kind of the data type, and the description routine sub_00520750) |
| [dsCommon](declarations/dsCommon.pas) (extended; uses Types) | TDSToken (IDR unit segment, B1; a token of the script tokenizer, fields byte-aligned under `{$A-}` - FKind is one byte at +$14, FCaret: TPoint at +$15: FPos, FText, FIntValue, FFloatValue: Single (the TryStrToFloat out value), FKind: Byte, FCaret - from its clear / copy routines (virtual slots 0 / 1) and the scanner sub_00517458), TDSTokenizer (IDR method prefix; FText, FPos, FLineStart: Integer, FCaret: TPoint (set with Types.Point), FPrevToken / FToken / FNextToken: TDSToken - from its constructor, destructor, token creation, reset, next-token, accept and scanner routines) |

## Selection

Final selection (stacked on class-metadata-witness-17 and -18): the guarded inventory v6 of main 5f538019d
(class-metadata-witness-16 installed) with the final ranges of class-metadata-witness-17 (99 B) and -18 (273 B) marked
owned: **21 B** in 4 ranges (3 classes): InstanceSize of TDSConstant, TDSToken and TDSTokenizer (12 B) and the class
name of TDSToken (9 B); identical to the measurement on inv-tfe-w18. Install after class-metadata-witness-18.

Not declared: TDSTypeBase (dsBase): its Integer at +$28 is stored only by its constructor and is 0 in every installed
caller - no role to name it after - so none of its descendants (TDSLabel, TDSFunction, TDSTypeCompileBase,
TDSTypeArray, TDSTypeString, TDSUnit) either; TDSVariable (dsBase): +$1C .. +$1F are accessed by no installed routine.

## V2 / V4 / dead nil uses

No V4 item (every cited routine is a method of the declared class or a unit routine of its unit), no V2 and no dead
nil uses. Full EXE checkpoint, source-edit and runtime stages are pending.
