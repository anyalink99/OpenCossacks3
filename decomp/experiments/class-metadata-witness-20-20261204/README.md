# Class metadata from compiled class witnesses, twentieth route (one unit-evidence source: the PACKAGEINFO unit of the class name)

Versioned follow-up of [class-metadata-witness-19-20261204](../class-metadata-witness-19-20261204/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V4 gates, memberless type-stub rule,
detached-TypeInfo unit and field evidence (Q-META10-1, Q-META11-1), segment TypeInfo unit (Q-META12-1), fork rule of
every group (Q-META12-2), sibling-build unit (sixteenth route), bindings, emitter and replay; chunk prefix
`class_metadata_witness_31q/`, measurement variables `CW20_*`. Skeleton: `.local/wave13/META14/tools/mkw20.py`; rule: `mkrule20.py`;
declarations: `mkdecl20a.py` .. `mkdecl20e.py` (same directory; `mk20.sh` rebuilds the directory; the shared helpers `.local/wave13/META13/tools/m13lib.py`).

One rule is added (META14, Q-META14-1: extension of the coordinator-approved Q-ANONJ2-1 from source-revision companion
units to this route): evidence.PACKAGE - a class without other unit evidence (no RTTI, detached or segment TypeInfo
unit; VMT in an unnamed IDR segment `_UnitNNN`; every IDR method prefix of the class is that segment) whose name is
'T' + exactly one unit U of the image's PACKAGEINFO unit list, U being no IDR-named and no Q-META12-1 segment unit,
takes unit U; evidence.PACKAGE_SEGMENT - a class without other unit evidence in the same segment as a PACKAGE class
takes its unit (as Q-META12-3); one unit per segment and one segment per unit; the IDR unit-level routines of that
segment are the unit's routines for "unit routine" field evidence (evidence.package_segment_routines, as Q-META12-1). Corroboration: of the 134 game classes
named 'T' + exactly one PACKAGEINFO unit that have other unit evidence, 131 have that unit; the 3 others are excluded
by the rule's conditions (TOSWBehaviours, TXAnimation: U located elsewhere; TDSPasTokenizer: IDR method prefix).
Tests: the 92 of the nineteenth route plus 8 for the rule (PACKAGEINFO unit / segment unit: acceptance and refusals).

## Declarations

| Unit | Classes |
| --- | --- |
| [OSWKeyboard](declarations/OSWKeyboard.pas) (new; PACKAGE, segment `_Unit214`) | TOSWKeyboard (InstanceSize 4: no fields; its only routine is the constructor sub_005A21E4) |
| [XHash](declarations/XHash.pas) (new; PACKAGE / PACKAGE_SEGMENT, segment `_Unit322`) | TXHash, TXHash128, TXHashMessageDigest (InstanceSize 4 each: no fields); TXHashMessageDigest4 (FBuffer: T4x4LongWordRecord, the 128-bit state; FCBuffer: T16x4LongWordRecord, the 64-byte block - the field and type names of the Indy 9 upstream TIdHashMessageDigest4 / IdHash, whose MD4 / MD5 bodies the accepted layer game-template-bodies-Digests-20261125 installs for these classes; evidenced by its HashValue / MDCoder methods) and TXHashMessageDigest5 (no own fields). Not declared: TXReadMemoryStream (its class bytes are already owned) |
| [x64_Library](declarations/x64_Library.pas) (new; PACKAGE / PACKAGE_SEGMENT, segment `_Unit369`; uses dsCommon) | TX64_Library (FLibMnemonics: TDSList - the script assembler's mnemonic groups, found by name / added by the unit's routines), TX64_LibMnemonics (FName: string, FMnemonics: TDSList of TX64_Mnemonic). Not declared: TX64_Mnemonic (+$08 .. +$1B parsed from its definition text) |
| [XLanPublicServer](declarations/XLanPublicServer.pas) (new; PACKAGE, segment `_Unit206`; uses OSWPersistentClasses) | TXLanPublicServer (FClients, FSessions: TPersistentObjectList of TXLanPublicServerClient / TXLanPublicServerSession - from its constructor, destructor and the add-client / remove-client / new-session routines) |
| [XConfig](declarations/XConfig.pas) (new; PACKAGE, segment `_Unit467`) | TXConfig (FParser: TObject B2 of TOSWParserEx, the configuration document; FProfileName: string, the XML attribute 'ProfileName' under which the save routine writes it; FLocalProfiles: Boolean, selects the profile path '.\data\profiles' over the user folder) |
| [x64_Tokenizer](declarations/x64_Tokenizer.pas) (new; PACKAGE, segment `_Unit368`; uses dsCommon) | TX64_Tokenizer (a TDSTokenizer: FPrevX64Token, FX64Token, FNextX64Token - its own three TX64_Token objects, B2 TDSToken, which its token creation routine installs as the inherited FPrevToken / FToken / FNextToken). Not declared: TX64_Token (+$20 .. +$25 a record of the undeclared x64 register unit) |

## Selection

Final selection (stacked on class-metadata-witness-17 .. -19): the guarded inventory v6 of main 5f538019d
(class-metadata-witness-16 installed) with the final ranges of class-metadata-witness-17 (99 B), -18 (273 B) and -19
(21 B) marked owned: **151 B** in 18 ranges (11 classes): InstanceSize of the 11 classes (44 B) and the class names
(107 B) of TOSWKeyboard, TXHash, TXHash128, TXHashMessageDigest, TXHashMessageDigest4, TXHashMessageDigest5 and
TX64_Tokenizer; identical to the measurement on inv-tfe-w19. Install after class-metadata-witness-19.

## V2 / V4 / dead nil uses

B2 fields: TXConfig.FParser, the three TX64_Tokenizer tokens; no V2 / V4 items and no dead nil uses. Full EXE checkpoint, source-edit and runtime stages are pending.
