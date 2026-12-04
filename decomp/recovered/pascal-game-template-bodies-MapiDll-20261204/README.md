# Mapi unit finalization (source revision, no byte credit)

`Mapi.pas` declares the two globals of Delphi 7 Mapi.pas that the finalization uses, with their real names and
initial values (MAPIDLL, MAPIModule), and the finalization of that unit. FreeLibrary stays the native import thunk
0x4081EC as round 87's `dep_004081EC` boundary (HModule written as Integer, same size). The rest of the unit stays
native. Behavior and source-edit tests: pending.
