unit XMapCover;

{ Source revision v2 of XMapCover (wave 13, ANONL): the constructors of the tile cover collection and of the angle
  tile zone collection in the real unit XMapCover. Both are accepted template bodies of round 8
  (game-template-bodies-8-20261123): TXTileCoverCollection.Create (0x72FB90, 59 B, GB0072FB90.TV0072FB90.Create) and
  TXAngleTileZonesCollection.Create (0x730054, 59 B, GB00730054.TV00730054.Create). Each passes its item class to
  TCollection.Create (`mov ecx, [VMT - 76]` of TXTileCoverItem 0x72E358 / TXAngleTileZoneItem 0x72E724; no other
  parameter, no other statement).

  The unit's first eight types in their native order (VMTs and TypeInfo records of the unit's RTTI region
  0x72DF14..0x72E8D0): TXTerrainLocalParamsItem (VMT 0x72DF60), TXTerrainLocalParamsCollection (0x72E230), the record
  TXTileCover (TypeInfo 0x72E2D8), TXTileCoverItem (0x72E358), TXTileCoverCollection (0x72E438), TXHeightTileZoneItem
  (0x72E4F8), TXHeightTileZonesCollection (0x72E648) and TXAngleTileZoneItem (0x72E724). Delphi 7 numbers a unit's
  anonymous types in declaration order and every class declaration takes one number before its fields:
  TXTerrainLocalParamsItem `.1`, TXTerrainLocalParamsCollection `.2` (the named record takes none), TXTileCoverItem
  `.3` and its cover array `.4` (tkArray 0x72E2FC: 32 B, 4 elements of TXTileCover), TXTileCoverCollection `.5`,
  TXHeightTileZoneItem `.6`, TXHeightTileZonesCollection `.7`, TXAngleTileZoneItem `.8` and its cover array `.9`
  (tkArray 0x72E6C8). The two item classes' InitTables name `.4` (0x72E378, offset 0x10) and `.9` (0x72E744, offset
  0x18); the constructors link the item classes, so this layer's compile emits both arrays.

  Layouts (complete; published properties as the native class TypeInfo records them, all reading and writing their
  fields directly): TXTerrainLocalParamsItem and the collection's owner as in revision v1
  (game-template-bodies-XMapCover-20261202; its Notify stays there and is not declared here). TXTileCover (size 8,
  managed field string at 4): the item constructor 0x72FA68 sets Index to -1 and clears Name for each of the four
  covers, the loader 0x72FACC stores each cover's name string at 0x14 + 8 * i. TXTileCoverItem (0x30): Frequency
  0C (published), the covers 10..30. TXHeightTileZoneItem (0x1C): Name 0C, MinHeight 10, MaxHeight 14, TileCovers 18
  (published). TXAngleTileZoneItem (0x38): MinAngle 0C, MaxAngle 10, Probability 14 (published), the covers 18..38.
  The collections add no field to TCollection (InstanceSize 0x18). The record's field names and the cover arrays'
  names are invented (they do not reach the image); the index range 0..3 is width-true (the native loops index the
  covers with a one-byte counter). TXHeightTileZonesCollection is a type stub (owner decision Q-META6-1 A). }

interface

uses
  Classes;

type
  TXTerrainLocalParamsItem = class(TCollectionItem)
  private
    FName: string;                            { 0C }
    FHillPointsDensity: Single;               { 10 }
    FMaxHillsHeight: Single;                  { 14 }
    FHillsHeightFactor: Single;               { 18 }
    FGlobalMixFactor: Single;                 { 1C }
    FLocalMixFactor: Single;                  { 20 }
    FOffsetRadius: Single;                    { 24 }
    FSmoothLevel: Single;                     { 28 }
    FSmoothPasses: Integer;                   { 2C }
    FSmoothFactor: Single;                    { 30 }
    FMinHeight: Single;                       { 34 }
    FMaxHeight: Single;                       { 38 }
    FCriticalPointsDist: Single;              { 3C }
  published
    property Name: string read FName write FName;
    property HillPointsDensity: Single read FHillPointsDensity write FHillPointsDensity;
    property MaxHillsHeight: Single read FMaxHillsHeight write FMaxHillsHeight;
    property HillsHeightFactor: Single read FHillsHeightFactor write FHillsHeightFactor;
    property GlobalMixFactor: Single read FGlobalMixFactor write FGlobalMixFactor;
    property LocalMixFactor: Single read FLocalMixFactor write FLocalMixFactor;
    property OffsetRadius: Single read FOffsetRadius write FOffsetRadius;
    property SmoothLevel: Single read FSmoothLevel write FSmoothLevel;
    property SmoothPasses: Integer read FSmoothPasses write FSmoothPasses;
    property SmoothFactor: Single read FSmoothFactor write FSmoothFactor;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property CriticalPointsDist: Single read FCriticalPointsDist write FCriticalPointsDist;
  end;

  TXTerrainLocalParamsCollection = class(TCollection)
  private
    FOwner: TObject;                          { 18 }
  end;

  TXTileCover = record
    Index: Integer;                           { 00 }
    Name: string;                             { 04 }
  end;

  TXTileCoverItem = class(TCollectionItem)
  private
    FFrequency: Single;                       { 0C }
    FCovers: array[0..3] of TXTileCover;      { 10 }
  published
    property Frequency: Single read FFrequency write FFrequency;
  end;

  TXTileCoverCollection = class(TCollection)
  public
    constructor Create;
  end;

  TXHeightTileZoneItem = class(TCollectionItem)
  private
    FName: string;                            { 0C }
    FMinHeight: Single;                       { 10 }
    FMaxHeight: Single;                       { 14 }
    FTileCovers: TXTileCoverCollection;       { 18 }
  published
    property Name: string read FName write FName;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property TileCovers: TXTileCoverCollection read FTileCovers write FTileCovers;
  end;

  TXHeightTileZonesCollection = class(TCollection)
  end;

  TXAngleTileZoneItem = class(TCollectionItem)
  private
    FMinAngle: Single;                        { 0C }
    FMaxAngle: Single;                        { 10 }
    FProbability: Single;                     { 14 }
    FCovers: array[0..3] of TXTileCover;      { 18 }
  published
    property MinAngle: Single read FMinAngle write FMinAngle;
    property MaxAngle: Single read FMaxAngle write FMaxAngle;
    property Probability: Single read FProbability write FProbability;
  end;

  TXAngleTileZonesCollection = class(TCollection)
  public
    constructor Create;
  end;

implementation

constructor TXTileCoverCollection.Create;
begin
  inherited Create(TXTileCoverItem);
end;

constructor TXAngleTileZonesCollection.Create;
begin
  inherited Create(TXAngleTileZoneItem);
end;

end.
