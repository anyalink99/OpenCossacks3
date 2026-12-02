# XMapCover: the local parameter collection's Notify in its real unit (source revision)

XMapCover declares TXTerrainLocalParamsItem (VMT 0x72DF60, size 0x40, 13 published properties) and
TXTerrainLocalParamsCollection (VMT 0x72E230, size 0x1C, parent TCollection, owner at 0x18). This layer installs one
routine, `TXTerrainLocalParamsCollection.Notify` (0x72F808, 139 B, from round 96): after the inherited notification it
keeps the map generator's two curves at one entry per item (the native code compares the item count with High of each
curve and resizes both).

The generator's unit is compiled in this layer as well (XMapGenerator.pas: the XMapGenerator revision's unit with the
curves public; XTileSmooth.pas as there), so the curves' anonymous types keep their native numbers `.6`/`.7`.
The collection's owner is typed TObject (B2) and cast to TXMapGenerator in Notify; XMapCover uses XMapGenerator in
its implementation (A6). Source edits and runtime behavior are pending.
