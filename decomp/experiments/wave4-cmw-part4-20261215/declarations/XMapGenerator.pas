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
    Member1054: Integer;
    Member1240: Boolean;
    Member1053: Single;
    OffsetY: Integer;
    Member1126: Integer;
    Member1208: Integer;
    StepX: Single;
    StepY: Single;
    FClimaticZonesCollection: TObject;
    Member0052: TObject;
    Member1219: TObject;
    PatternCovers: TObject;
    FCastlePositions: TObject;
    Castles: TObject;
    Member1113: Integer;
    FOnProgress: TOSWProgressMapGenPositionChange;
    FPatternPlayer: TObject;
    FCastlePlayer: TObject;
    FCastlePatternsPlayer: TObject;
    BaseHeight: TXHeightMap;
    Member1039: TXHeightMap;
    Member1266: TXHeightMap;
    Member1165: TXHeightMap;
    Member1211: array of array of TObject;
    Member1277: array of Single;
    Member1276: array of Single;
    Elevation: TXHeightMap;
    Hills: TXHeightMap;
    Noise: TXHeightMap;
    Member1205: TXTileMap;
    Member0051: TXTileMap;
    Member1220: TXHeightMap;
    Member1101: array of array of Boolean;
    PatternMask: array of array of Boolean;
    Member0044: array of array of Boolean;
    Member0043: TObject;
    Member1100: TObject;
  end;

implementation

end.
