# XDMScript serial types (source revision, no byte credit)

The real unit XDMScript with the class declarations of the XDMScript revision layer
(pascal-game-template-bodies-XDMScript-20261204) and one routine: `TXDMScript.GetSerialTypes` (0x70AE50; before:
save-replay-05, pascal-map-state `C3ScriptGlobals.TScriptContext.GetTypes`). It creates the serial types (field B4) on
first use as `TDSTypeClass.Create('', [], nil, 1, nil)`; the empty flag set `[]` is the routine's literal pool 0x70AE84
(before: the variable SerialTypesDefault). New unit `dsTypeClass` (PACKAGEINFO 247): TDSTypeClass as a member-less type
stub with its constructor 0x51D888 as a boundary (owner decisions Q-META6-1 A, V1; class reference by the TC0051D758
name). Field B4 is typed TDSTypeClass. The other units are unchanged copies of the XDMScript revision's (the routines
of that layer stay there). Remaining: the unit's other routines. Behavior and source-edit tests: pending.
