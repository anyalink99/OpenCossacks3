# Real unit XMapCover, revision v2: the cover collections' constructors (source revision, no byte credit)

`XMapCover.pas` declares the unit's first eight types in their native order: TXTerrainLocalParamsItem (VMT 0x72DF60)
and TXTerrainLocalParamsCollection (0x72E230) as in revision v1
([game-template-bodies-XMapCover-20261202](../pascal-game-template-bodies-XMapCover-20261202/README.md); its Notify
stays installed there and is not declared here), the record TXTileCover (TypeInfo 0x72E2D8), TXTileCoverItem (0x72E358,
size 0x30), TXTileCoverCollection (0x72E438), TXHeightTileZoneItem (0x72E4F8, 0x1C), TXHeightTileZonesCollection
(0x72E648, a type stub) and TXAngleTileZoneItem (0x72E724, 0x38), all with complete field layouts (evidence in the unit
header). It implements two accepted bodies of round 8: TXTileCoverCollection.Create (0x72FB90) and
TXAngleTileZonesCollection.Create (0x730054), each `inherited Create(<item class>)`. Lab check (DCC32 7.0, layer flags):
22 instructions each, 0 differences; InstanceSize 0x30/0x38 and InitTable distance 0x20 equal the native VMTs.

Anonymous TypeInfo: one number per class declaration, before its fields: TXTerrainLocalParamsItem `.1`,
TXTerrainLocalParamsCollection `.2`, TXTileCoverItem `.3`, its cover array `.4` (tkArray, 4 x TXTileCover, 0x72E2FC),
TXTileCoverCollection `.5`, TXHeightTileZoneItem `.6`, TXHeightTileZonesCollection `.7`, TXAngleTileZoneItem `.8`, its
cover array `.9` (0x72E6C8); measured in the compiled image. The constructors link the item classes (class reference
in `inherited Create`), so the compile emits their VMTs, whose InitTables name `.4` and `.9`; a
compiled-typeinfo-tails batch with the InitTable witness (Q-ANONJ-2, COORDINATOR) then owns both records.

Boundaries: none (TCollection.Create and the System constructor helpers bind by name). The item classes' references
bind under their real names (builder rule vmt-real-name-v1, Q-ANONJ2-2). Eliminated dependencies: round 8's views
TV0072FB90/TV00730054 for these two bodies. Remaining: the unit's other routines (the item constructors and loaders,
the other collections, the pattern/preset/climatic zone classes). Behavior and source-edit tests: pending.
