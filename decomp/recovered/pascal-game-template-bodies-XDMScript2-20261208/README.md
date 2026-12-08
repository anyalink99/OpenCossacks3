# Real unit XDMScript for nine accepted bodies (source revision, no byte credit)

`XDMScript.pas` declares the unit's five classes in their native order: TXDMScript (VMT 0x7055C8, parent
dsManager.TDSManager, size 0x100) with its complete field layout, TXSerialPostInfo (0x7056BC) and TXSerialProcInfo
(0x70572C) as type stubs, TXSerialProcList (0x7057C4, parent TPersistentObjectList, no own fields) and TScriptThread
(0x7058A0, parent TThread) as a type stub. It implements nine accepted bodies as TXDMScript methods: the indexed-name
parser 0x706C9C (`Name[a..b, c]` -> first/last index and the normalized text; round 118) and the six script
serialization hooks 0x70CDF0..0x70D160 (save-replay-05): each calls its script function (serialbeforeproc,
serialafterproc, serialfinalproc, unserialbeforeproc, unserialafterproc, unserialfinalproc) with the stream as the
only argument; the last one first clears the serialization procedures' post data; and the value initializer/finalizer
0x70D704/0x70D8D4 (save-replay-17-life): call the type's initializer (finalizer) function with the data, then
recurse into the members of a class type and the elements of an array type. The field evidence is listed in
the unit header (constructor 0x706550, Destroy 0x7066F8 and the routines that create, read or store each field).
Names are descriptive except GLScene's type names; no name reaches the image. Lab check (DCC32, layer flags): all
nine bodies instruction-identical to native (365, 5 x 49, 53 and 2 x 155 instructions, 0 diffs).

Anonymous TypeInfo: the five classes take `.1`..`.5`, the implementation section `.6`, then the local dynamic arrays
in source order: `.7` (0x706B68, `array of Integer`) and `.8`..`.13` (0x70CDD0, 0x70CE80, 0x70CF30, 0x70CFE0,
0x70D090, 0x70D140, `array of Pointer`) and `.14`/`.15` (0x70D6E4, 0x70D8B4, `array of Pointer`), unit XDMScript,
measured in the compiled image. A compiled-typeinfo-tails batch owns the nine records through the bodies' SetLength
references.

Companion units:
* `dsBase.pas`: TDSBaseObject, TDSBaseObjectList, TDSBaseDataObject (class-metadata-witness-8's layouts; properties
  Address/Text expose the fields XDMScript reads), TDSConstant (complete layout from its constructor 0x5205FC),
  TDSTypeBase (complete layout as evidenced by META13; kind/signed/size as read by META14), TDSLabel (+34),
  TDSFunction (+38 arguments, +3C result, +40 kind) and TDSTypeCompileBase (+44..+5F, members at +50) with their
  complete layouts (evidence in the unit header); placeholders: the constant lookup 0x51FC74, the
  initializer/finalizer lookups 0x5202EC/0x5202F8, the type predicates 0x51F2A8/0x51F36C, the member count/item
  0x51F980/0x51F958 (V1) and TDSBaseObject's first three virtual methods (V2; slot 2 is the size).
* `dsTypeArray.pas`: TDSTypeArray (+34 low, +38 high, +3C element type; the size function 0x5185BC) in the unit the
  PACKAGEINFO lists for it (Q-ANONJ2-1, the same rule as dsUnit/dsManager; evidence in the unit header).
* `dsCommon.pas`: TDSList (class-metadata-witness-7).
* `dsUnit.pas`, `dsManager.pas`: TDSUnit (+34 variables) and TDSManager (+38..+48) with their complete layouts, in the
  units the image's PACKAGEINFO lists for them (coordinator decision Q-ANONJ2-1; evidence in each unit's header).
* `OSWPersistentClasses.pas`, `OSWVectorLists.pas`, `OSWVectorTypes.pas`: unchanged copies of the XSpacePartition
  revision's (TPersistentObjectList, TAffineVectorList).
* `OSWSerializer.pas` (TOSWParserStruct), `XStateMachine.pas` (TXStateMachine, TXBaseState), `XProject.pas`
  (TXProject): type stubs in the units their TypeInfo names.

Boundaries (owner decision V1): the script call 0x7059F0, the OSWUtils string helpers 0x89AF80/0x89AFC0/0x89B0B8,
the digit test 0x848484 (IDR _Unit354, no unit evidence: declared in this unit's implementation as a placeholder),
the range splitter 0x706B88, TXSerialProcList's 0x70EED4, the callback call 0x7059A8, dsBase's routines listed
above; the nested resolver 0x706C68 keeps the accepted body of round 92 (bound by name). Eliminated dependencies:
round 118's views TO1/TX, pascal-map-state's TScriptContext/TScriptEntry views and pascal-typed-lifecycle's
TLifeType/TContext views for these bodies. Remaining: the unit's other routines, the members of the stub classes,
the methods (virtual and static) of the DS classes.
Behavior and source-edit tests: pending.

## v2 (wave 14 CLS18, 2026-12-08)

This directory is revision v2 of `pascal-game-template-bodies-XDMScript-20261204`: the same sources with descriptive role names for TXDMScript FList54/5C/60/64, FStrings68, FFlag6C, FMachine80, FList84/88/8C, FStrings98/9C/A0/A4, FMachineA8, FStateAC, FFlagFA and dsBase TDSTypeBase.FValue28 (identifier not evidenced; role from code). The renames are listed for the naturalness audit.
