# Real unit XStretchBrush for two template bodies of TXStretchGroupCollection (source revision, no byte credit)

`XStretchBrush.pas` declares the first three classes of the native unit XStretchBrush (IDR segment `XStretchBrush`;
the unit name is also the DynUnitName of its anonymous TypeInfo `.6`) in their native order and implements two
accepted bodies of the third: TXStretchGroupCollection.sub_0079AE44 (0x79AE44: copies the attribute array, the
Booleans and the three vectors from another collection) and sub_0079AFBC (0x79AFBC: clamps a count to 1..32 and sets
the attribute array's length; the constructor calls it with 1).

* TXStretchGroupInfo (VMT 0x791220, size 0x70): the layout of the XStretchBrush source revision of 2026-12-02
  (ANONU, `pascal-game-template-bodies-XStretchBrush-20261202`), without its methods (they stay in that layer).
* TXStretchGroupInfoList (VMT 0x791294, size 0x1C = TPersistentObjectList's): a persistent object list that adds no
  fields (as class-metadata-witness-7-20261202 declares it).
* TXStretchGroupCollection (VMT 0x7913A8, size 0x44): the list at 4 (created through TXStretchGroupInfoList.Create
  0x79ABF4 in the constructor 0x79AD10), Boolean at 8, the attribute array at 0x0C (InitTable), the count parameter
  at 0x10, Booleans at 0x14/0x15/0x30, three 12-byte vectors at 0x18/0x24/0x34 (the constructor copies one vector
  into each); the dword at 0x40 is read or written by none of the class's routines (0x79AD10, 0x79ADA8, 0x79ADDC,
  0x79AE00, 0x79AE44, 0x79AEA8, 0x79AEBC, 0x79AFBC): a layout-only Integer (owner decision V5, 2026-12-02).

`OSWPersistentClasses.pas` is META4's declaration of the fork's persistence classes (class-metadata-witness-7-20261202,
owner decision V1: TPersistentObject's interface methods bound by method resolution clauses to dep_<VA> boundaries;
TPersistentObjectList with GLScene's field names), copied unchanged; this layer needs it as TXStretchGroupInfoList's
parent and as the type of TXStretchGroupCollection's list field.

Anonymous TypeInfo: Delphi 7 numbers a unit's anonymous types in declaration order and every class declaration takes
one number before its fields (`.local/wave10/ANONU/tools/oracle.py`): TXStretchGroupInfo `.1`, its F6C `.2`/`.3`,
TXStretchGroupInfoList `.4`, TXStretchGroupCollection `.5`, its F0C `.6` (0x791334, array of Integer), the native
record.

Eliminated dependency: the borrowed views `GB0079AE44a.TX` and `GB0079AFBC.TX` for these two bodies. Remaining: the
class's constructor, destructor and other routines keep their layers; TXStretchBrush and the formation classes are not
declared here. Behavior and source-edit tests: pending.
