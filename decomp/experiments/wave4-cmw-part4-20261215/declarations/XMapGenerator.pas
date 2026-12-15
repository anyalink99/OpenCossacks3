unit XMapGenerator;

interface

uses Classes, Wave4Part4Base;

type
  TOSWProgressMapGenPositionChange = procedure(Sender: TObject) of object;
  TXHeightMap = array of array of Single;
  TXTileMap = array of array of Byte;

  TXMapGenerator = class(TObject)
  public
    FGlobalParams: TObject;
    FTerrainParamsCollection: TObject;
    Points: TObject;
    FProject: TObject;
    Seed: Int64;
    Width: Integer;
    Height: Integer;
    MapScale: Integer;
    UseBorders: Boolean;
    LowestElevation: Single;
    OffsetY: Integer;
    RegionIndex: Integer;
    TargetPatternCount: Integer;
    StepX: Single;
    StepY: Single;
    FClimaticZonesCollection: TObject;
    ClimaticZoneParams: TObject;
    TileSmoothing: TObject;
    PatternCovers: TObject;
    FCastlePositions: TObject;
    Castles: TObject;
    ProgressPercent: Integer;
    FOnProgress: TOSWProgressMapGenPositionChange;
    FPatternPlayer: TObject;
    FCastlePlayer: TObject;
    FCastlePatternsPlayer: TObject;
    BaseHeight: TXHeightMap;
    HillsHeight: TXHeightMap;
    WaterMap: TXHeightMap;
    SedimentMap: TXHeightMap;
    TerrainCells: array of array of TObject;
    ZoneMinHeight: array of Single;
    ZoneMaxHeight: array of Single;
    Elevation: TXHeightMap;
    Hills: TXHeightMap;
    Noise: TXHeightMap;
    SurfaceTiles: TXTileMap;
    CliffTiles: TXTileMap;
    TileWeights: TXHeightMap;
    PlacementAllowed: array of array of Boolean;
    PatternMask: array of array of Boolean;
    CastleMask: array of array of Boolean;
    CastleIndices: TObject;
    PatternIndices: TObject;
  end;

implementation

end.
