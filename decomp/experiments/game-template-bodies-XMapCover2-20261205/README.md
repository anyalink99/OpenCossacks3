# Source revision: the tile cover and angle tile zone collections' constructors in their real unit XMapCover (v2)

No byte credit. The accepted rows 0x72FB90 and 0x730054 (round 8, 59 B each, `GB0072FB90.TV0072FB90.Create` and
`GB00730054.TV00730054.Create`) move into one revision layer whose unit is the real XMapCover with its first eight
types in native order (see [the unit README](../../recovered/pascal-game-template-bodies-XMapCover2-20261205/README.md)).
Revision v1 ([game-template-bodies-XMapCover-20261202](../game-template-bodies-XMapCover-20261202/README.md), Notify)
is unchanged. The builder is the XSpacePartition revision's (round 315's with vmt-real-name-v1) with the names
changed and REAL_CLASSES = TXTileCoverItem, TXAngleTileZoneItem; verify.py is that revision's with COUNT/BYTES 2/118.
Round 8's layer keeps its other rows (a partial revision).

Purpose: the constructors pass the item classes to TCollection.Create, so the compile links TXTileCoverItem and
TXAngleTileZoneItem; their InitTables name the unit's anonymous static arrays `.4` (0x72E2FC, `array[0..3] of
TXTileCover`) and `.9` (0x72E6C8), which the compile emits with the native names. A compiled-typeinfo-tails batch with
the InitTable witness (Q-ANONJ-2, COORDINATOR) then owns both records.

Bindings: none in targets.json; TCollection.Create and the System helpers by name; the item class references by
vmt-real-name-v1 (native name, InstanceSize 0x30/0x38 and parent TCollectionItem equal the compiled ones).

Owner/coordinator decisions used: Q-META6-1 A (TXHeightTileZonesCollection as a type stub), Q-ANONJ2-2 (a)
(vmt-real-name-v1), invented names of fields without RTTI (record fields, cover arrays). Behavior and source-edit
tests: pending.
