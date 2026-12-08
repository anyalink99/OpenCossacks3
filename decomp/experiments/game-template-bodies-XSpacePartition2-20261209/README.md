# Source revision v2 of XSpacePartition-20261204: descriptive role names (wave 14 CLS22)

No byte credit. The accepted row 0x8214D8 (TXSpacePartition.BuildSectors, 239 B) of the published revision layer
[game-template-bodies-XSpacePartition-20261204](../game-template-bodies-XSpacePartition-20261204/README.md) moves
unchanged into this layer (the v1 layer is fully retired). The sources are v1's with one change: the placeholder-shaped
field names (TXSpaceSector FFlag28/29, FValue34; TXSpacePartition FValueA0, FListC0, FAxis148..14E,
FValue150/154/194/198/1BC/1D0/1D4, FList158/190/1B4/1C0/1D8/1DC, FFlag160/19C, FOnEvent168/170/180, FPool1A0/1A4/1AC,
FShaderPool1A8/1B0, FItem1C4/1C8/1CC) get descriptive role names (coordinator decisions 2026-12-08 Q-ANON17-W60 option 1
and 01:56 (1): "identifier not evidenced; role from code"; each new name carries that comment and the code that shows
its role; the three method pointers without a call site are FUnknownEvent<OFF>, "role not evidenced"). No layout,
type, declaration-order or statement change; the compiled bytes are those of v1 (BuildSectors' four stores use the
new names). The builder and verify.py are v1's with the names changed.

Purpose: the class witness routes refuse placeholder-shaped member names (natural()); with role names the layer's
complete layouts of TXSpaceSector and TXSpacePartition can serve as accepted-layer witnesses (L1). Names are listed for
the post-100% naturalness audit. Behavior and source-edit tests: pending.
