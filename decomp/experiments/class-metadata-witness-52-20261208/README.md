# Class metadata from compiled class witnesses, fifty-second route (CLS19: DelphiScript type classes)

Versioned follow-up of [class-metadata-witness-43-20261207](../class-metadata-witness-43-20261207/README.md). It is a
sibling of the fiftieth and fifty-first routes: same base, disjoint classes. The chunk prefix is
`class_metadata_witness_52a/` and the measurement variables are `CW52_*`.

Generators live in `.local/wave13/CLS19/tools`:
* `mkw52.py`: a copy of CLS18's `mkw51.py`, including the filler kind of the thirty-sixth route and the declarations-group test helper.
* `mkdecl52.py` and `lib52.py`: the declarations.
* `pins52.py`: the pins.

Every gate, rule and test of the forty-third route is kept. The route adds no new rule.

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
* **Amendments:**
  * TDSCompileLoopInfo.FContinueLabel / FBreakLabel change from TDSBaseObject (B2) to TDSLabel, since the class is now
    declared.
  * TXPFXProperty.FRunProg is refreshed by B2 from TDSBaseObject to TDSTypeCompileBase.

## Not taken

* **TX64_Token.** Its +20 is a 6-byte record: 0x51B5B0 initializes bytes 0, 1, 2, 4 and 5, and 0x521DA8 copies it as
  a dword plus a word. That needs a record-layout evidence form (thirty-seventh / thirty-eighth route lineage).
* **TDSProgram.** The spans +60, +78 and +7C are blocked by unattributed accesses. The Q-DATAFLOW-1 measurement settles
  0 of 23 spans; see `.local/wave13/CLS19/measure*.out`.
* **TDSPasToken.** The unit evidence conflicts: its segment mate TDSPasTokenizer has the PACKAGEINFO name
  dsPasTokenizer, but the installed fiftieth route places it in dsCommon.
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
