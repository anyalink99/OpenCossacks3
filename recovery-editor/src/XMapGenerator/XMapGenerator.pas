unit XMapGenerator;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorLists, OSWSerializer, OSWTexture, XPlayer, XTerrain, XPattern, XDecalSet, XPatternFreqs,
  XCastleGenerator, XMapCover, XTileSmooth, OSWVectorTypes;

type
  TXGlobalParams = class;
  TXMapGenerator = class;
  TXHeightMap = array of array of Byte;

  { InstanceSize 100 }
  TXGlobalParams = class(TObject)
  public
    FParent: TObject; // +4
    FSize: Integer; // +8
    FStartRange: Single; // +C
    FSharpness: Single; // +10
    FTileChangeFactor: Single; // +14
    FFrequencyFactor: Single; // +18
    FCellsResolution: Integer; // +1C
    FFailStandCount: Integer; // +20
    FDefaultMapSize: Integer; // +24
    FTileSmoothPasses: Integer; // +28
    FTileSmoothListFileName: string; // +2C
    FCastlesFileName: string; // +30
    FPatternPlayerName: string; // +34
    FPatternPlayerRace: string; // +38
    FCastlePlayerName: string; // +3C
    FCastlePlayerRace: string; // +40
    FCastlePatternsPlayerName: string; // +44
    FCastlePatternsPlayerRace: string; // +48
    FIsAddCastles: Boolean; // +4C
    FCastlePlateauFactor: Single; // +50
    FCastleTypeName: string; // +54
    FAllCellsResolution: Integer; // +58
    FMinCellIndex: Integer; // +5C
    FMaxCellIndex: Integer; // +60
    destructor Destroy; override; // @00885C2C
    constructor Create; // @00885B58
    procedure LoadFromFile(FileName: string); // @00885C54
    procedure LoadFromStream(Stream: TStream); // @00885CEC
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    procedure SaveToFile(const FileName: string);
    procedure SaveToStream(Stream: TStream);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property AllCellsResolution: Integer read FAllCellsResolution write FAllCellsResolution; // ?
    property CastlePatternsPlayerName: string read FCastlePatternsPlayerName write FCastlePatternsPlayerName; // ?
    property CastlePatternsPlayerRace: string read FCastlePatternsPlayerRace write FCastlePatternsPlayerRace; // ?
    property CastlePlateauFactor: Single read FCastlePlateauFactor write FCastlePlateauFactor; // ?
    property CastlePlayerName: string read FCastlePlayerName write FCastlePlayerName; // ?
    property CastlePlayerRace: string read FCastlePlayerRace write FCastlePlayerRace; // ?
    property CastlesFileName: string read FCastlesFileName write FCastlesFileName; // ?
    property CastleTypeName: string read FCastleTypeName write FCastleTypeName; // ?
    property CellsResolution: Integer read FCellsResolution write FCellsResolution; // ?
    property DefaultMapSize: Integer read FDefaultMapSize write FDefaultMapSize; // ?
    property FailStandCount: Integer read FFailStandCount write FFailStandCount; // ?
    property FField1C: Integer read FCellsResolution write FCellsResolution;
    property FField34: string read FPatternPlayerName write FPatternPlayerName;
    property FField38: string read FPatternPlayerRace write FPatternPlayerRace;
    property FField4C: Boolean read FIsAddCastles write FIsAddCastles;
    property FrequencyFactor: Single read FFrequencyFactor write FFrequencyFactor; // ?
    property IsAddCastles: Boolean read FIsAddCastles write FIsAddCastles; // ?
    property MaxCellIndex: Integer read FMaxCellIndex write FMaxCellIndex; // ?
    property MinCellIndex: Integer read FMinCellIndex write FMinCellIndex; // ?
    property Parent: TObject read FParent write FParent; // ?
    property PatternPlayerName: string read FPatternPlayerName write FPatternPlayerName; // ?
    property PatternPlayerRace: string read FPatternPlayerRace write FPatternPlayerRace; // ?
    property Sharpness: Single read FSharpness write FSharpness; // ?
    property Size: Integer read FSize write FSize; // ?
    property StartRange: Single read FStartRange write FStartRange; // ?
    property TileChangeFactor: Single read FTileChangeFactor write FTileChangeFactor; // ?
    property TileSmoothListFileName: string read FTileSmoothListFileName write FTileSmoothListFileName; // ?
    property TileSmoothPasses: Integer read FTileSmoothPasses write FTileSmoothPasses; // ?
  end;

  { InstanceSize 196 }
  TXMapGenerator = class(TObject)
  public
    FGlobalParams: TXGlobalParams; // +4
    FLocalParams: TXTerrainLocalParamsCollection; // +8
    FVectors: TAffineVectorList; // +C
    FProject: TComponent; // +10
    FSeed: Int64; // +18
    FWidth: Integer; // +20
    FHeight: Integer; // +24
    FBorder: Integer; // +28
    FHasBorders: Boolean; // +2C
    FMinHeight: Single; // +30
    FMapCount: Integer; // +34
    FBorderCount: Integer; // +38
    FTotalCount: Integer; // +3C
    FMapFactor: Single; // +40
    FBorderFactor: Single; // +44
    FMapCoverCollection: TXClimaticZonesCollection; // +48
    FClimaticZoneParams: TXClimaticZoneParamsList; // +4C
    FTileSmooth: TXTileSmoothList; // +50
    FPatternCover: TXPatternCoverList; // +54
    FPoints: TAffineVectorList; // +58
    FCastleGenerator: TXCastleGenerator; // +5C
    FProgress: Integer; // +60
    FOnProgress: TNotifyEvent; // +68
    FPatternPlayer: TXPlayer; // +70
    FCastlePlayer: TXPlayer; // +74
    FCastlePatternsPlayer: TXPlayer; // +78
    FHeight1: TXHeightMap; // +7C
    FHeight2: TXHeightMap; // +80
    FHeight3: TXHeightMap; // +84
    FHeight4: TXHeightMap; // +88
    FLocalMap: Pointer; // +8C
    FField0090: array of Single; // +90
    FField0094: array of Single; // +94
    FMap1: TXHeightMap; // +98
    FMap2: TXHeightMap; // +9C
    FMap3: TXHeightMap; // +A0
    FTiles1: TXTileMap; // +A4
    FTiles2: TXTileMap; // +A8
    FMap4: TXHeightMap; // +AC
    FMask1: Pointer; // +B0
    FMask2: Pointer; // +B4
    FMask3: Pointer; // +B8
    FList1: TIntegerList; // +BC
    FList2: TIntegerList; // +C0
    destructor Destroy; override; // @00886870
    constructor Create; // @008864F0
    function GetTerrain: TXTerrain; // @00886A90
    procedure SetProject(Value: TObject); // @00886AA4
    function GetDecalSetManager: TXDecalSetManager; // @00886AB4
    procedure FillZeros(const AHeightMap: TXHeightMap); overload; // @00886AC8
    procedure FillZeros(const ATileMap: TXTileMap); overload; // @00886B04
    procedure ResetPatternMaps; // @00886B40
    procedure InitializeArrays; // @00886C18
    procedure InitializeAllCellsInfo; // @00886EB8
    procedure CheckMapSizeAndBorders; // @00886F18
    procedure Initialize; // @00887078
    procedure Prepare; // @008870B4
    procedure UnPrepare; // @00887260
    procedure GetAllCellsIndices(Index, Index2: Integer; var OX, OY: Integer); // @008873F4
    procedure CopyAllCellsInfoToCellsInfo(Index, Index2: Integer);
    procedure ChooseHillPoints(Index, Index2: Integer); // @0088762C
    procedure GenerateHills(Index, Index2: Integer); // @00887B24
    procedure GenerateHeightMap; // @00887C50
    procedure CombineHeightMapWithHills(Index, Index2: Integer); // @00888008
    procedure NormalizeLocalHeightMap(const Map: TXHeightMap; Index, Index2: Integer); // @00888134
    procedure NormalizeHeightMap(const AHeightMap: TXHeightMap; Value, Value2: Single);
    procedure NormalizeHillSinCells;
    procedure NormalizeHillsOnMap(Index, Index2: Integer); // @00888614
    procedure MakeThermaLERosiOn(const Map: TXHeightMap; Index, Index2: Integer); // @00888B5C
    procedure MakeUpGradEDErosiOn(const AHeightMap: TXHeightMap);
    procedure AddNewWater(Value: Single);
    procedure DisSolveMaterial(Value: Single);
    procedure WaterAndSedimentTransPortATIOn;
    procedure OptimizedWaterAndSedimentTransPortATIOn;
    procedure BEtTerOptimizedWaterAndSedimentTransPortATIOn;
    procedure WaterEvaporation(Value: Single);
    procedure DEPositionOfSediment(Value: Single);
    procedure MakehydrauliCErosiOn(const AHeightMap: TXHeightMap);
    procedure MakeOptimizedhydrauliCErosiOn(const AHeightMap: TXHeightMap);
    procedure GenerateOffsetMap(Index, Index2: Integer); // @00888ED4
    procedure ImplementOffsetMap(const Map: TXHeightMap; Index, Index2: Integer); // @00888FB8
    procedure SaveHeightMapToCanvas(AValue: TCanvas);
    procedure SaveHeightMapToBitmap(AValue: TBitmap);
    procedure SaveHeightMapToBMPFile(const S: string);
    procedure CopyHeightMapToTerrainWithBorders;
    procedure CopyHeightMapToTerrainWithoutBorders;
    procedure CopyHeightMapToltBorder;
    procedure CopyHeightMapTomtBorder;
    procedure CopyHeightMapTortBorder;
    procedure CopyHeightMapTolmBorder;
    procedure CopyHeightMapTormBorder;
    procedure CopyHeightMapTolBBOrder;
    procedure CopyHeightMapTomBBOrder;
    procedure CopyHeightMapTorBBOrder;
    procedure CopyHeightMapToFinalHeightMap; // @00889204
    procedure CopyFinalHeightMapToTerrain; // @00889248
    procedure CopyTileMapToTerrain; // @008895D8
    procedure CopyTerrainToTileMap; // @00889F94
    procedure FindMinHeight(Index, Index2: Integer); // @0088A3CC
    procedure OffsetHeightMapToMinHeight(Index, Index2: Integer); // @0088A424
    procedure GenerateAngleMap; // @0088A428
    procedure GenerateCellsInfo; // @0088A7E0
    procedure GenerateMap(Index, Index2: Integer); // @0088A9F4
    procedure GenerateMapWithBorders(S: string; Value: Boolean); // @0088AA44
    procedure GenerateTileMap(const Map: TXTileMap; BS: Integer); // @0088ADCC
    procedure GenerateTileMapByroughMap(const Dst, Src: TXTileMap; Index, Limit: Integer; Factor: Single); // @0088B1DC
    procedure GenerateAngleTiles; // @0088B6B0
    procedure SmoothTiles; // @0088B804
    procedure CopyTileMapToroughTileMap; // @0088B864
    procedure CombineTileMaps(Value: Single);
    function AreaAngleInRange(X1, X2, Y1, Y2: Integer; Value, Value2: Single): Boolean; // @0088B8BC
    function CheckPatternIntersect(Index, Index2: Integer; Pattern: TXPattern; Castle: Boolean; Angle: Single): Boolean; // @0088B9E0
    procedure FillPatternMaps(Index, Index2: Integer; Pattern: TXPattern; Castle: Boolean; Angle: Single); // @0088BBA0
    function IsMapCoords(Index, Index2: Integer): Boolean; // @0088BD3C
    function IsMapCell(Index, Index2: Integer): Boolean; // @0088BE50
    function RightCellForPattern(Cover: TXPatternCover; Index, Index2: Integer): Boolean; // @0088BEF8
    function PatternDeltaHeightExCEED(Row, Col: Integer; Cover: TXPatternCover): Boolean; // @0088C3AC
    function GetMinHeightInArea(MinRow, MaxRow, MinCol, MaxCol: Integer): Single; // @0088C5AC
    procedure PutPatternsFromList(List: TXPatternCoverList); // @0088C93C
    procedure PutPatternsOnMap; // @0088D03C
    procedure SetLightPattern; // @0088D990
    procedure AddPatternMapValue(Value, Value2: Single); // @0088DA90
    function GetAllPatternMapValue(Index, Index2: Integer): Boolean;
    procedure AddPatternMapLine(Value, X0, Z0, X1: Single; Z1: Integer); // @0088DBA0
    function GetImageColorByTerrainCoords(AValue: TBitmap; Index, Index2: Integer): Integer; // @0088E03C
    function GetRandomPattern(APatternFreqs: TXPatternFreqs): TXPattern; // @0088E124
    procedure AddCastlePatterns; // @0088E1E0
    procedure AddCastleRoads; // @0088E6A0
    procedure AddCastlePatternMap; // @0088EC5C
    procedure PutCastlePatternPlateau; // @0088EE54
    procedure JustifyTowerPositions; // @0088F11C
    procedure GetTowerRaycastPositions; // @0088F2FC
    procedure ModifyTerrainUnderTowers; // @0088F3A4
    procedure AddWallsPatternMap; // @0088F40C
    procedure AddGatesPatternMap; // @0088F504
    procedure AddCastles; // @0088F67C
    procedure SmoothTerrain(PX, PY, Index: Integer; Value: Single); // @0088FCDC
    procedure SetHeightInRadius(Value, Value2, Value3, Value4: Single); overload; // @0088FF20
    procedure SetHeightInRadius(Value, Value2, Value3: Single); overload; // @008900F8
    procedure SetWallHeightInRadius(Index, Index2: Integer; Value, Value2: Single); // @008901EC
    procedure SetSmoothInRadius(Value, Value2, Value3: Single; Value4: Boolean); // @008904B8
    procedure ModifyCastleTerrain; // @008906F8
    procedure LoadData; // @008913A0
    procedure RenderPatternMap(const AValue: TRenderContextInfo);
    function Random: Single; overload; // @008913B0
    function Random(Index: Integer): Integer; overload; // @008913F4
    function FRandom(Value: Single): Single; // @0089141C
    property Terrain: TXTerrain read GetTerrain; // ?
    property DecalSetManager: TXDecalSetManager read GetDecalSetManager; // ?
    property RandomPattern[APatternFreqs: TXPatternFreqs]: TXPattern read GetRandomPattern; // ?
    property Border: Integer read FBorder write FBorder; // ?
    property BorderCount: Integer read FBorderCount write FBorderCount; // ?
    property BorderFactor: Single read FBorderFactor write FBorderFactor; // ?
    property CastleGenerator: TXCastleGenerator read FCastleGenerator write FCastleGenerator; // ?
    property CastlePatternsPlayer: TXPlayer read FCastlePatternsPlayer write FCastlePatternsPlayer; // ?
    property CastlePlayer: TXPlayer read FCastlePlayer write FCastlePlayer; // ?
    property ClimaticZoneParams: TXClimaticZoneParamsList read FClimaticZoneParams write FClimaticZoneParams; // ?
    property FField0008: TXTerrainLocalParamsCollection read FLocalParams write FLocalParams;
    property FField0048: TXClimaticZonesCollection read FMapCoverCollection write FMapCoverCollection;
    property FField04: TXGlobalParams read FGlobalParams write FGlobalParams;
    property FField18: Int64 read FSeed write FSeed;
    property FField48: TXClimaticZonesCollection read FMapCoverCollection write FMapCoverCollection;
    property FField5C: TXCastleGenerator read FCastleGenerator write FCastleGenerator;
    property Field18: Int64 read FSeed write FSeed;
    property Field4C: TXClimaticZoneParamsList read FClimaticZoneParams write FClimaticZoneParams;
    property GlobalParams: TXGlobalParams read FGlobalParams write FGlobalParams; // ?
    property HasBorders: Boolean read FHasBorders write FHasBorders; // ?
    property Height: Integer read FHeight write FHeight; // ?
    property Height1: TXHeightMap read FHeight1 write FHeight1; // ?
    property Height2: TXHeightMap read FHeight2 write FHeight2; // ?
    property Height3: TXHeightMap read FHeight3 write FHeight3; // ?
    property Height4: TXHeightMap read FHeight4 write FHeight4; // ?
    property List1: TIntegerList read FList1 write FList1; // ?
    property List2: TIntegerList read FList2 write FList2; // ?
    property LocalMap: Pointer read FLocalMap write FLocalMap; // ?
    property LocalParams: TXTerrainLocalParamsCollection read FLocalParams write FLocalParams; // ?
    property Map1: TXHeightMap read FMap1 write FMap1; // ?
    property Map2: TXHeightMap read FMap2 write FMap2; // ?
    property Map3: TXHeightMap read FMap3 write FMap3; // ?
    property Map4: TXHeightMap read FMap4 write FMap4; // ?
    property MapCount: Integer read FMapCount write FMapCount; // ?
    property MapCoverCollection: TXClimaticZonesCollection read FMapCoverCollection write FMapCoverCollection; // ?
    property MapFactor: Single read FMapFactor write FMapFactor; // ?
    property Mask1: Pointer read FMask1 write FMask1; // ?
    property Mask2: Pointer read FMask2 write FMask2; // ?
    property Mask3: Pointer read FMask3 write FMask3; // ?
    property MinHeight: Single read FMinHeight write FMinHeight; // ?
    property OnProgress: TNotifyEvent read FOnProgress write FOnProgress; // ?
    property CoverOfPattern: TXPatternCoverList read FPatternCover write FPatternCover; // ?
    property PatternPlayer: TXPlayer read FPatternPlayer write FPatternPlayer; // ?
    property Points: TAffineVectorList read FPoints write FPoints; // ?
    property Progress: Integer read FProgress write FProgress; // ?
    property Project: TComponent read FProject write FProject; // ?
    property Seed: Int64 read FSeed write FSeed; // ?
    property Tiles1: TXTileMap read FTiles1 write FTiles1; // ?
    property Tiles2: TXTileMap read FTiles2 write FTiles2; // ?
    property TileSmooth: TXTileSmoothList read FTileSmooth write FTileSmooth; // ?
    property TotalCount: Integer read FTotalCount write FTotalCount; // ?
    property Vectors: TAffineVectorList read FVectors write FVectors; // ?
    property Width: Integer read FWidth write FWidth; // ?
  end;


