unit XPattern;
{$I oc3.inc}
{ Source revision of GB0075CF18 (game-template-bodies-136-20261123): the real unit XPattern (IDR _Unit267) with its
  first four classes in their native VMT order: TXPatternObject (VMT 0x75425C, size 0x4C), TXPatternDecal (0x7542D4,
  0x60), TXPatternWater (0x75436C, 0x1C) and TXPattern (0x754544, 0x90), all four with parent TObject and without
  virtual methods. Delphi 7 numbers a unit's anonymous types in declaration order and every class declaration takes
  one number before its fields: the three data-holder classes are `.1`..`.3`, TXPattern `.4`, and its five
  two-level dynamic arrays (inner level first) are `.5`/`.6` .. `.13`/`.14`, the native records 0x754390..0x7544D4
  (unit XPattern). TXPatternCollection (`.15`, VMT 0x7545D4) follows TXPattern natively and is not needed here.

  Layouts (every offset is read or written by a routine of the class's own unit, mostly of the class itself):
  * TXPatternObject: the XML reader 0x75463C (round 76) reads RaceName/BaseName into 4/8 and four 4-component
    vectors Position/Direction/Up/Scaling into 0x0C/0x1C/0x2C/0x3C (the vector reader 0x896CD4 is called with
    count 4); InitTable 0x75425C: AnsiStrings at 4 and 8.
  * TXPatternDecal: the XML reader 0x7547CC (accepted view TDecalPlacementProfileView.LoadFromValues,
    scene-resource-parameters-62) names every field 0x04..0x5C; InitTable 0x7542D4: AnsiStrings at 0x48..0x5C.
  * TXPatternWater: the XML reader 0x754BB0 (accepted view TNamedExtentProfileView.LoadFromValues,
    scene-profile-readers-64): Name 4, Width 8, Height 0x0C, Position 0x10; InitTable 0x75436C: AnsiString at 4.
  * TXPattern: the constructor 0x754CB0 (round 13: the three TPersistentObjectList objects 8/0x0C/0x10 created
    through the class's self pointer 0x89D1DC and every flag/scale default), the XML reader 0x75C388 (accepted view
    TTerrainStampProfileView.LoadFromValues: the key names of 0x14..0x88), the grid loader 0x75CA34 (round 118:
    width/height 0x1C/0x20 and the five grids with their element sizes 1, 4 (one more row and column), 24, 16, 13;
    0x38 is set when the 13-byte cliff grid is present; 0x89 marks the grids loaded), the stand routine 0x755F30
    (round 100), the tile setter 0x755664 (round 260: the Boolean 0x83 guards the season 0x84), the loaders
    0x75CF6C/0x75CFB8/0x75D004 (round 16: 0x8A..0x8C mark the object, decal and water lists loaded; each asks the
    owner at 4 to load them) and this routine (0x75CF18: frees the five grids and clears 0x89). The owner at 4 is
    the unit's TXPatternCollection (0x75D340 is its method), declared after TXPattern natively; it is typed TObject
    here (owner decision B2, 2026-12-02). NativeSeason at 0x84 is XSeasonType.TXSeasonType (TypeInfo 0x57684C).
  The grid element records have no TypeInfo (element type 2 nil in the native records): their names are invented
  and do not reach the image (owner decision 2026-12-01). The tile cell matches the 24-byte loader record (four
  tile bytes, a variant byte, a colour vector at 8: 0x75CA34 fills 0..4 from the file and copies a default colour
  to 8); the 16-byte cell is a 2x2 height quad (rotated by 0x755D1C); the 13-byte cliff cell (rotated by 0x755C6C)
  holds 2x2 corner and edge bytes and five more bytes. }

interface

uses
  OSWPersistentClasses, OSWVectorTypes, XSeasonType, OSWScene, XWorld;

type
  TXPatternTileCell = record
    Tiles: array[0..1, 0..1] of Byte;
    Variant: Byte;
    Color: TVector;
  end;

  TXPatternHeightCell = array[0..1, 0..1] of Single;

  TXPatternCliffCell = packed record
    Corners: array[0..1, 0..1] of Byte;
    Edges: array[0..1, 0..1] of Byte;
    Tail: array[0..4] of Byte;
  end;

  TXPatternObject = class(TObject)
    FRaceName: AnsiString;                        { 04 }
    FBaseName: AnsiString;                        { 08 }
    FPosition: TVector;                           { 0C }
    FDirection: TVector;                          { 1C }
    FUp: TVector;                                 { 2C }
    FScaling: TVector;                            { 3C }
  end;

  TXPatternDecal = class(TObject)
    FWidth: Single;                               { 04 }
    FHeight: Single;                              { 08 }
    FPosition: TAffineVector;                     { 0C }
    FTexOffset: TAffineVector;                    { 18 }
    FScaleFactor: TAffineVector;                  { 24 }
    FTexScale: TAffineVector;                     { 30 }
    FTexRollAngle: Single;                        { 3C }
    FEpsilon: Single;                             { 40 }
    FTexRotateEnable: Boolean;                    { 44 }
    FTexScaleEnable: Boolean;                     { 45 }
    FTexOffsetEnable: Boolean;                    { 46 }
    FTexOffsetByRotate: Boolean;                  { 47 }
    FLibMaterialName: AnsiString;                 { 48 }
    FName: AnsiString;                            { 4C }
    FSummerLibMaterialName: AnsiString;           { 50 }
    FAutumnLibMaterialName: AnsiString;           { 54 }
    FWinterLibMaterialName: AnsiString;           { 58 }
    FSpringLibMaterialName: AnsiString;           { 5C }
  end;

  TXPatternWater = class(TObject)
    FName: AnsiString;                            { 04 }
    FWidth: Single;                               { 08 }
    FHeight: Single;                              { 0C }
    FPosition: TAffineVector;                     { 10 }
  end;

  TXPattern = class(TObject)
    FOwner: TObject;                              { 04 }
    FObjects: TPersistentObjectList;              { 08 }
    FDecals: TPersistentObjectList;               { 0C }
    FWaters: TPersistentObjectList;               { 10 }
    FName: AnsiString;                            { 14 }
    FTilesStand: Boolean;                         { 18 }
    FGameObjectsStand: Boolean;                   { 19 }
    FDecalsStand: Boolean;                        { 1A }
    FWidth: Integer;                              { 1C }
    FHeight: Integer;                             { 20 }
    FMask: array of array of Boolean;             { 24 }
    FHeights: array of array of Single;           { 28 }
    FTiles: array of array of TXPatternTileCell;  { 2C }
    FCellHeights: array of array of TXPatternHeightCell; { 30 }
    FCliffs: array of array of TXPatternCliffCell; { 34 }
    FHasCliffs: Boolean;                          { 38 }
    FHeightFieldStand: Boolean;                   { 39 }
    FHeightFieldReplace: Boolean;                 { 3A }
    FHeightFieldReplaceForWater: Boolean;         { 3B }
    FHeightFieldUseRndScale: Boolean;             { 3C }
    FHeightFieldMinScale: Single;                 { 40 }
    FHeightFieldMaxScale: Single;                 { 44 }
    FHeightFieldScale: Single;                    { 48 }
    FHeightFieldSmooth: Boolean;                  { 4C }
    FHeightFieldSmoothRadius: Integer;            { 50 }
    FHeightFieldSmoothFactor: Integer;            { 54 }
    FHeightFieldSmoothOffset: Integer;            { 58 }
    FHeightFieldMin: Single;                      { 5C }
    FHeightFieldMax: Single;                      { 60 }
    FHeightFieldOffset: Single;                   { 64 }
    FTerrainScale: Single;                        { 68 }
    FObjectsScale: Single;                        { 6C }
    FRotationAngle: Single;                       { 70 }
    FOffsetX: Single;                             { 74 }
    FOffsetZ: Single;                             { 78 }
    FObjectsOffset: Boolean;                      { 7C }
    FObjectsHeightOffset: Boolean;                { 7D }
    FIgnoreMatrix: Boolean;                       { 7E }
    FObjAutoOffset: Boolean;                      { 7F }
    FPatternMaskStand: Boolean;                   { 80 }
    FPatternMaskReverceStand: Boolean;            { 81 }
    FCollisionStand: Boolean;                     { 82 }
    FSeasonStand: Boolean;                        { 83 }
    FNativeSeason: TXSeasonType;                  { 84 }
    FSummer: Boolean;                             { 85 }
    FAutumn: Boolean;                             { 86 }
    FWinter: Boolean;                             { 87 }
    FSpring: Boolean;                             { 88 }
    FLoaded: Boolean;                             { 89 }
    FObjectsLoaded: Boolean;                      { 8A }
    FDecalsLoaded: Boolean;                       { 8B }
    FWatersLoaded: Boolean;                       { 8C }
  end;

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): detached TypeInfo unit. }
  TXPatternCollection = class(TObject)
  private
    FPatterns: TPersistentObjectList; { 04 }
    FField0603: TOSWBaseSceneObject; { 08 }
    FSpacePartition: TObject; { 0C }
    FTerrain: TOSWCameraInvariantObject; { 10 }
    FWorld: TXWorld; { 14 }
    FMap: TObject; { 18 }
    FTileSeasonLibrary: TObject; { 1C }
    FFileName: String; { 20 }
    FRootDir: String; { 24 }
    FRootExt: String; { 28 }
  end;



implementation

end.
