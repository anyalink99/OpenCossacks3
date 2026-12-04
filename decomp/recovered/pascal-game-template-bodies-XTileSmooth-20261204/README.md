# Real unit XTileSmooth for one template body (source revision, no byte credit)

`XTileSmooth.pas` declares the unit's first declarations in their native order, the tile map TXTileMap (TypeInfo
0x72D64C) and the tile smoother TXTileSmooth (VMT 0x72D6E8, size 0x0C, complete field layout), and implements one
accepted body: the smoother's constructor 0x72D808 (round 142) as TXTileSmooth.Create. The layout evidence (this
constructor and the cover loader 0x72D858, round 133) is listed in the unit header. Names: the class and method names
are IDR's; the field names are invented (they do not reach the image).

Anonymous TypeInfo: the tile map's inner level `array of Byte` is `.1` (as in the XMapGenerator revision), the class
declaration takes `.2`, its `array of TXTileCover` is `.3` = native 0x72D67C (unit XTileSmooth, element
XMapCover.TXTileCover), measured in the compiled image. The constructor's SetLength call references `.3`; a
compiled-typeinfo-tails batch then owns it.

Companion unit: XMapCover with the tile cover record TXTileCover (TypeInfo 0x72E2D8: 8 bytes, the string at 4; the
cover item's constructor 0x72FA68 sets the Integer at 0 to -1).

Boundaries: none besides the stock TObject.Create and the System helpers. Eliminated dependencies: round 142's view
TX and its record copy. Remaining: the unit's other routines (their rounds), TXTileSmoothList. Behavior and
source-edit tests: pending.