implementation

uses
  OSWApplicationFileIO;

destructor TXGlobalParams.Destroy; {@00885C2C}
begin
end;

constructor TXGlobalParams.Create; {@00885B58}
begin
end;

procedure TXGlobalParams.LoadFromFile(FileName: string); {@00885C54}
begin
end;

procedure TXGlobalParams.LoadFromStream(Stream: TStream); {@00885CEC}
begin
end;

procedure TXGlobalParams.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
end;

procedure TXGlobalParams.SaveToFile(const FileName: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXGlobalParams.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  Section := Parser.AddSection(nil, '', '', '');
  Section.WriteAsInteger('Size', FSize);
  Section.WriteAsSingle('Sharpness', FSharpness);
  Section.WriteAsSingle('TileChangeFactor', FTileChangeFactor);
  Section.WriteAsSingle('FrequencyFactor', FFrequencyFactor);
  Section.WriteAsInteger('CellsResolution', FCellsResolution);
  Section.WriteAsInteger('FailStandCount', FFailStandCount);
  Section.WriteAsInteger('DefaultMapSize', FDefaultMapSize);
  Section.WriteAsInteger('TileSmoothPasses', FTileSmoothPasses);
  Section.WriteAsString('TileSmoothListFileName', FTileSmoothListFileName);
  Section.WriteAsString('CastlesFileName', FCastlesFileName);
  Section.WriteAsString('PatternPlayerName', FPatternPlayerName);
  Section.WriteAsString('PatternPlayerRace', FPatternPlayerRace);
  Section.WriteAsString('CastlePlayerName', FCastlePlayerName);
  Section.WriteAsString('CastlePlayerRace', FCastlePlayerRace);
  Section.WriteAsString('CastlePatternsPlayerName', FCastlePatternsPlayerName);
  Section.WriteAsString('CastlePatternsPlayerRace', FCastlePatternsPlayerRace);
  Section.WriteAsBoolean('AddCastles', FIsAddCastles);
  Section.WriteAsSingle('CastlePlateauFactor', FCastlePlateauFactor);
  Section.WriteAsString('CastleType', FCastleTypeName);
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXGlobalParams.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
end;

destructor TXMapGenerator.Destroy; {@00886870}
begin
end;

constructor TXMapGenerator.Create; {@008864F0}
begin
end;

function TXMapGenerator.GetTerrain: TXTerrain; {@00886A90}
begin
end;

procedure TXMapGenerator.SetProject(Value: TObject); {@00886AA4}
begin
end;

function TXMapGenerator.GetDecalSetManager: TXDecalSetManager; {@00886AB4}
begin
end;

procedure TXMapGenerator.FillZeros(const AHeightMap: TXHeightMap); {@00886AC8}
begin
end;

procedure TXMapGenerator.FillZeros(const ATileMap: TXTileMap); {@00886B04}
begin
end;

procedure TXMapGenerator.ResetPatternMaps; {@00886B40}
begin
end;

procedure TXMapGenerator.InitializeArrays; {@00886C18}
begin
end;

procedure TXMapGenerator.InitializeAllCellsInfo; {@00886EB8}
begin
end;

procedure TXMapGenerator.CheckMapSizeAndBorders; {@00886F18}
begin
end;

procedure TXMapGenerator.Initialize; {@00887078}
begin
end;

procedure TXMapGenerator.Prepare; {@008870B4}
begin
end;

procedure TXMapGenerator.UnPrepare; {@00887260}
begin
end;

procedure TXMapGenerator.GetAllCellsIndices(Index, Index2: Integer; var OX, OY: Integer); {@008873F4}
begin
end;

procedure TXMapGenerator.CopyAllCellsInfoToCellsInfo(Index, Index2: Integer);
begin
end;

procedure TXMapGenerator.ChooseHillPoints(Index, Index2: Integer); {@0088762C}
begin
end;

procedure TXMapGenerator.GenerateHills(Index, Index2: Integer); {@00887B24}
begin
end;

procedure TXMapGenerator.GenerateHeightMap; {@00887C50}
begin
end;

procedure TXMapGenerator.CombineHeightMapWithHills(Index, Index2: Integer); {@00888008}
begin
end;

procedure TXMapGenerator.NormalizeLocalHeightMap(const Map: TXHeightMap; Index, Index2: Integer); {@00888134}
begin
end;

procedure TXMapGenerator.NormalizeHeightMap(const AHeightMap: TXHeightMap; Value, Value2: Single);
begin
end;

procedure TXMapGenerator.NormalizeHillSinCells;
begin
end;

procedure TXMapGenerator.NormalizeHillsOnMap(Index, Index2: Integer); {@00888614}
begin
end;

procedure TXMapGenerator.MakeThermaLERosiOn(const Map: TXHeightMap; Index, Index2: Integer); {@00888B5C}
begin
end;

procedure TXMapGenerator.MakeUpGradEDErosiOn(const AHeightMap: TXHeightMap);
begin
end;

procedure TXMapGenerator.AddNewWater(Value: Single);
begin
end;

procedure TXMapGenerator.DisSolveMaterial(Value: Single);
begin
end;

procedure TXMapGenerator.WaterAndSedimentTransPortATIOn;
begin
end;

procedure TXMapGenerator.OptimizedWaterAndSedimentTransPortATIOn;
begin
end;

procedure TXMapGenerator.BEtTerOptimizedWaterAndSedimentTransPortATIOn;
begin
end;

procedure TXMapGenerator.WaterEvaporation(Value: Single);
begin
end;

procedure TXMapGenerator.DEPositionOfSediment(Value: Single);
begin
end;

procedure TXMapGenerator.MakehydrauliCErosiOn(const AHeightMap: TXHeightMap);
begin
end;

procedure TXMapGenerator.MakeOptimizedhydrauliCErosiOn(const AHeightMap: TXHeightMap);
begin
end;

procedure TXMapGenerator.GenerateOffsetMap(Index, Index2: Integer); {@00888ED4}
begin
end;

procedure TXMapGenerator.ImplementOffsetMap(const Map: TXHeightMap; Index, Index2: Integer); {@00888FB8}
begin
end;

procedure TXMapGenerator.SaveHeightMapToCanvas(AValue: TCanvas);
begin
end;

procedure TXMapGenerator.SaveHeightMapToBitmap(AValue: TBitmap);
begin
end;

procedure TXMapGenerator.SaveHeightMapToBMPFile(const S: string);
begin
end;

procedure TXMapGenerator.CopyHeightMapToTerrainWithBorders;
begin
end;

procedure TXMapGenerator.CopyHeightMapToTerrainWithoutBorders;
begin
end;

procedure TXMapGenerator.CopyHeightMapToltBorder;
begin
end;

procedure TXMapGenerator.CopyHeightMapTomtBorder;
begin
end;

procedure TXMapGenerator.CopyHeightMapTortBorder;
begin
end;

procedure TXMapGenerator.CopyHeightMapTolmBorder;
begin
end;

procedure TXMapGenerator.CopyHeightMapTormBorder;
begin
end;

procedure TXMapGenerator.CopyHeightMapTolBBOrder;
begin
end;

procedure TXMapGenerator.CopyHeightMapTomBBOrder;
begin
end;

procedure TXMapGenerator.CopyHeightMapTorBBOrder;
begin
end;

procedure TXMapGenerator.CopyHeightMapToFinalHeightMap; {@00889204}
begin
end;

procedure TXMapGenerator.CopyFinalHeightMapToTerrain; {@00889248}
begin
end;

procedure TXMapGenerator.CopyTileMapToTerrain; {@008895D8}
begin
end;

procedure TXMapGenerator.CopyTerrainToTileMap; {@00889F94}
begin
end;

procedure TXMapGenerator.FindMinHeight(Index, Index2: Integer); {@0088A3CC}
begin
end;

procedure TXMapGenerator.OffsetHeightMapToMinHeight(Index, Index2: Integer); {@0088A424}
begin
end;

procedure TXMapGenerator.GenerateAngleMap; {@0088A428}
begin
end;

procedure TXMapGenerator.GenerateCellsInfo; {@0088A7E0}
begin
end;

procedure TXMapGenerator.GenerateMap(Index, Index2: Integer); {@0088A9F4}
begin
end;

procedure TXMapGenerator.GenerateMapWithBorders(S: string; Value: Boolean); {@0088AA44}
begin
end;

procedure TXMapGenerator.GenerateTileMap(const Map: TXTileMap; BS: Integer); {@0088ADCC}
begin
end;

procedure TXMapGenerator.GenerateTileMapByroughMap(const Dst, Src: TXTileMap; Index, Limit: Integer; Factor: Single); {@0088B1DC}
begin
end;

procedure TXMapGenerator.GenerateAngleTiles; {@0088B6B0}
begin
end;

procedure TXMapGenerator.SmoothTiles; {@0088B804}
begin
end;

procedure TXMapGenerator.CopyTileMapToroughTileMap; {@0088B864}
begin
end;

procedure TXMapGenerator.CombineTileMaps(Value: Single);
begin
end;

function TXMapGenerator.AreaAngleInRange(X1, X2, Y1, Y2: Integer; Value, Value2: Single): Boolean; {@0088B8BC}
begin
end;

function TXMapGenerator.CheckPatternIntersect(Index, Index2: Integer; Pattern: TXPattern; Castle: Boolean; Angle: Single): Boolean; {@0088B9E0}
begin
end;

procedure TXMapGenerator.FillPatternMaps(Index, Index2: Integer; Pattern: TXPattern; Castle: Boolean; Angle: Single); {@0088BBA0}
begin
end;

function TXMapGenerator.IsMapCoords(Index, Index2: Integer): Boolean; {@0088BD3C}
begin
end;

function TXMapGenerator.IsMapCell(Index, Index2: Integer): Boolean; {@0088BE50}
begin
end;

function TXMapGenerator.RightCellForPattern(Cover: TXPatternCover; Index, Index2: Integer): Boolean; {@0088BEF8}
begin
end;

function TXMapGenerator.PatternDeltaHeightExCEED(Row, Col: Integer; Cover: TXPatternCover): Boolean; {@0088C3AC}
begin
end;

function TXMapGenerator.GetMinHeightInArea(MinRow, MaxRow, MinCol, MaxCol: Integer): Single; {@0088C5AC}
begin
end;

procedure TXMapGenerator.PutPatternsFromList(List: TXPatternCoverList); {@0088C93C}
begin
end;

procedure TXMapGenerator.PutPatternsOnMap; {@0088D03C}
begin
end;

procedure TXMapGenerator.SetLightPattern; {@0088D990}
begin
end;

procedure TXMapGenerator.AddPatternMapValue(Value, Value2: Single); {@0088DA90}
begin
end;

function TXMapGenerator.GetAllPatternMapValue(Index, Index2: Integer): Boolean;
begin
end;

procedure TXMapGenerator.AddPatternMapLine(Value, X0, Z0, X1: Single; Z1: Integer); {@0088DBA0}
begin
end;

function TXMapGenerator.GetImageColorByTerrainCoords(AValue: TBitmap; Index, Index2: Integer): Integer; {@0088E03C}
begin
end;

function TXMapGenerator.GetRandomPattern(APatternFreqs: TXPatternFreqs): TXPattern; {@0088E124}
begin
end;

procedure TXMapGenerator.AddCastlePatterns; {@0088E1E0}
begin
end;

procedure TXMapGenerator.AddCastleRoads; {@0088E6A0}
begin
end;

procedure TXMapGenerator.AddCastlePatternMap; {@0088EC5C}
begin
end;

procedure TXMapGenerator.PutCastlePatternPlateau; {@0088EE54}
begin
end;

procedure TXMapGenerator.JustifyTowerPositions; {@0088F11C}
begin
end;

procedure TXMapGenerator.GetTowerRaycastPositions; {@0088F2FC}
begin
end;

procedure TXMapGenerator.ModifyTerrainUnderTowers; {@0088F3A4}
begin
end;

procedure TXMapGenerator.AddWallsPatternMap; {@0088F40C}
begin
end;

procedure TXMapGenerator.AddGatesPatternMap; {@0088F504}
begin
end;

procedure TXMapGenerator.AddCastles; {@0088F67C}
begin
end;

procedure TXMapGenerator.SmoothTerrain(PX, PY, Index: Integer; Value: Single); {@0088FCDC}
begin
end;

procedure TXMapGenerator.SetHeightInRadius(Value, Value2, Value3, Value4: Single); {@0088FF20}
begin
end;

procedure TXMapGenerator.SetHeightInRadius(Value, Value2, Value3: Single); {@008900F8}
begin
end;

procedure TXMapGenerator.SetWallHeightInRadius(Index, Index2: Integer; Value, Value2: Single); {@008901EC}
begin
end;

procedure TXMapGenerator.SetSmoothInRadius(Value, Value2, Value3: Single; Value4: Boolean); {@008904B8}
begin
end;

procedure TXMapGenerator.ModifyCastleTerrain; {@008906F8}
begin
end;

procedure TXMapGenerator.LoadData; {@008913A0}
begin
end;

procedure TXMapGenerator.RenderPatternMap(const AValue: TRenderContextInfo);
begin
end;

function TXMapGenerator.Random: Single; {@008913B0}
begin
end;

function TXMapGenerator.Random(Index: Integer): Integer; {@008913F4}
begin
end;

function TXMapGenerator.FRandom(Value: Single): Single; {@0089141C}
begin
end;

end.
