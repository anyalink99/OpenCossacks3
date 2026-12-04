# Source revision: TXSpacePartition.BuildSectors in its real unit XSpacePartition

No byte credit. The accepted row 0x8214D8 (round 241, 239 B, `GB008214D8_P14.TXSpacePartition.BuildSectors`, the
partition's sector-grid builder on the views TXSpaceSector/TC0081ECB4/TXSpacePartition of its template unit) moves
into one revision layer whose unit is the real XSpacePartition with its three classes in native order: TXSpaceChild
as a type stub, TXSpaceSector and TXSpacePartition with their complete field layouts (see
[the unit README](../../recovered/pascal-game-template-bodies-XSpacePartition-20261204/README.md)). The builder is
round 315's (as in the OSWLensFlare revision) with the names changed and one added rule, vmt-real-name-v1: the class
reference `TXSpaceSector` (constructor call in BuildSectors) binds to the native VMT 0x81ED00 under its real name when
the native class name, InstanceSize and parent name equal the compiled ones (the TC<slot> naming of round 315 is a
template device a real unit cannot use). verify.py is the OSWLensFlare revision's verifier with COUNT/BYTES 1/239.
Round 241's layer keeps its other rows (a partial revision).

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.4` (0x81ED94, `array of
TXSpaceSector`) and `.5` (0x81EDBC, `array of array of TXSpaceSector`, the type of TXSpacePartition's sectors field)
with the native names; BuildSectors' SetLength references `.5`. A compiled-typeinfo-tails batch then owns both records.

Bindings (targets.json): TXSpaceSector's constructor 0x820600, TXSpacePartition's Clear 0x8215C8 and 0x822338, and
OSWGeometry's Ceil 0x4A6A6C as dep_<VA> placeholders; the System helpers by name; TXSpaceSector's class reference by
vmt-real-name-v1.

Owner/coordinator decisions used: V1 (dep_<VA> placeholders), B2 (the _Unit144 render pool collections and items
typed TObject), B3 (GLScene names: TPersistentObjectList, TSingleList/TIntegerList of OSWVectorLists,
TDirectRenderEvent of OSWScene, TRenderContextInfo of OSWTexture), Q-META6-1 A (TXSpaceChild as a type stub),
Q-META12-1 (OSWState of the OSWTexture companion), Q-ANONJ2-2 (COORDINATOR, pending: (a) vmt-real-name-v1, (b) the
three events without call sites typed like their evidenced neighbour). Behavior and source-edit tests: pending.
