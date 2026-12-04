# Source revision: nine accepted bodies in their real unit XDMScript

No byte credit. Nine accepted rows move into one revision layer whose unit is the real XDMScript with its five
classes in native order (see [the unit README](../../recovered/pascal-game-template-bodies-XDMScript-20261204/README.md)):

| VA | Bytes | Accepted row (layer / MAP symbol) | Revised as |
| --- | ---: | --- | --- |
| 0x706C9C | 1,164 | game-template-bodies-118-20261123 / `GB00706C9C.TX.sub_00706C9C` | `TXDMScript.ParseIndexedName` |
| 0x70CDF0 | 137 | save-replay-05 (pascal-map-state) / `C3ScriptGlobals.TScriptContext.BeforeSave` | `TXDMScript.SerialBefore` |
| 0x70CEA0 | 137 | save-replay-05 / `C3ScriptGlobals.TScriptContext.AfterSave` | `TXDMScript.SerialAfter` |
| 0x70CF50 | 137 | save-replay-05 / `C3ScriptGlobals.TScriptContext.SaveScripts` | `TXDMScript.SerialFinal` |
| 0x70D000 | 137 | save-replay-05 / `C3ScriptGlobals.TScriptContext.BeforeLoad` | `TXDMScript.UnserialBefore` |
| 0x70D0B0 | 137 | save-replay-05 / `C3ScriptGlobals.TScriptContext.AfterLoad` | `TXDMScript.UnserialAfter` |
| 0x70D160 | 152 | save-replay-05 / `C3ScriptGlobals.TScriptContext.LoadScripts` | `TXDMScript.UnserialFinal` |
| 0x70D704 | 427 | save-replay-17-life (pascal-typed-lifecycle) / `C3TypedLifecycle.TContext.InitializeValue` | `TXDMScript.InitializeValue` |
| 0x70D8D4 | 427 | save-replay-17-life / `C3TypedLifecycle.TContext.FinalizeValue` | `TXDMScript.FinalizeValue` |

The three revised layers keep their other rows (partial revisions: round 118 keeps 25, save-replay-05 keeps 31,
save-replay-17-life keeps 3). The builder is round 315's (as in the OSWLensFlare and XObjectEffect revisions) with
the names changed; verify.py is the OSWLensFlare revision's verifier with COUNT/BYTES 9/2,855.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.7` (0x706B68, `array of
Integer`, the parser's two index arrays) and `.8`..`.13` (0x70CDD0, 0x70CE80, 0x70CF30, 0x70CFE0, 0x70D090, 0x70D140:
`array of Pointer`, each hook's argument array) and `.14`/`.15` (0x70D6E4, 0x70D8B4: `array of Pointer`, the
initializer's and the finalizer's argument array) with the native names, element types and unit; each body's
SetLength references its own record. A compiled-typeinfo-tails batch then owns the nine records.

Bindings (targets.json): dep_<VA> placeholders for the script call 0x7059F0, the OSWUtils string helpers 0x89AF80,
0x89AFC0, 0x89B0B8, the digit test 0x848484, the range splitter 0x706B88, TXSerialProcList's 0x70EED4 and dsBase's
constant lookup 0x51FC74; the callback call 0x7059A8; dsBase's initializer/finalizer lookups 0x5202EC/0x5202F8, type
predicates 0x51F2A8/0x51F36C and member count/item 0x51F980/0x51F958; TDSBaseObject's first three virtual methods
0x51FCE0/0x51FBBC/0x51FBD0 (V2 slot placeholders; slot 2 is the size); the parser's nested resolver binds by its name
dep_00706C68 to the installed row 0x706C68 (round 92); SysUtils' overloaded Trim/IntToStr by native identity
(round-323 precedent); StringReplace, StrToIntDef and the System helpers by name.

Owner/coordinator decisions used: V1 (dep_<VA> placeholders), V2 (virtual slot placeholders), B2 (fields typed by
their nearest declarable ancestor: TDSManager's compiler/tokenizer, TXDMScript's query machine; the compiled program
and serial types as TDSTypeCompileBase), B3 (GLScene names: TPersistentObjectList, TAffineVectorList, TStream of
CreateFileStream), Q-META6-1 A (type stubs: TXSerialPostInfo, TXSerialProcInfo, TScriptThread, TOSWParserStruct,
TXStateMachine, TXBaseState, TXProject), A3 (the parser's unused local N, kept from the accepted body), Q-ANONJ2-1
(COORDINATOR YES narrow: units dsUnit and dsManager of TDSUnit/TDSManager, and by the same rule dsTypeArray of
TDSTypeArray, from the PACKAGEINFO list). Behavior and source-edit tests: pending.
