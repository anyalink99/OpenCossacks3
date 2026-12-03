# Real unit XPattern for one template body (source revision, no byte credit)

`XPattern.pas` declares the first four classes of the unit in their native VMT order, each with its complete field
layout and parent TObject (none has virtual methods): the pattern object record TXPatternObject (VMT 0x75425C, size
0x4C), the decal record TXPatternDecal (0x7542D4, 0x60), the water record TXPatternWater (0x75436C, 0x1C) and the
terrain stamp TXPattern (0x754544, 0x90). It implements one accepted body: TXPattern.sub_0075CF18 (0x75CF18, 82 B,
round 136), which frees the pattern's five grids and clears its loaded flag.

Field names are descriptive (the XML key names of the unit's readers where they exist); the types and offsets follow
routines of the unit itself (see the header comment of XPattern.pas): the XML readers 0x75463C, 0x7547CC, 0x754BB0
and 0x75C388 (accepted views TDecalPlacementProfileView, TNamedExtentProfileView and TTerrainStampProfileView), the
constructor 0x754CB0 (round 13), the grid loader 0x75CA34 (round 118), the stand routine 0x755F30 (round 100), the tile
setter 0x755664 (round 260), the list loaders 0x75CF6C/0x75CFB8/0x75D004 (round 16) and the InitTables. The owner at
0x04 is the unit's TXPatternCollection (declared after TXPattern natively): typed TObject (owner decision B2,
2026-12-02). The three grid element records have no TypeInfo (element type 2 nil in the native records); their names
are invented and do not reach the image (owner decision 2026-12-01).

Other units:
* `XSeasonType.pas`: the game's season enumeration (TypeInfo 0x57684C, unit XSeasonType), the type of NativeSeason
  at 0x84; only the type is declared.
* `OSWVectorTypes.pas`: `decomp/recovered/pascal/OSWVectorTypes.pas`, copied unchanged (TVector, TAffineVector).
* `OSWPersistentClasses.pas`: the declaration of class-metadata-witness-7 (META4), copied unchanged as in the
  XPath revision (owner decision V1), for TPersistentObjectList at 0x08/0x0C/0x10.

Anonymous TypeInfo: Delphi 7 numbers a unit's anonymous types in declaration order and every class declaration
takes one number before its fields (the record and the static arrays of the element types take none: unmanaged).
Hence TXPatternObject `.1`, TXPatternDecal `.2`, TXPatternWater `.3`, TXPattern `.4` and its five two-level dynamic
arrays, inner level first: FMask `.5`/`.6`, FHeights `.7`/`.8`, FTiles `.9`/`.10`, FCellHeights `.11`/`.12`, FCliffs
`.13`/`.14`, the native records 0x754390..0x7544D4 (unit XPattern). The compiled records match the native kind,
element size, varType, element type 2 and unit (dry build of this layer, 2026-12-03).

Eliminated dependency: the borrowed view `GB0075CF18.TX` of round 136 for this body. Remaining: the constructor,
the loaders, the stand and tile routines and the other routines of the unit stay in their template rounds with their
views; TXPatternCollection (`.15`, VMT 0x7545D4) and the Stand routine's local `array of array of Boolean` (`.17`/
`.18`) are not declared here. Behavior and source-edit tests: pending.
