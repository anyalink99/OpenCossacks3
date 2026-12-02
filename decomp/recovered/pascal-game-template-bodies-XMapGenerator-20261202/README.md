# XMapGenerator: the generator's destructor in its real unit (source revision)

XMapGenerator (the map generator; IDR segment _Unit313) declares, in this order, the height map
`TXHeightMap = array of array of Single` (TypeInfo 0x71C0B4), the global parameters TXGlobalParams (VMT 0x71C130,
size 0x64) and the generator TXMapGenerator (VMT 0x71C78C, size 0xC4). The compiler numbers the unit's anonymous types
as the native image does: TXHeightMap's inner level `.1`, the two classes `.2` and `.3`, TXMapGenerator's dynamic-array
fields `.4`..`.13`.

This layer installs one routine, `TXMapGenerator.Destroy` (0x71D67C, 544 B, from round 315): it empties the maps and
destroys the owned objects (it does not call the inherited destructor).

TXGlobalParams: field names from the XML keys of its loader (0x71CE94, Size .. CastleType); Create (0x71CD00) sets the
Single at 0x0C and the Integers at 0x58..0x60; its owner (0x04) is the generator. TXMapGenerator: rounds 189 (Create)
and 315 (Destroy); the project at 0x10 is written by SetProject (0x71D8B0); default alignment {$A8} (Int64 at 0x18,
Double at 0x68). Objects of other units are typed as their nearest declarable ancestors (B2): TCollection (XMapCover's
local parameter and climatic zone collections), TPersistent (the fork's TPersistentObjectList descendants and the
OSWVectorLists lists), TObject (the castle generator), TComponent (XProject.TXProject). The dword at 0x3C is
layout-only (V5).

Companion units: XTileSmooth declares only its first type TXTileMap (`array of array of Byte`, TypeInfo 0x72D64C;
inner level `.1`); XMapCover declares TXTerrainLocalParamsItem (a TCollectionItem, VMT 0x72DF60, size 0x40) with the
fields and 13 published properties that its class TypeInfo records,
the element class of the local parameter map. Source edits and runtime behavior are pending.
