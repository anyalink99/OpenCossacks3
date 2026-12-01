unit XMapCover;

{ Classes of the native unit XMapCover (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes;

type
  TXAngleTileZonesCollection = class(TCollection);
  TXHeightTileZonesCollection = class(TCollection);
  TXTileCoverCollection = class(TCollection);

type
  TXTerrainLocalParamsItem = class(TCollectionItem)
  private
    FName: String;
    FHillPointsDensity: Single;
    FMaxHillsHeight: Single;
    FHillsHeightFactor: Single;
    FGlobalMixFactor: Single;
    FLocalMixFactor: Single;
    FOffsetRadius: Single;
    FSmoothLevel: Single;
    FSmoothPasses: Integer;
    FSmoothFactor: Single;
    FMinHeight: Single;
    FMaxHeight: Single;
    FCriticalPointsDist: Single;
  published
    property Name: String read FName write FName;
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
    FOwner: TObject;
  published
    property Owner: TObject read FOwner write FOwner;
  end;

  TXHeightTileZoneItem = class(TCollectionItem)
  private
    FName: String;
    FMinHeight: Single;
    FMaxHeight: Single;
    FTileCovers: TXTileCoverCollection;
  published
    property Name: String read FName write FName;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property TileCovers: TXTileCoverCollection read FTileCovers write FTileCovers;
  end;

implementation

end.
