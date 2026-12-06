# Class metadata from compiled class witnesses, thirty-first route (string stacks, OSWImposter layer)

Versioned follow-up of [class-metadata-witness-28-20261205](../class-metadata-witness-28-20261205/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V3/V3b/V3c/V4/V5 gates, memberless
type-stub rule, unit-evidence kinds, dword-pair items, selectable accepted layers (L1), Q-META19-1 pairing, bindings,
emitter and replay; chunk prefix `class_metadata_witness_32b/`, measurement variables `CW31_*` (route numbers: the
twenty-ninth was never used, the thirtieth is META18's separate route with prefix `32a`). Skeleton:
`.local/wave13/META14/tools/mkw31.py`; `mkdecl31a.py` (L1 layer), `mkdecl31b.py` (declarations); `mk31.sh` rebuilds
the directory; shared helpers `.local/wave13/META19/tools/m19lib28.py` and `.local/wave13/META13/tools/m13lib.py`.

Every gate, rule and test of the twenty-eighth route is kept unchanged (its tests keep their expectations). The route
adds one selectable accepted layer and declarations only; no rule changes:

* **L1 layer pascal-game-template-bodies-OSWImposter-20261204** (Q-META17-2; META18's unit, left out of the
  twenty-fifth route while META18 was active; META18 has finished): TOSWStaticImposterBuilderCoronas (unit
  OSWImposter) - InstanceSize and its InitTable entry.
* **XWideTable.TXWideStack** (declared unit XWideTable, segment _Unit281; unit evidence: IDR segment TypeInfo unit,
  Q-META12-1; InstanceSize $08): `FItems: array of TXWideStackItem` (+$04). The accepted RealUnits revision names the
  field `F4`, which natural() refuses (META17's list of placeholder-blocked classes); the name is descriptive
  (identifier not evidenced, honest comment). Evidence: the clear routine sub_005DE980 (called by Destroy with Self;
  DynArrayClear with the native `.2` TypeInfo), the count routine sub_005DE994 and the name lookup sub_005DE9A4. The
  element record TXWideStackItem carries the native TypeInfo name (size 8: a String at 0, a WideString at 4), members
  not witnessed.
* **XStateMachine.TXStateMachineStack** (declared unit XStateMachine, segment _Unit323; IDR segment TypeInfo unit;
  InstanceSize $0C): `FItems: array of TXStateMachineStackItem` (+$04; sub_00865314 / sub_00865328 / sub_00865338 as
  above) and `FParserStruct` (+$08): the TOSWParserStruct that sub_00866120 creates on demand (TOSWParserStruct.Create
  0x8958C4) and sub_00866140 frees; Create clears it. TOSWParserStruct is not declared by this group: typed as its
  nearest declarable ancestor TObject (owner decision B2), as the group's other TOSWParserStruct fields. The accepted
  XStateMachine revision names the fields `F4` / `F8`; the names here are descriptive (identifiers not evidenced).
  Element record TXStateMachineStackItem by its native TypeInfo name (size 12: Strings at 0 and 4, the byte at 8 read
  by sub_008660B8), members not witnessed.
* Amendments: TXWideTable.FWideStack and TXLocaleTable.FStateMachineStack (declared earlier with B2 TObject) take the
  real classes (the ancestor rule refuses a B2 field whose native class the group declares); XLocaleTable now uses
  XStateMachine. Layouts unchanged.

## Selection

36 bytes in 3 classes (9 fields / 6 ranges), measured on the guarded inventory v7 of main 2ff67dc33
(C:/Temp/w14-META14-inv/inv-base, 5,615,687):

| Class | Bytes | Rows |
| --- | --- | --- |
| OSWImposter.TOSWStaticImposterBuilderCoronas (accepted layer OSWImposter-20261204) | 12 | InstanceSize 0x55C1F0; InitTable entry 0 (cell and offset) 0x55C24E..0x55C256 |
| XWideTable.TXWideStack (declared) | 12 | InstanceSize 0x5DE794; InitTable entry 0 (cell `.2`, V3 by element type TXWideStackItem; offset) 0x5DE7CA..0x5DE7D2 |
| XStateMachine.TXStateMachineStack (declared) | 12 | InstanceSize 0x862338; InitTable entry 0 (cell `.2`, element TXStateMachineStackItem; offset) 0x86236E..0x862376 |

## Not taken (remaining class metadata, measured on inv-base)

About 1.7 KB in 392 unowned vmt_metadata rows remain; 374 of them are InstanceSize cells. The L1_ALL measurement (all
100 named accepted layers, C:/Temp/w14-META14-inv/m0-rows.json) selects only the OSWImposter layer above. The rest needs
declarations whose dependencies are not declarable yet:

* TOSWSoundManager (InstanceSize 4 B + InitTable entry 0x51468E 8 B): the accepted OSWSound revision names +$24, +$4C,
  +$78, +$7C by offset (natural() refuses it); +$78 and +$7C are read or written by no installed routine of the
  class, and the V5 rule allows one layout-only field per class.
* TXTerrainSetLibrary (4 B): fields evidenced by its published properties (TileBlockLibrary, CliffBlockSetLibrary,
  NULLTerrainSet, DefaultIndex, DefaultSet getter 0x82E594), but the PropType TXCliffBlockSetLibrary must be declared
  in this group (unit XCliff, with TXCliffBlockSet and the OSWScene chain).
* TOSWWin32Context (4 B): needs TOSWContext declared in the group (declared only by accepted layers); +$44 layout-only
  (V5), +$64 the Boolean flag set around the DoDestroyContext call (sub_00578B58).
* Classes with published properties whose PropTypes are large undeclared GLScene classes (TOSWMaterialLibrary,
  TOSWBaseMesh, TOSWScene, TOSWCadencer, TOSWCoordinates ...): TXCliffBlock, TXCloudsBlock, TXDecal, TOSWLensFlare,
  TOSWSceneObject, TOSWSpaceText, TOSWCadencedComponent and their descendants.

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
