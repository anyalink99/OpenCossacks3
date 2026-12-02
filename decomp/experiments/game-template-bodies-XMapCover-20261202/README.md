# Source revision: TXTerrainLocalParamsCollection.Notify in its real unit XMapCover

No byte credit. The accepted row 0x72F808 (round 96, 139 B) moves into one revision layer whose units are the real
XMapCover (TXTerrainLocalParamsItem and TXTerrainLocalParamsCollection) and, next to it, the XMapGenerator unit of
[game-template-bodies-XMapGenerator-20261202](../game-template-bodies-XMapGenerator-20261202/README.md) (compiled again,
not installed here; see [the unit README](../../recovered/pascal-game-template-bodies-XMapCover-20261202/README.md)).
The builder is round 315's with the names changed (it binds the stock Classes routines that the natural source calls:
TCollection.GetCount and TCollection.Notify; round 96's builder binds only System); verify.py is the XMapGenerator
revision's with COUNT/BYTES 1/139.

Purpose: Notify resizes the generator's two curves, so the compile emits XMapGenerator's anonymous TypeInfo `.6`
(0x71C600) and `.7` (0x71C628) with the native names and unit; compiled-typeinfo-tails-17-20261202 then owns them
through Notify's SetLength patches. These are the two records that the XMapGenerator revision's destructor does not
reference.

Owner decisions used: A6 (XMapCover's implementation uses XMapGenerator, the native dependency), B2 (the collection's
owner typed TObject), plus the XMapGenerator unit's B2/V5. The curves are public fields of TXMapGenerator in this
layer's copy (visibility only; layout unchanged).

Full EXE checkpoint, source-edit and runtime stages are pending.
