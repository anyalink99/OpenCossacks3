# XGlobalMap: the global map generator's constructor in its real unit (source revision)

XGlobalMap (the global map generator; RTTI unit name XGlobalMap) declares, in this order, nine item classes, each
followed by its persistent object list, and then the generator:

| # | Class | Parent | Size | Game image | Evidence of the fields |
| ---: | --- | --- | ---: | --- | --- |
| 1 | TXBaseTileItem | TObject | 0x10 | dropped | editor Create 0x7D17E0, loader 0x7D182C (TileName, Freq) |
| 2 | TXBaseTilesList | TPersistentObjectList | 0x1C | dropped | editor RTTI |
| 3 | TXAngleTileItem | TObject | 0x18 | dropped | editor Create 0x7D1980, loader (AngleStart, AngleEnd, TileName, Freq) |
| 4 | TXAngleTilesList | TPersistentObjectList | 0x1C | dropped | editor RTTI |
| 5 | TXHeightZoneItem | TObject | 0x14 | dropped | editor Create 0x7D1B74, loader (MinHeight, MaxHeight, BaseTiles, AngleTiles) |
| 6 | TXHeightZoneTilesList | TPersistentObjectList | 0x1C | dropped | editor RTTI |
| 7 | TXTileMapScheme | TObject | 0x20 | dropped | editor Create 0x7D1D44, loader 0x7D1DAC (RGBStart, RGBEnd, HeightTileZones) |
| 8 | TXTileMapSchemesList | TPersistentObjectList | 0x1C | VMT 0x7183E0 | game RTTI |
| 9 | TXRiverColor | TObject | 0x10 | VMT 0x7184C8 | editor Create 0x7D2198, loader 0x7D21E0 (MinWidth, MaxWidth, Color.Red/Green/Blue) |
| 10 | TXRiverColorList | TPersistentObjectList | 0x1C | VMT 0x718524 | game RTTI |
| 11 | TXPatternLayer | TObject | 0x08 | dropped | editor Create 0x7D23C4 (an XPatternFreqs.TXPatternFreqs) |
| 12 | TXPatternLayersList | TPersistentObjectList | 0x1C | dropped | editor RTTI |
| 13 | TXColorPatternsItem | TObject | 0x10 | dropped | editor Create 0x7D2584, loader 0x7D25DC (Green, PatternLayers, BorderPatterns) |
| 14 | TXColorPatternsList | TPersistentObjectList | 0x1C | VMT 0x718604 | game RTTI |
| 15 | TXTileChallenge | TObject | 0x1C | dropped | editor Create 0x7D281C, loader (OldTile, NewTile) |
| 16 | TXTileChallengeList | TPersistentObjectList | 0x20 | VMT 0x7186E4 | game RTTI (Project), Create 0x71A034 |
| 17 | TXBridgeInfo | TObject | 0x2C | dropped | editor Create 0x7D2BA4 (two vectors, dword, Boolean, two indices) |
| 18 | TXBridgeInfoList | TPersistentObjectList | 0x1C | VMT 0x7187E8 | game RTTI |
| 19 | TXGlobalMapGenerator | TObject | 0x1B4 | VMT 0x718B50 | game RTTI (107 published properties), Create 0x71A0C8 |

"Editor" addresses are those of Real Warfare's editor.exe (a sibling product of the same engine). The Cossacks 3
editor (GOG editor.exe, SHA-256 6501a96b...2228, another build than the game) links the same eighteen classes in the
same order with the same sizes, InitTables and XML loaders (VMTs 0x87232C..0x872DE0, item code 0x874400..0x875400), and
its TXGlobalMapGenerator equals the game's (107 published properties, InitTable, `.20`..`.37`). "Dropped" means that the
game's linker removed the class because no game routine uses it. The compiler numbers the unit's anonymous types as the game image does: the classes `.1`..`.18`, the
generator `.19`, its dynamic-array fields `.20`..`.37` (0x71887C..0x718AE0, inner level first).

This layer installs one routine, `TXGlobalMapGenerator.Create` (0x71A0C8, 1410 B, from round 117): it clears the
strings and numbers, sets the defaults (512 x 512 map, the Boolean switches, MaxSingle limits, 90 degrees), draws the
random key, allocates the ten grids and creates the owned lists and the bitmap.

TXGlobalMapGenerator: field names from its published properties; the grids at 0x110..0x12C, 0x1AC and 0x1B0 have no
property and descriptive names; 0x114 is XTileSmooth.TXTileMap, the element of the grid at 0x120 is TAffineVector.
Default alignment 8 (RandKey, an Int64, at 0x108). The players (XPlayer.TXPlayer) are typed TObject (owner decision
B2). Published properties and the other methods are outside this description.

Companion units (declarations only, constructors as dep_<VA> boundaries): OSWPersistentClasses (witness-9's
declaration + TPersistentObjectList's constructor 0x89DD0C), OSWVectorTypes (the base Pascal layer's unit),
OSWVectorLists (TIntegerList 0x4AA4E4, TAffineVectorList 0x4A9B84), XPatternFreqs, XTileSmooth (TXTileMap, the
unit's first declaration, and TXTileSmoothList 0x72D91C), XGlobalCover (TXGlobalTileList 0x72D588), XTown
(TXTownTypeCollection 0x71BF28, TXTownList, TXFractionList), XTrackNode (TXTrackNodeList 0x7E49BC,
TXRiverKeyPointsList).

Supported edit: the constructor's defaults and allocations; the class declarations are fixed by the native layout.
Source edits and runtime behavior are pending.
