# Real unit XCastleCollection for one template body (source revision, no byte credit)

`XCastleCollection.pas` declares the unit's classes in their native order up to the castle wall: the four
collections (no own fields, as class-metadata-witness-10 declares them), the four item classes and the wall cell
TXCastleWallCell as type stubs, and the wall TXCastleWall (VMT 0x7490F4, size 0x30, complete field layout), and
implements one accepted body: the wall's destructor 0x74B6C0 (round 94) as TXCastleWall.Destroy. The layout evidence
(the constructor 0x74B02C, the grid builder 0x74B1A8 of round 277, 0x74B0C8 and the cell setter 0x74B78C) is listed in
the unit header. Names: class and method names are IDR's; field names are invented (they do not reach the image).

Anonymous TypeInfo: one number per class declaration, in declaration order: the eight collection classes `.1`..`.8`,
TXCastleWallCell `.9`, TXCastleWall `.10`, then the wall's `array of array of TXCastleWallCell`: `.11` = native
0x749054 (element type TXCastleWallCell) and `.12` = native 0x749080 (element type `.11`), measured in the compiled
image. The destructor's `:= nil` references `.12`; a compiled-typeinfo-tails batch then owns both (`.11` through the
element witness).

Companion unit: OSWVectorTypes (the XCliff revision's, unchanged) for TAffineVector.

Boundaries: the column count 0x74B05C and the row count 0x74B068 as dep_<VA> placeholders (targets.json);
TObject.Free and TObject.Destroy are the stock methods. Eliminated dependencies: round 94's view TX, its parent stub TP
and the explicit _DynArrayClear call with the TypeInfo cell variable. Remaining: the unit's other routines (their
rounds), the members of the item classes and of the wall cell. Behavior and source-edit tests: pending.
