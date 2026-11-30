unit GB0071D67C_OUT3;

interface

uses Classes;

type
  TXHeightMap = array of array of Single;
  TXTileMap = array of array of Byte;

  TXProject = class(TObject)
  end;

  TXGlobalParams = class(TObject)
  end;

  TXTerrainLocalParamsCollection = class(TObject)
  end;

  TXTerrainLocalParamsItem = class(TCollectionItem)
  private
    FName: string;
    FHillPointsDensity, FMaxHillsHeight, FHillsHeightFactor, FGlobalMixFactor, FLocalMixFactor, FOffsetRadius, FSmoothLevel: Single;
    FSmoothPasses: Integer;
    FSmoothFactor, FMinHeight, FMaxHeight, FCriticalPointsDist: Single;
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

  TAffineVectorList = class(TObject)
  end;

  TXClimaticZonesCollection = class(TObject)
  end;

  TXClimaticZoneParamsList = class(TObject)
  end;

  TXTileSmoothList = class(TObject)
  end;

  TXPatternCoverList = class(TObject)
  end;

  TXCastleGenerator = class(TObject)
  end;

  TIntegerList = class(TObject)
  end;

  TXMapGenerator = class(TObject)
  private
    FGlobalParams: TXGlobalParams;
    FLocalParams: TXTerrainLocalParamsCollection;
    FVectors: TAffineVectorList;
    FProject: TXProject;
    FSeed: Int64;
    F20, F24, F28: Integer;
    F2C: Boolean;
    F30, F34, F38, F3C: Integer;
    F40, F44: Single;
    FClimaticZones: TXClimaticZonesCollection;
    FClimaticZoneParams: TXClimaticZoneParamsList;
    FTileSmooth: TXTileSmoothList;
    FPatternCover: TXPatternCoverList;
    FPoints: TAffineVectorList;
    FCastleGenerator: TXCastleGenerator;
    F60: Integer;
    F68: Double;
    F70, F74, F78: Integer;
    FHeight1, FHeight2, FHeight3, FHeight4: TXHeightMap;
    FLocalMap: array of array of TXTerrainLocalParamsItem;
    FCurve1: array of Single;
    FCurve2: array of Single;
    FMap1, FMap2, FMap3: TXHeightMap;
    FTiles1, FTiles2: TXTileMap;
    FMap4: TXHeightMap;
    FMask1: array of array of Boolean;
    FMask2: array of array of Boolean;
    FMask3: array of array of Boolean;
    FList1, FList2: TIntegerList;
  public
    destructor Destroy; override;
  end;

implementation

destructor TXMapGenerator.Destroy;
begin
  SetLength(FLocalMap, 0, 0);
  SetLength(FHeight1, 0, 0);
  SetLength(FHeight2, 0, 0);
  SetLength(FHeight3, 0, 0);
  SetLength(FHeight4, 0, 0);
  SetLength(FMap1, 0, 0);
  SetLength(FMap2, 0, 0);
  SetLength(FMap3, 0, 0);
  SetLength(FTiles1, 0, 0);
  SetLength(FTiles2, 0, 0);
  SetLength(FMap4, 0, 0);
  SetLength(FMask1, 0, 0);
  SetLength(FMask2, 0, 0);
  SetLength(FMask3, 0, 0);
  FVectors.Destroy;
  FLocalParams.Destroy;
  FGlobalParams.Destroy;
  FClimaticZones.Destroy;
  FClimaticZoneParams.Destroy;
  FTileSmooth.Destroy;
  FPatternCover.Destroy;
  FPoints.Destroy;
  FCastleGenerator.Destroy;
  FList1.Destroy;
  FList2.Destroy;
end;

end.
