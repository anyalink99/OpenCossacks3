# Source revision: two units with their WideString line-break delimiters as initialized variables

No byte credit. Seven accepted rows move into one revision layer
[pascal-game-template-bodies-WideDelimiters-20261205](../../recovered/pascal-game-template-bodies-WideDelimiters-20261205/README.md)
with two units:

| VA | Bytes | Revised layer | Old MAP symbol | New symbol |
| --- | ---: | --- | --- | --- |
| 0x53F3DC | 469 | game-template-bodies-129-20261123 | GB0053F3DC.TX.sub_0053F3DC | OSWSpaceText.TOSWSpaceText.sub_0053F3DC |
| 0x5411A4 | 54 | game-template-bodies-89-20261123 | GB005411A4.TX.sub_005411A4 | OSWSpaceText.TFontManager.NotifyClients |
| 0x5413BC | 63 | game-template-bodies-143-20261123 | GB005413BC.Finalization | OSWSpaceText.Finalization |
| 0x5413FC | 45 | game-template-bodies-87-20261123 | GB005413FC.GB005413FC | OSWSpaceText.OSWSpaceText (initialization) |
| 0x847E88 | 174 | game-template-bodies-80-20261123 | GB00847E88.TX.sub_00847E88 | GB00847E88.sub_00847E88 |
| 0x84852C | 58 | game-template-bodies-140-20261123 | GB0084852C.Finalization | GB00847E88.Finalization |
| 0x848574 | 20 | game-template-bodies-179-20261123 | GB00848574.GB00848574 | GB00847E88.GB00847E88 (initialization) |

The rounds declared the variables as `dep_008F613C: WideString` (round 129) or not at all; the revision declares
each as an initialized WideString variable `WordDelimiters` with its value (owner decision Q-DATA9-1: identifier not
evidenced - value, type and placement proved by the compile). DCC32 then emits, in each unit's code, the WideString
literal at the declaration point (directly before the following routine, as natively: 0x53F394 before 0x53F3DC,
0x847E40 before 0x847E88) and the InitWideStrings table that the initialization passes to System.@InitWideStrings
(natively 0x5413B0 before the OSWSpaceText finalization; 0x848568 between the _Unit354 finalization and
initialization). Lab compile: all seven bodies identical to the native ones; the compiled literal is 72 B before the
following routine in both units; the compiled table order (explicit initialization/finalization sections in
OSWSpaceText: table, finalization, initialization; none in the _Unit354 unit: finalization, fill, table,
initialization) is the native one. Purpose: the compiled-wide-literal-pools-2 route owns the two literals and tables.

* OSWSpaceText (TypeInfo 0x53EA48 of TOSWSpaceText names the unit): TOSWSpaceText with the field layout of the
  accepted round-329 declaration (InstanceSize 0x100, parent TOSWSceneObject); OSWScene (XCliff revision's) gains
  TOSWImmaterialSceneObject and TOSWSceneObject (no own fields, TypeInfo unit OSWScene). The initialization
  registers the font manager message and the class (RegisterClass binds TOSWSpaceText by vmt-real-name-v1: name,
  InstanceSize and parent name compared, the XSpacePartition revision's rule, Q-ANONJ2-2 COORDINATOR); the
  finalization calls ReleaseFontManager. GLScene's TFontManager.NotifyClients (the fork calls the clients'
  DefaultHandler) reads vFontManagerMsgID, an implementation variable as in GLScene (without a reader in the unit
  DCC32 would drop the initialization's store).
* IDR `_Unit354` is not identified (no VMT/TypeInfo in its segment here or in the sibling builds with the same code;
  PACKAGEINFO has no order): the unit keeps round 80's stand-in name GB00847E88 (SwapTable revision precedent). Its
  routine is a plain function of a TStrings (round 80's view method called TStrings' virtual slot 3, Get); the unit
  has no initialization/finalization section, like the native one (the compiler's lifecycle only).

Bindings (targets.json): the variables 0x8F613C, 0x8FA7EC and 0x903034 (vFontManagerMsgID); the placeholders (owner decision V1)
TOSWSpaceText's wide-character width 0x53F620, the wide substring position 0x53E000 and ReleaseFontManager
0x53EC38; Windows.RegisterWindowMessage 0x408CEC (import thunk, IDR Windows.user32.RegisterWindowMessageA) and the
overloaded SysUtils.Trim 0x40C138; the System, SysUtils and Classes helpers by name. The builder is the XSpacePartition
revision's with the names changed and REAL_CLASSES = {TOSWSpaceText}; verify.py is that revision's verifier with
COUNT/BYTES 7/883. Not revised (the literals' other neighbours): 0x53F200 (round 78) and 0x84757C (round 107).
Behavior and source-edit tests: pending.
