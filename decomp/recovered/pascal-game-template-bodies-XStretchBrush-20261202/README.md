# Real unit XStretchBrush for one template body (source revision, no byte credit)

`XStretchBrush.pas` declares the unit's first class TXStretchGroupInfo (VMT 0x791220, size 0x70, parent TObject,
InitTable: the dynamic array at 0x6C) with its complete field layout and implements one accepted body:
TXStretchGroupInfo.Destroy (0x792260, the class's vmtDestroy slot). Field names are `F<offset>`; the types follow the
native constructor (0x792184: integers cleared at 4..0x10, 0x30..0x38, 0x54, 0x68; Booleans at 0x2C, 0x2D, 0x64; one
12-byte vector copied into 0x14, 0x20, 0x3C, 0x48, 0x58) and round 136's field-by-field copy (0x792294). The vector
type has an invented name (TXStretchGroupVector; no TypeInfo, the name does not reach the image).

Anonymous TypeInfo: Delphi 7 numbers a unit's anonymous types in declaration order and every class declaration takes
one number before its fields (measured with DCC32 7.0, `.local/wave10/ANONU/tools/oracle.py`), so TXStretchGroupInfo
is `.1` and its field at 0x6C gives `.2` (array of Boolean, 0x791184) and `.3` (0x7911AC), the native records.

Eliminated dependency: the borrowed view `GB00792260.TX` (with its gap array) for this body. Remaining: the
constructor (round 79), the copy routine (round 136) and the unit's other classes (TXStretchGroupInfoList,
TXStretchGroupCollection, TXStretchBrush) are not declared here; TXStretchGroupCollection's `.6` needs the list class
(parent: the OSW fork's TPersistentObjectList) declared before it. Behavior and source-edit tests: pending.
