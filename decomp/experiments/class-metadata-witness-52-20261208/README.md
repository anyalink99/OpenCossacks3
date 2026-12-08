# Class metadata from compiled class witnesses, fifty-second route (CLS19: DelphiScript type classes)

Versioned follow-up of [class-metadata-witness-43-20261207](../class-metadata-witness-43-20261207/README.md). It is a
sibling of the fiftieth and fifty-first routes: same base, disjoint classes. The chunk prefix is
`class_metadata_witness_52a/` and the measurement variables are `CW52_*`.

Generators live in `.local/wave13/CLS19/tools`:
* `mkw52.py`: a copy of CLS18's `mkw51.py`, including the filler kind of the thirty-sixth route and the declarations-group test helper.
* `mkdecl52.py` and `lib52.py`: the declarations.
* `pins52.py`: the pins.

Every gate, rule and test of the forty-third route is kept. The route adds one strict rule.

## IDR prefixes of inherited virtual methods (COORDINATOR 2026-12-08)

This is an extension of the twentieth route: PACKAGEINFO and segment-layout evidence outrank IDR prefixes.

* `idr_own_prefixes52` replaces the prefix set in `_no_other_unit`.
* An IDR name `Unit.<class>.Name_XXXXXXXX`, at its own address, does not count as a method prefix of the class when two
  conditions hold:
  * the address fills the same VMT slot of the class and of a proper ancestor;
  * so the body is the ancestor's, and IDR named it after a descendant.
* Every other prefix is kept.
* Tests (`tests52.py.txt`):
  * TDSPasTokenizer is cleared.
  * A synthetic own override is kept.
  * Another suffix address is kept.
  * The ancestor's own name is kept.
  * PACKAGE refuses dsCommon.
  * TDSPasTokenizer moved to dsCommon by IDR prefix is refused, via its segment mate TDSPasToken.
  * A PACKAGE_SEGMENT mate in another unit is refused.

## Declarations

* **dsBase** (declared unit, IDR method prefix dsBase): TDSTypeBase, TDSLabel, TDSFunction and TDSTypeCompileBase.
  * Their layouts and descriptive names are those of the accepted role-named revision
    `pascal-game-template-bodies-XDMScript2-20261208`.
  * Every own field is re-evidenced here by the installed own methods of its class. The InitTable string covers
    TDSTypeCompileBase.FText.
  * These classes are the declared ancestors of the classes below. Their bytes belong to the fifty-first route, so
    discover runs against an inventory where that route is installed.
* **dsProgram** (IDR segment TypeInfo unit): TDSProgramBlock.
  * `FBlocks` (+60) holds a TDSBaseObjectList that the virtual constructor 0x51CB88 creates.
  * `FProgram` (+64) holds the program that TDSProgramBlock.Create 0x51CBE4 stores. It is typed B2 as
    TDSTypeCompileBase, because TDSProgram itself is not declared.
* **dsTypeClass** (PACKAGEINFO unit of the class name): TDSTypeClass.
  * Its own methods store a byte at +60 and dwords at the unaligned offsets +61 and +65.
  * The class is therefore declared under `{$A-}` ... `{$A+}`. Per the COORDINATOR decision of 2026-12-08, this is the
    narrowest natural form that reproduces the layout. The precedent is TDSToken in the declared dsCommon.
  * The fields are `FAlignment` (the member alignment selector, Byte), `FIncludeFlags` and `FExcludeFlags` (flags ORed
    into / masked out of each member variable's flags, Integer by decision A width typing).
* **dsTypeString** (PACKAGEINFO unit of the class name): TDSTypeString, with no own fields.
* **dsPasTokenizer** (PACKAGEINFO unit of the class name): TDSPasTokenizer, with the fiftieth route's fields, now typed
  TDSPasToken. Its segment mate TDSPasToken (PACKAGE_SEGMENT) is also declared here. `FKeyword` (+20, Byte) holds the
  keyword code: the scanner 0x51881C stores it with kind 6, 0x519134 compares it, and 0x518804 / 0x518810 clear / copy it.
  * Evidence:
    * PACKAGEINFO lists dsCommon (#245) and dsPasTokenizer (#256) as distinct units.
    * Segment `_Unit177` holds both VMTs and their own methods, apart from the dsCommon segment (the RTTI unit of
      TDSList).
    * The only IDR name `dsCommon.TDSPasTokenizer.Create_00517364` is TDSTokenizer's inherited virtual constructor
      (slot 2).
  * **Supersession (COORDINATOR 2026-12-08):** this replaces the fiftieth route's placement of TDSPasTokenizer in
    dsCommon (unit evidence "IDR method prefix", an IDR misattribution).
    * The fiftieth route's frozen files and its credit stay untouched.
    * This route never compiles that declaration: its dsCommon.pas is the forty-third route's copy, which does not
      declare TDSPasTokenizer (`mkdecl52.py` asserts it).
    * The duplicate is on the post-100% naturalness-audit list.
* **Amendments:**
  * TDSCompileLoopInfo.FContinueLabel / FBreakLabel change from TDSBaseObject (B2) to TDSLabel, since the class is now
    declared.
  * TXPFXProperty.FRunProg is refreshed by B2 from TDSBaseObject to TDSTypeCompileBase.

## Selection

28 bytes in 5 rows, measured on INTEG15's guarded inventory of main acd602a20 (`C:/Temp/integ15/inv-pack-8`,
5,619,012, route 51 installed); the branch is rebased on acd602a20. Claim 186d0604.

| Class | Bytes | Rows |
| --- | --- | --- |
| dsPasTokenizer.TDSPasToken | 16 | InstanceSize 0x518760; class name 0x518790..0x51879B |
| dsProgram.TDSProgramBlock | 4 | InstanceSize 0x51CA1C |
| dsTypeClass.TDSTypeClass | 4 | InstanceSize 0x51D77C |
| dsTypeString.TDSTypeString | 4 | InstanceSize 0x51DD64 |

The dsBase chain and TDSPasTokenizer are witnessed and add no unowned bytes: route 51 and route 50 already own their rows.

## Not taken

* **TX64_Token.** Its +20 is a 6-byte record: 0x51B5B0 initializes bytes 0, 1, 2, 4 and 5, and 0x521DA8 copies it as
  a dword plus a word. That needs a record-layout evidence form (thirty-seventh / thirty-eighth route lineage).
* **TDSProgram.** The spans +60, +78 and +7C are blocked by unattributed accesses. The Q-DATAFLOW-1 measurement settles
  0 of 23 spans; see `.local/wave13/CLS19/measure*.out`.
* **TDSWatcher.** No build has TypeInfo for it: not the DRM-free or Steam builds, GOG 5965, the oldest Steam depot,
  Real Warfare, XIII Century or Eador.

## Naturalness-audit list

* The descriptive names, which carry the comment "identifier not evidenced; role from code".
* The `{$A-}` scope of TDSTypeClass.
* The width-typed Integer flags.

## Commands

    C3_CLASS_WITNESS_STORAGE=C:\Temp\short python decomp/experiments/class-metadata-witness-52-20261208/discover.py --inventory INVENTORY_DIR [--check]
    python decomp/experiments/class-metadata-witness-52-20261208/tests.py
    python tools/recovery.py run --claim CLAIM --batch decomp/experiments/class-metadata-witness-52-20261208/recovery-targets.json -- python decomp/experiments/class-metadata-witness-52-20261208/verify.py --install

The full EXE checkpoint, source-edit and runtime stages are pending.
