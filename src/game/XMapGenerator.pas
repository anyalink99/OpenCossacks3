unit XMapGenerator;

interface

uses XPlayer, XDecalSet, XPattern, Classes, XTerrain, XMapCover, XTileSmooth, XCastleGenerator, OSWVectorLists, Graphics, XPatternFreqs, OSWSerializer, OSWState, OSWVectorTypes, OSWTexture;

type
  TXMapGenerator = class;
  TOSWProgressMapGenPositionChange = procedure(Sender: TObject) of object;
  TXHeightMap = array of array of Single;

  TXGlobalParams = class(TObject) // @size $64
  public
    procedure LoadFromStream(Stream: TStream); // @addr $71CE94
    procedure LoadFromFile(FileName: AnsiString); // @addr $71CDFC
    destructor Destroy; override; // @addr $71CDD4
    constructor Create; // @addr $71CD00
  public
    FParent: TObject; // @offset $04
    FSize: Integer; // @offset $08
    HeightScale: Single; // @offset $0C
    FSharpness: Single; // @offset $10
    FTileChangeFactor: Single; // @offset $14
    FFrequencyFactor: Single; // @offset $18
    FCellsResolution: Integer; // @offset $1C
    FFailStandCount: Integer; // @offset $20
    FDefaultMapSize: Integer; // @offset $24
    FTileSmoothPasses: Integer; // @offset $28
    FTileSmoothListFileName: AnsiString; // @offset $2C
    FCastlesFileName: AnsiString; // @offset $30
    FPatternPlayerName: AnsiString; // @offset $34
    FPatternPlayerRace: AnsiString; // @offset $38
    FCastlePlayerName: AnsiString; // @offset $3C
    FCastlePlayerRace: AnsiString; // @offset $40
    FCastlePatternsPlayerName: AnsiString; // @offset $44
    FCastlePatternsPlayerRace: AnsiString; // @offset $48
    AddCastles: Boolean; // @offset $4C
    FCastlePlateauFactor: Single; // @offset $50
    CastleType: AnsiString; // @offset $54
    CellCount: Integer; // @offset $58
    FirstCell: Integer; // @offset $5C
    LastCell: Integer; // @offset $60
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
  published
    property Parent: TObject read FParent write FParent;
    property Size: Integer read FSize write FSize;
    property StartRange: Single read HeightScale write HeightScale;
    property Sharpness: Single read FSharpness write FSharpness;
    property TileChangeFactor: Single read FTileChangeFactor write FTileChangeFactor;
    property FrequencyFactor: Single read FFrequencyFactor write FFrequencyFactor;
    property CellsResolution: Integer read FCellsResolution write FCellsResolution;
    property FailStandCount: Integer read FFailStandCount write FFailStandCount;
    property DefaultMapSize: Integer read FDefaultMapSize write FDefaultMapSize;
    property TileSmoothPasses: Integer read FTileSmoothPasses write FTileSmoothPasses;
    property TileSmoothListFileName: AnsiString read FTileSmoothListFileName write FTileSmoothListFileName;
    property CastlesFileName: AnsiString read FCastlesFileName write FCastlesFileName;
    property PatternPlayerName: AnsiString read FPatternPlayerName write FPatternPlayerName;
    property PatternPlayerRace: AnsiString read FPatternPlayerRace write FPatternPlayerRace;
    property CastlePlayerName: AnsiString read FCastlePlayerName write FCastlePlayerName;
    property CastlePlayerRace: AnsiString read FCastlePlayerRace write FCastlePlayerRace;
    property CastlePatternsPlayerName: AnsiString read FCastlePatternsPlayerName write FCastlePatternsPlayerName;
    property CastlePatternsPlayerRace: AnsiString read FCastlePatternsPlayerRace write FCastlePatternsPlayerRace;
    property IsAddCastles: Boolean read AddCastles write AddCastles;
    property CastlePlateauFactor: Single read FCastlePlateauFactor write FCastlePlateauFactor;
    property CastleTypeName: AnsiString read CastleType write CastleType;
    property AllCellsResolution: Integer read CellCount write CellCount;
    property MinCellIndex: Integer read FirstCell write FirstCell;
    property MaxCellIndex: Integer read LastCell write LastCell;
  end;


  TXMapGenerator = class(TObject) // @size $C4
  public
    procedure GenerateMapWithBorders(LightPattern: AnsiString; RebuildHorizon: Boolean); // @addr $721850
    procedure Prepare; // @addr $71DEC0
    procedure PutPatternsOnMap; // @addr $723E48
    procedure PutPatternsFromList(Covers: TXPatternCoverList); // @addr $723748
    procedure AddCastles; // @addr $726488
    procedure AddGatesPatternMap; // @addr $726310
    procedure SmoothTerrain(X, Z, Passes: Integer; Radius: Single); // @addr $726AE8
    procedure PutCastlePatternPlateau; // @addr $725C60
    procedure JustifyTowerPositions; // @addr $725F28
    procedure AddCastlePatternMap; // @addr $725A68
    procedure AddPatternMapLine(StartX, StartZ, EndX, EndZ: Single; Radius: Integer); // @addr $7249AC
    procedure AddWallsPatternMap; // @addr $726218
    procedure ModifyTerrainUnderTowers; // @addr $7261B0
    procedure GetTowerRaycastPositions; // @addr $726108
    function GetRandomPattern(Patterns: TXPatternFreqs): TXPattern; // @addr $724F30
    function GetImageColorByTerrainCoords(Bitmap: TBitmap; X, Z: Integer): Integer; // @addr $724E48
    procedure ModifyCastleTerrain; // @addr $727504
    procedure OffsetHeightMapToMinHeight(MapWidth, MapHeight: Integer); // @addr $721230
    function CheckPatternIntersect(X, Y: Integer; Pattern: TXPattern; Castle: Boolean; Angle: Single): Boolean; // @addr $7227EC
    procedure FillPatternMaps(X, Y: Integer; Pattern: TXPattern; Castle: Boolean; Angle: Single); // @addr $7229AC
    function RightCellForPattern(Cover: TXPatternCover; CellX, CellY: Integer): Boolean; // @addr $722D04
    function PatternDeltaHeightExceed(X, Y: Integer; Cover: TXPatternCover): Boolean; // @addr $7231B8
    procedure CheckMapSizeAndBorders; // @addr $71DD24
    procedure Initialize; // @addr $71DE84
    procedure GetAllCellsIndices(X, Y: Integer; var CellX, CellY: Integer); // @addr $71E200
    procedure GenerateHeightMap; // @addr $71EA5C
    procedure ChooseHillPoints(MapWidth, MapHeight: Integer); // @addr $71E438
    procedure GenerateHills(MapWidth, MapHeight: Integer); // @addr $71E930
    procedure NormalizeLocalHeightMap(Grid: TXHeightMap; MapWidth, MapHeight: Integer); // @addr $71EF40
    procedure NormalizeHillsOnMap(MapWidth, MapHeight: Integer); // @addr $71F420
    procedure CombineHeightMapWithHills(MapWidth, MapHeight: Integer); // @addr $71EE14
    procedure GenerateMap(MapWidth, MapHeight: Integer); // @addr $721800
    procedure MakeThermalErosion(Grid: TXHeightMap; MapWidth, MapHeight: Integer); // @addr $71F968
    procedure GenerateOffsetMap(MapWidth, MapHeight: Integer); // @addr $71FCE0
    procedure ImplementOffsetMap(Grid: TXHeightMap; MapWidth, MapHeight: Integer); // @addr $71FDC4
    procedure CopyFinalHeightMapToTerrain; // @addr $720054
    procedure CopyHeightMapToFinalHeightMap; // @addr $720010
    procedure CopyTileMapToTerrain; // @addr $7203E4
    procedure CopyTerrainToTileMap; // @addr $720DA0
    procedure GenerateAngleMap; // @addr $721234
    procedure FindMinHeight(MapWidth, MapHeight: Integer); // @addr $7211D8
    procedure GenerateCellsInfo; // @addr $7215EC
    procedure SetLightPattern; // @addr $72479C
    procedure SetHeightInRadius(X, Z, Radius, Value: Single); overload; // @addr $726D2C
    procedure SetHeightInRadius(X, Z, Value: Single); overload; // @addr $726F04 @identity SetVertexHeightInRadius
    procedure SetWallHeightInRadius(X, Z: Integer; Radius, Value: Single); overload; // @addr $726FF8
    procedure SetSmoothInRadius(X, Z, Radius: Single; Value: Boolean); // @addr $7272C4
    procedure GenerateTileMap(var Tiles: TXTileMap; Step: Integer); // @addr $721BD8
    procedure GenerateTileMapByRoughMap(var Tiles: TXTileMap; PreviousTiles: TXTileMap; Step, PreviousStep: Integer; Probability: Single); // @addr $721FE8
    procedure SmoothTiles; // @addr $722610
    procedure GenerateAngleTiles; // @addr $7224BC
    procedure CopyTileMapToRoughTileMap; // @addr $722670
    function AreaAngleInRange(Left, Right, Top, Bottom: Integer; Minimum, Maximum: Single): Boolean; // @addr $7226C8
    function IsMapCoords(X, Y: Integer): Boolean; // @addr $722B48
    function IsMapCell(X, Y: Integer): Boolean; // @addr $722C5C
    function GetMinHeightInArea(Left, Right, Top, Bottom: Integer): Single; // @addr $7233B8
    procedure AddPatternMapValue(X, Y: Single); // @addr $72489C
    procedure LoadData; // @addr $7281AC
    function Random: Single; overload; // @addr $7281BC
    function Random(Count: Integer): Integer; overload; // @addr $728200 @identity RandomIndex
    function FRandom(Span: Single): Single; // @addr $728228
    procedure UnPrepare; // @addr $71E06C
    procedure InitializeAllCellsInfo; // @addr $71DCC4
    function GetDecalSetManager: TXDecalSetManager; // @addr $71D8C0
    procedure SetProject(Value: TObject); // @addr $71D8B0
    function GetTerrain: TXTerrain; // @addr $71D89C
    procedure InitializeArrays; // @addr $71DA24
    procedure ResetPatternMaps; // @addr $71D94C
    procedure FillZeros(var Grid: TXTileMap); overload; // @addr $71D910 @identity FillZerosTileMap
    procedure FillZeros(var Grid: TXHeightMap); overload; // @addr $71D8D4
    destructor Destroy; override; // @addr $71D67C
    constructor Create; // @addr $71D2FC
  public
    FGlobalParams: TXGlobalParams; // @offset $04
    FTerrainParamsCollection: TXTerrainLocalParamsCollection; // @offset $08
    Points: TAffineVectorList; // @offset $0C
    FProject: TObject; // @offset $10
    Seed: Int64; // @offset $18
    Width: Integer; // @offset $20
    Height: Integer; // @offset $24
    MapScale: Integer; // @offset $28
    UseBorders: Boolean; // @offset $2C
    LowestElevation: Single; // @offset $30
    OffsetY: Integer; // @offset $34
    RegionIndex: Integer; // @offset $38
    TargetPatternCount: Integer; // @offset $3C
    StepX: Single; // @offset $40
    StepY: Single; // @offset $44
    FClimaticZonesCollection: TXClimaticZonesCollection; // @offset $48
    ClimaticZoneParams: TXClimaticZoneParamsList; // @offset $4C
    TileSmoothing: TXTileSmoothList; // @offset $50
    PatternCovers: TXPatternCoverList; // @offset $54
    FCastlePositions: TAffineVectorList; // @offset $58
    Castles: TXCastleGenerator; // @offset $5C
    ProgressPercent: Integer; // @offset $60
    FOnProgress: TOSWProgressMapGenPositionChange; // @offset $68
    FPatternPlayer: TXPlayer; // @offset $70
    FCastlePlayer: TXPlayer; // @offset $74
    FCastlePatternsPlayer: TXPlayer; // @offset $78
    BaseHeight: TXHeightMap; // @offset $7C
    HillsHeight: TXHeightMap; // @offset $80
    WaterMap: TXHeightMap; // @offset $84
    SedimentMap: TXHeightMap; // @offset $88
    TerrainCells: array of array of TXTerrainLocalParamsItem; // @offset $8C
    ZoneMinHeight: array of Single; // @offset $90
    ZoneMaxHeight: array of Single; // @offset $94
    Elevation: TXHeightMap; // @offset $98
    Hills: TXHeightMap; // @offset $9C
    Noise: TXHeightMap; // @offset $A0
    SurfaceTiles: TXTileMap; // @offset $A4
    CliffTiles: TXTileMap; // @offset $A8
    TileWeights: TXHeightMap; // @offset $AC
    PlacementAllowed: array of array of Boolean; // @offset $B0
    PatternMask: array of array of Boolean; // @offset $B4
    CastleMask: array of array of Boolean; // @offset $B8
    CastleIndices: TIntegerList; // @offset $BC
    PatternIndices: TIntegerList; // @offset $C0
    procedure AddCastlePatterns; // @addr $724FEC
    procedure AddCastleRoads; // @addr $7254AC
    procedure CopyAllCellsInfoToCellsInfo(MapWidth, MapHeight: Integer); // @unbound
    procedure NormalizeHeightMap(Grid: TXHeightMap; Minimum, Maximum: Single); // @unbound
    procedure NormalizeHillsInCells; // @unbound
    procedure MakeUpgradedErosion(Grid: TXHeightMap); // @unbound
    procedure AddNewWater(Amount: Single); // @unbound
    procedure DissolveMaterial(Factor: Single); // @unbound
    procedure WaterAndSedimentTransportation; // @unbound
    procedure OptimizedWaterAndSedimentTransportation; // @unbound
    procedure BetterOptimizedWaterAndSedimentTransportation; // @unbound
    procedure WaterEvaporation(Factor: Single); // @unbound
    procedure DepositionOfSediment(Factor: Single); // @unbound
    procedure MakeHydraulicErosion(Grid: TXHeightMap); // @unbound
    procedure MakeOptimizedHydraulicErosion(Grid: TXHeightMap); // @unbound
    procedure CopyHeightMapToTerrainWithBorders; // @unbound
    procedure CopyHeightMapToTerrainWithoutBorders; // @unbound
    procedure CopyHeightMapToLTBorder; // @unbound
    procedure CopyHeightMapToMTBorder; // @unbound
    procedure CopyHeightMapToRTBorder; // @unbound
    procedure CopyHeightMapToLMBorder; // @unbound
    procedure CopyHeightMapToRMBorder; // @unbound
    procedure CopyHeightMapToLBBorder; // @unbound
    procedure CopyHeightMapToMBBorder; // @unbound
    procedure CopyHeightMapToRBBorder; // @unbound
    procedure CombineTileMaps(Probability: Single); // @unbound
    function GetAllPatternMapValue(X, Y: Integer): Boolean; // @unbound
    procedure SetWallHeightInRadius(X, Z: Integer; Direction: TVector3f; Radius, Value: Single); overload; // @unbound @identity SetWallHeightInDirection
    procedure RenderPatternMap(var RCI: TRenderContextInfo); // @unbound
    procedure SaveHeightMapToCanvas(Canvas: TCanvas); // @unbound
    procedure SaveHeightMapToBitmap(Bitmap: TBitmap); // @unbound
    procedure SaveHeightMapToBMPFile(FileName: AnsiString); // @unbound
  published
    property GlobalParams: TXGlobalParams read FGlobalParams write FGlobalParams;
    property TerrainParamsCollection: TXTerrainLocalParamsCollection read FTerrainParamsCollection write FTerrainParamsCollection;
    property HillPoints: TAffineVectorList read Points write Points;
    property Project: TObject read FProject write SetProject;
    property Terrain: TXTerrain read GetTerrain;
    property RandKey: Int64 read Seed write Seed;
    property FinalWidth: Integer read Width write Width;
    property FinalHeight: Integer read Height write Height;
    property Delta: Integer read MapScale write MapScale;
    property BorderEnabled: Boolean read UseBorders write UseBorders;
    property MinHeightOnMap: Single read LowestElevation write LowestElevation;
    property MPatternCount: Integer read OffsetY write OffsetY;
    property BPatternCount: Integer read RegionIndex write RegionIndex;
    property MapPatFactor: Single read StepX write StepX;
    property BorderPatFactor: Single read StepY write StepY;
    property ClimaticZonesCollection: TXClimaticZonesCollection read FClimaticZonesCollection write FClimaticZonesCollection;
    property ClimaticZoneParamsList: TXClimaticZoneParamsList read ClimaticZoneParams write ClimaticZoneParams;
    property TileSmoothList: TXTileSmoothList read TileSmoothing write TileSmoothing;
    property PatternList: TXPatternCoverList read PatternCovers write PatternCovers;
    property CastlePositions: TAffineVectorList read FCastlePositions write FCastlePositions;
    property CastleGenerator: TXCastleGenerator read Castles write Castles;
    property DecalSetManager: TXDecalSetManager read GetDecalSetManager;
    property ConnectedIndices: TIntegerList read CastleIndices write CastleIndices;
    property UnconnectedIndices: TIntegerList read PatternIndices write PatternIndices;
    property PositionPercent: Integer read ProgressPercent;
    property OnProgressMapGenPositionChange: TOSWProgressMapGenPositionChange read FOnProgress write FOnProgress;
    property PatternPlayer: TXPlayer read FPatternPlayer write FPatternPlayer;
    property CastlePlayer: TXPlayer read FCastlePlayer write FCastlePlayer;
    property CastlePatternsPlayer: TXPlayer read FCastlePatternsPlayer write FCastlePatternsPlayer;
  end;


implementation

{$IFDEF FPC}
  {$IFNDEF LINUX}
    {$DEFINE MAPGEN_FPC_WIN}
  {$ENDIF}
{$ENDIF}

uses {$IFDEF FPC}GraphType, IntfGraphics,{$ENDIF} XTypes, XProject, XTile, XCliff, SysUtils, Math, OSWGeometry, XTerrainBorders, XTerrainData, XTerrainDataLite, XHeightField, XSpacePartition, XSeasonType, XLightPatterns, XMath, XDecal, XTrackNode, XSchemeObject, XCastleCollection, XWallConstructor, OSWScene, debug, OSWApplicationFileIO, OSWOpenGL, XWorldViewer, XWorld{$IFDEF MAPGEN_FPC_WIN}, XBatchRenderer, XPortSettings{$ENDIF};

type
  PMapGenSingleArray = ^TMapGenSingleArray;
  TMapGenSingleArray = array[0..MaxInt div SizeOf(Single) - 1] of Single;
  PMapGenIntArray = ^TMapGenIntArray;
  TMapGenIntArray = array[0..MaxInt div SizeOf(Integer) - 1] of Integer;

{$IFDEF MAPGEN_FPC_WIN}
type
  PMapGenHeightMap = ^TXHeightMap;

  PMapGenHillsCtx = ^TMapGenHillsCtx;
  TMapGenHillsCtx = record
    Gen: TXMapGenerator;
    MapHeight: Integer;
    PtCount: Integer;
    PtX: PMapGenSingleArray;
    PtY: PMapGenSingleArray;
    PtZ: PMapGenSingleArray;
  end;

  PMapGenCombineCtx = ^TMapGenCombineCtx;
  TMapGenCombineCtx = record
    Gen: TXMapGenerator;
    MapWidth: Integer;
    LimY: Integer;
    FirstCell: Integer;
    LastCell: Integer;
    CellCount: Integer;
    CellYTable: PMapGenIntArray;
  end;

  PMapGenOffsetCtx = ^TMapGenOffsetCtx;
  TMapGenOffsetCtx = record
    Gen: TXMapGenerator;
    Grid: PMapGenHeightMap;
    Source: PMapGenHeightMap;
    MapWidth: Integer;
    MapHeight: Integer;
  end;

  PMapGenMinHeightCtx = ^TMapGenMinHeightCtx;
  TMapGenMinHeightCtx = record
    Gen: TXMapGenerator;
    MapHeight: Integer;
    WorkerMins: array[0..FRAME_POOL_MAX_WORKERS] of Single;
  end;

  PMapGenAngleCtx = ^TMapGenAngleCtx;
  TMapGenAngleCtx = record
    Gen: TXMapGenerator;
    MapHeight: Integer;
  end;

  PMapGenCopyHeightCtx = ^TMapGenCopyHeightCtx;
  TMapGenCopyHeightCtx = record
    Gen: TXMapGenerator;
    TD: TXTerrainData;
    TerrainHeight: Integer;
    OffsetX: Integer;
    OffsetY: Integer;
  end;

  PMapGenCopyTileCtx = ^TMapGenCopyTileCtx;
  TMapGenCopyTileCtx = record
    Gen: TXMapGenerator;
    TD: TXTerrainData;
    TerrainHeight: Integer;
    BorderOffset: Integer;
  end;

function MapGenUseParallel: Boolean; inline;
begin
  Result := gPortSettings.FastParserAndIO or gPortSettings.MtSimPool;
end;

procedure MapGenHillsWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PMapGenHillsCtx;
  Gen: TXMapGenerator;
  X, Y, I, PtCount, MapH: Integer;
  Distance, Closest, SecondClosest, PointHeight, FX, FY, DX, DY, DXSq: Single;
  PtX, PtY, PtZ, HillCol: PMapGenSingleArray;
  PtDXSq: array of Single;
begin
  if WorkerIdx < 0 then Exit;
  Ctx := PMapGenHillsCtx(Context);
  Gen := Ctx^.Gen;
  PtCount := Ctx^.PtCount;
  MapH := Ctx^.MapHeight;
  PtX := Ctx^.PtX;
  PtY := Ctx^.PtY;
  PtZ := Ctx^.PtZ;
  SetLength(PtDXSq, PtCount);
  PointHeight := 0;
  for X := StartIdx to EndIdx - 1 do
  begin
    FX := X;
    for I := 0 to PtCount - 1 do
    begin
      DX := PtX^[I] - FX;
      PtDXSq[I] := DX * DX;
    end;
    HillCol := @Gen.HillsHeight[X, 0];
    for Y := 0 to MapH do
    begin
      FY := Y;
      Closest := MaxInt;
      SecondClosest := MaxInt;
      for I := PtCount - 1 downto 0 do
      begin
        DXSq := PtDXSq[I];
        if DXSq >= SecondClosest then Continue;
        DY := PtY^[I] - FY;
        Distance := DXSq + DY * DY;
        if Distance < Closest then
        begin
          SecondClosest := Closest;
          Closest := Distance;
          PointHeight := PtZ^[I];
        end
        else if Distance < SecondClosest then
          SecondClosest := Distance;
      end;
      HillCol^[Y] := (SecondClosest - Closest) * PointHeight;
    end;
  end;
end;

procedure MapGenCombineWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PMapGenCombineCtx;
  Gen: TXMapGenerator;
  X, Y, CellX, CellY, LimY, FirstCell, LastCell, CellCount, MapW: Integer;
  BaseWeight, HillWeight: Single;
  BaseCol, HillCol: PMapGenSingleArray;
  CellYTable: PMapGenIntArray;
begin
  if WorkerIdx < 0 then Exit;
  Ctx := PMapGenCombineCtx(Context);
  Gen := Ctx^.Gen;
  MapW := Ctx^.MapWidth;
  LimY := Ctx^.LimY;
  FirstCell := Ctx^.FirstCell;
  LastCell := Ctx^.LastCell;
  CellCount := Ctx^.CellCount;
  CellYTable := Ctx^.CellYTable;
  for X := StartIdx to EndIdx - 1 do
  begin
    CellX := FirstCell + Math.Floor(X / (MapW / CellCount));
    if CellX > LastCell then CellX := LastCell;
    BaseCol := @Gen.BaseHeight[X, 0];
    HillCol := @Gen.HillsHeight[X, 0];
    for Y := 0 to LimY do
    begin
      CellY := CellYTable^[Y];
      BaseWeight := Gen.TerrainCells[CellX, CellY].GlobalMixFactor;
      HillWeight := Gen.TerrainCells[CellX, CellY].LocalMixFactor;
      BaseCol^[Y] := BaseWeight * BaseCol^[Y] + HillWeight * HillCol^[Y];
    end;
  end;
end;

procedure MapGenOffsetWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PMapGenOffsetCtx;
  Gen: TXMapGenerator;
  GridPtr, SourcePtr: PMapGenHeightMap;
  X, Y, MapW, MapH, SourceX, SourceY, NextX, NextY: Integer;
  PX, PY, SX, SY, RowHeight, ColumnHeight, BlendX, BlendY: Single;
  GridCol, HillsCol, NoiseCol: PMapGenSingleArray;
begin
  if WorkerIdx < 0 then Exit;
  Ctx := PMapGenOffsetCtx(Context);
  Gen := Ctx^.Gen;
  GridPtr := Ctx^.Grid;
  SourcePtr := Ctx^.Source;
  MapW := Ctx^.MapWidth;
  MapH := Ctx^.MapHeight;
  for X := StartIdx to EndIdx - 1 do
  begin
    PX := X;
    GridCol := @GridPtr^[X, 0];
    HillsCol := @Gen.Hills[X, 0];
    NoiseCol := @Gen.Noise[X, 0];
    for Y := 0 to MapH - 1 do
    begin
      PY := Y;
      SX := PX + HillsCol^[Y];
      SY := PY + NoiseCol^[Y];
      if (SX >= 0) and (SY >= 0) and (SX < MapW - 1) and (SY < MapH - 1) then
      begin
        SourceX := Math.Floor(SX);
        SourceY := Math.Floor(SY);
        NextX := SourceX + 1;
        NextY := SourceY + 1;
        BlendX := SX - SourceX;
        BlendY := SY - SourceY;
        RowHeight := OSWGeometry.Lerp(SourcePtr^[SourceX, SourceY], SourcePtr^[NextX, SourceY], BlendX);
        ColumnHeight := OSWGeometry.Lerp(SourcePtr^[SourceX, SourceY], SourcePtr^[SourceX, NextY], BlendY);
        GridCol^[Y] := OSWGeometry.Lerp(RowHeight, ColumnHeight, 0.5);
      end;
    end;
  end;
end;

procedure MapGenMinHeightWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PMapGenMinHeightCtx;
  Gen: TXMapGenerator;
  X, Y, MapH: Integer;
  LocalMin, V: Single;
  ElevCol: PMapGenSingleArray;
begin
  Ctx := PMapGenMinHeightCtx(Context);
  Gen := Ctx^.Gen;
  MapH := Ctx^.MapHeight;
  LocalMin := 3.4e38;
  for X := StartIdx to EndIdx - 1 do
  begin
    ElevCol := @Gen.Elevation[X, 0];
    for Y := 0 to MapH - 1 do
    begin
      V := ElevCol^[Y];
      if V < LocalMin then
        LocalMin := V;
    end;
  end;
  if (WorkerIdx >= 0) and (WorkerIdx <= FRAME_POOL_MAX_WORKERS) then
    Ctx^.WorkerMins[WorkerIdx] := LocalMin;
end;

procedure MapGenAngleWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PMapGenAngleCtx;
  Gen: TXMapGenerator;
  X, Y, MapH: Integer;
  FirstPoint, SecondPoint, ThirdPoint: TVector3f;
  Sine, Cosine, FirstSlope, SecondSlope, H00, H10, H01, H11: Single;
  Normal, FirstEdge, SecondEdge: TVector3f;
  ElevCol0, ElevCol1, WeightCol: PMapGenSingleArray;
begin
  if WorkerIdx < 0 then Exit;
  Ctx := PMapGenAngleCtx(Context);
  Gen := Ctx^.Gen;
  MapH := Ctx^.MapHeight;
  for X := StartIdx to EndIdx - 1 do
  begin
    ElevCol0 := @Gen.Elevation[X, 0];
    ElevCol1 := @Gen.Elevation[X + 1, 0];
    WeightCol := @Gen.TileWeights[X, 0];
    for Y := 0 to MapH - 1 do
    begin
      H00 := ElevCol0^[Y];
      H10 := ElevCol1^[Y];
      H01 := ElevCol0^[Y + 1];
      H11 := ElevCol1^[Y + 1];
      if (H00 = H11) and (H00 = H01) and (H00 = H10) then
      begin
        WeightCol^[Y] := 0;
        Continue;
      end;

      FirstPoint := AffineVectorMake(X, H00, Y);
      SecondPoint := AffineVectorMake(X + 1, H11, Y + 1);
      ThirdPoint := AffineVectorMake(X, H01, Y + 1);
      FirstEdge := VectorNormalize(VectorSubtract(ThirdPoint, FirstPoint));
      SecondEdge := VectorNormalize(VectorSubtract(ThirdPoint, SecondPoint));
      Normal := VectorNormalize(VectorCrossProduct(SecondEdge, FirstEdge));
      Sine := VectorLength(VectorCrossProduct(Normal, YVector));
      Cosine := VectorDotProduct(Normal, YVector);
      FirstSlope := Math.RadToDeg(AngleBySinCos(Sine, Cosine));
      if FirstSlope > 90 then FirstSlope := 180 - FirstSlope;

      FirstPoint := AffineVectorMake(X, H00, Y);
      SecondPoint := AffineVectorMake(X + 1, H11, Y + 1);
      ThirdPoint := AffineVectorMake(X + 1, H10, Y);
      FirstEdge := VectorNormalize(VectorSubtract(ThirdPoint, FirstPoint));
      SecondEdge := VectorNormalize(VectorSubtract(ThirdPoint, SecondPoint));
      Normal := VectorNormalize(VectorCrossProduct(SecondEdge, FirstEdge));
      Sine := VectorLength(VectorCrossProduct(Normal, YVector));
      Cosine := VectorDotProduct(Normal, YVector);
      SecondSlope := Math.RadToDeg(AngleBySinCos(Sine, Cosine));
      if SecondSlope > 90 then SecondSlope := 180 - SecondSlope;

      WeightCol^[Y] := MaxFloat(FirstSlope, SecondSlope);
      if WeightCol^[Y] < 0 then WeightCol^[Y] := -WeightCol^[Y];
    end;
  end;
end;

procedure MapGenCopyHeightWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PMapGenCopyHeightCtx;
  Gen: TXMapGenerator;
  TD: TXTerrainData;
  X, Y, TerrH, OffX, OffY: Integer;
  SrcCol, DstCol: PMapGenSingleArray;
begin
  if WorkerIdx < 0 then Exit;
  Ctx := PMapGenCopyHeightCtx(Context);
  Gen := Ctx^.Gen;
  TD := Ctx^.TD;
  TerrH := Ctx^.TerrainHeight;
  OffX := Ctx^.OffsetX;
  OffY := Ctx^.OffsetY;
  for X := StartIdx to EndIdx - 1 do
  begin
    SrcCol := @Gen.Elevation[OffX + X, 0];
    DstCol := @TD.Heights[X, 0];
    for Y := 0 to TerrH do
      DstCol^[TerrH - Y] := SrcCol^[OffY + Y];
  end;
end;

procedure MapGenCopyTileWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PMapGenCopyTileCtx;
  Gen: TXMapGenerator;
  TD: TXTerrainData;
  TX, TY, TerrH, BOff, OffX, OffY: Integer;
begin
  if WorkerIdx < 0 then Exit;
  Ctx := PMapGenCopyTileCtx(Context);
  Gen := Ctx^.Gen;
  TD := Ctx^.TD;
  TerrH := Ctx^.TerrainHeight;
  BOff := Ctx^.BorderOffset;
  for TX := StartIdx to EndIdx - 1 do
  begin
    OffX := BOff + TX;
    for TY := 0 to TerrH - 1 do
    begin
      OffY := BOff + TY;
      TD.Surfaces[TX, TY].Corners[0, 0] := Gen.SurfaceTiles[OffX, OffY];
      TD.Surfaces[TX, TY].Corners[0, 1] := Gen.SurfaceTiles[OffX, OffY + 1];
      TD.Surfaces[TX, TY].Corners[1, 0] := Gen.SurfaceTiles[OffX + 1, OffY];
      TD.Surfaces[TX, TY].Corners[1, 1] := Gen.SurfaceTiles[OffX + 1, OffY + 1];
    end;
  end;
end;
{$ENDIF}

{$IFDEF FPC}
type
  TMapGenBitmapView = record
    Bitmap: TBitmap;
    IntfImg: TLazIntfImage;
    Data: PByte;
    Width: Integer;
    Height: Integer;
    BytesPerLine: PtrUInt;
    BytesPerPixel: Integer;
    ROff: Integer;
    GOff: Integer;
    BOff: Integer;
    BottomUp: Boolean;
    FastDirect: Boolean;
  end;

procedure MapGenBitmapViewInitRead(var View: TMapGenBitmapView; Bitmap: TBitmap);
var
  RI: TRawImage;
begin
  FillChar(View, SizeOf(View), 0);
  View.Bitmap := Bitmap;
  if Bitmap = nil then Exit;
  View.Width := Bitmap.Width;
  View.Height := Bitmap.Height;
  if (View.Width <= 0) or (View.Height <= 0) then Exit;
  RI := Bitmap.RawImage;
  if (RI.Data <> nil) and
     (RI.Description.BitsPerPixel in [24, 32]) and
     (RI.Description.ByteOrder = riboLSBFirst) and
     (RI.Description.RedPrec = 8) and
     (RI.Description.GreenPrec = 8) and
     (RI.Description.BluePrec = 8) and
     ((RI.Description.RedShift and 7) = 0) and
     ((RI.Description.GreenShift and 7) = 0) and
     ((RI.Description.BlueShift and 7) = 0) then
  begin
    View.Data := RI.Data;
    View.BytesPerLine := RI.Description.BytesPerLine;
    View.BytesPerPixel := RI.Description.BitsPerPixel shr 3;
    View.ROff := RI.Description.RedShift shr 3;
    View.GOff := RI.Description.GreenShift shr 3;
    View.BOff := RI.Description.BlueShift shr 3;
    View.BottomUp := RI.Description.LineOrder = riloBottomToTop;
    View.FastDirect := True;
  end
  else
    View.IntfImg := Bitmap.CreateIntfImage;
end;

function MapGenBitmapViewGetPixel(const View: TMapGenBitmapView; X, Y: Integer): Integer; inline;
var
  Row: Integer;
  P: PByte;
begin
  if (X < 0) or (X >= View.Width) or (Y < 0) or (Y >= View.Height) then
  begin
    Result := -1;
    Exit;
  end;
  if View.FastDirect then
  begin
    if View.BottomUp then Row := View.Height - 1 - Y else Row := Y;
    P := View.Data;
    Inc(P, PtrUInt(Row) * View.BytesPerLine + PtrUInt(X) * PtrUInt(View.BytesPerPixel));
    Result := Integer(PByteArray(P)^[View.ROff]) or
              (Integer(PByteArray(P)^[View.GOff]) shl 8) or
              (Integer(PByteArray(P)^[View.BOff]) shl 16);
  end
  else if View.IntfImg <> nil then
    Result := View.IntfImg.TColors[X, Y]
  else
    Result := -1;
end;

procedure MapGenBitmapViewDone(var View: TMapGenBitmapView);
begin
  if View.IntfImg <> nil then
  begin
    View.IntfImg.Free;
    View.IntfImg := nil;
  end;
  View.Data := nil;
  View.FastDirect := False;
end;

function MapGenFastGetBitmapPixel(Bitmap: TBitmap; X, Y: Integer): Integer; inline;
var
  RI: TRawImage;
  W, H, Row, BPP: Integer;
  P: PByte;
begin
  if Bitmap = nil then
  begin
    Result := -1;
    Exit;
  end;
  W := Bitmap.Width;
  H := Bitmap.Height;
  if (X < 0) or (X >= W) or (Y < 0) or (Y >= H) then
  begin
    Result := -1;
    Exit;
  end;
  RI := Bitmap.RawImage;
  if (RI.Data <> nil) and
     (RI.Description.BitsPerPixel in [24, 32]) and
     (RI.Description.ByteOrder = riboLSBFirst) and
     (RI.Description.RedPrec = 8) and
     (RI.Description.GreenPrec = 8) and
     (RI.Description.BluePrec = 8) and
     ((RI.Description.RedShift and 7) = 0) and
     ((RI.Description.GreenShift and 7) = 0) and
     ((RI.Description.BlueShift and 7) = 0) then
  begin
    if RI.Description.LineOrder = riloBottomToTop then Row := H - 1 - Y else Row := Y;
    BPP := RI.Description.BitsPerPixel shr 3;
    P := RI.Data;
    Inc(P, PtrUInt(Row) * PtrUInt(RI.Description.BytesPerLine) + PtrUInt(X) * PtrUInt(BPP));
    Result := Integer(PByteArray(P)^[RI.Description.RedShift shr 3]) or
              (Integer(PByteArray(P)^[RI.Description.GreenShift shr 3]) shl 8) or
              (Integer(PByteArray(P)^[RI.Description.BlueShift shr 3]) shl 16);
  end
  else
    Result := Bitmap.Canvas.Pixels[X, Y];
end;
{$ENDIF}

{ @routine $71CD00 TXGlobalParams_Create }
constructor TXGlobalParams.Create;
begin
  inherited Create;
  Size := 128;
  HeightScale := 5;
  Sharpness := 0.7;
  TileChangeFactor := 0.3;
  FrequencyFactor := 1;
  CellsResolution := 5;
  FailStandCount := 20;
  DefaultMapSize := 256;
  TileSmoothPasses := 0;
  TileSmoothListFileName := '';
  CastlesFileName := '';
  PatternPlayerName := '';
  PatternPlayerRace := '';
  CastlePlayerName := '';
  CastlePlayerRace := '';
  CastlePatternsPlayerName := '';
  CastlePatternsPlayerRace := '';
  AddCastles := False;
  CastlePlateauFactor := 1;
  CastleType := '';
  CellCount := 0;
  FirstCell := 0;
  LastCell := 0;
end;
{ @end $71CD00 }

{ @routine $71CDD4 TXGlobalParams_Destroy }
destructor TXGlobalParams.Destroy;
begin
  inherited Destroy;
end;
{ @end $71CDD4 }

{ @routine $71CDFC TXGlobalParams_LoadFromFile }
procedure TXGlobalParams.LoadFromFile(FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $71CDFC }

{ @routine $71CE94 TXGlobalParams_LoadFromStream }
procedure TXGlobalParams.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
  Node: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  try
    Parser.LoadFromStream(Stream);
    for I := 0 to Parser.GetCount - 1 do
    begin
      Node := Parser.GetSection(I);
      if Assigned(Node) then
      begin
        Size := Node.ReadAsInteger('Size', 0);
        Sharpness := Node.ReadAsSingle('Sharpness', 0);
        TileChangeFactor := Node.ReadAsSingle('TileChangeFactor', 0);
        FrequencyFactor := Node.ReadAsSingle('FrequencyFactor', 0);
        CellsResolution := Node.ReadAsInteger('CellsResolution', 0);
        FailStandCount := Node.ReadAsInteger('FailStandCount', 0);
        DefaultMapSize := Node.ReadAsInteger('DefaultMapSize', 0);
        TileSmoothPasses := Node.ReadAsInteger('TileSmoothPasses', 0);
        TileSmoothListFileName := Node.ReadAsString('TileSmoothListFileName', '');
        CastlesFileName := Node.ReadAsString('CastlesFileName', '');
        PatternPlayerName := Node.ReadAsString('PatternPlayerName', '');
        PatternPlayerRace := Node.ReadAsString('PatternPlayerRace', '');
        CastlePlayerName := Node.ReadAsString('CastlePlayerName', '');
        CastlePlayerRace := Node.ReadAsString('CastlePlayerRace', '');
        CastlePatternsPlayerName := Node.ReadAsString('CastlePatternsPlayerName', '');
        CastlePatternsPlayerRace := Node.ReadAsString('CastlePatternsPlayerRace', '');
        AddCastles := Node.ReadAsBoolean('AddCastles', False);
        CastlePlateauFactor := Node.ReadAsSingle('CastlePlateauFactor', 0);
        CastleType := Node.ReadAsString('CastleType', '');
        TXMapGenerator(Parent).TileSmoothing.LoadFromFile(TileSmoothListFileName);
        TXMapGenerator(Parent).Castles.LoadFromFile(CastlesFileName);
      end;
    end;
  finally
    Parser.Free;
  end;
end;
{ @end $71CE94 }

procedure TXGlobalParams.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Size := Node.ReadAsInteger('Size', 0);
    Sharpness := Node.ReadAsSingle('Sharpness', 0);
    TileChangeFactor := Node.ReadAsSingle('TileChangeFactor', 0);
    FrequencyFactor := Node.ReadAsSingle('FrequencyFactor', 0);
    CellsResolution := Node.ReadAsInteger('CellsResolution', 0);
    FailStandCount := Node.ReadAsInteger('FailStandCount', 0);
    TileSmoothPasses := Node.ReadAsInteger('TileSmoothPasses', 0);
    TileSmoothListFileName := Node.ReadAsString('TileSmoothListFileName', '');
    CastlesFileName := Node.ReadAsString('CastlesFileName', '');
    PatternPlayerName := Node.ReadAsString('PatternPlayerName', '');
    PatternPlayerRace := Node.ReadAsString('PatternPlayerRace', '');
    CastlePlayerName := Node.ReadAsString('CastlePlayerName', '');
    CastlePlayerRace := Node.ReadAsString('CastlePlayerRace', '');
    CastlePatternsPlayerName := Node.ReadAsString('CastlePatternsPlayerName', '');
    CastlePatternsPlayerRace := Node.ReadAsString('CastlePatternsPlayerRace', '');
    AddCastles := Node.ReadAsBoolean('AddCastles', False);
    CastlePlateauFactor := Node.ReadAsSingle('CastlePlateauFactor', 0);
    CastleType := Node.ReadAsString('CastleType', '');
  end;
end;

procedure TXGlobalParams.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXGlobalParams.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  Node.WriteAsInteger('Size', Size);
  Node.WriteAsSingle('Sharpness', Sharpness);
  Node.WriteAsSingle('TileChangeFactor', TileChangeFactor);
  Node.WriteAsSingle('FrequencyFactor', FrequencyFactor);
  Node.WriteAsInteger('CellsResolution', CellsResolution);
  Node.WriteAsInteger('FailStandCount', FailStandCount);
  Node.WriteAsInteger('DefaultMapSize', DefaultMapSize);
  Node.WriteAsInteger('TileSmoothPasses', TileSmoothPasses);
  Node.WriteAsString('TileSmoothListFileName', TileSmoothListFileName);
  Node.WriteAsString('CastlesFileName', CastlesFileName);
  Node.WriteAsString('PatternPlayerName', PatternPlayerName);
  Node.WriteAsString('PatternPlayerRace', PatternPlayerRace);
  Node.WriteAsString('CastlePlayerName', CastlePlayerName);
  Node.WriteAsString('CastlePlayerRace', CastlePlayerRace);
  Node.WriteAsString('CastlePatternsPlayerName', CastlePatternsPlayerName);
  Node.WriteAsString('CastlePatternsPlayerRace', CastlePatternsPlayerRace);
  Node.WriteAsBoolean('AddCastles', AddCastles);
  Node.WriteAsSingle('CastlePlateauFactor', CastlePlateauFactor);
  Node.WriteAsString('CastleType', CastleType);
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXGlobalParams.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.WriteAsInteger('Size', Size);
  Node.WriteAsSingle('Sharpness', Sharpness);
  Node.WriteAsSingle('TileChangeFactor', TileChangeFactor);
  Node.WriteAsSingle('FrequencyFactor', FrequencyFactor);
  Node.WriteAsInteger('CellsResolution', CellsResolution);
  Node.WriteAsInteger('FailStandCount', FailStandCount);
  Node.WriteAsInteger('DefaultMapSize', DefaultMapSize);
  Node.WriteAsInteger('TileSmoothPasses', TileSmoothPasses);
  Node.WriteAsString('TileSmoothListFileName', TileSmoothListFileName);
  Node.WriteAsString('CastlesFileName', CastlesFileName);
  Node.WriteAsString('PatternPlayerName', PatternPlayerName);
  Node.WriteAsString('PatternPlayerRace', PatternPlayerRace);
  Node.WriteAsString('CastlePlayerName', CastlePlayerName);
  Node.WriteAsString('CastlePlayerRace', CastlePlayerRace);
  Node.WriteAsString('CastlePatternsPlayerName', CastlePatternsPlayerName);
  Node.WriteAsString('CastlePatternsPlayerRace', CastlePatternsPlayerRace);
  Node.WriteAsBoolean('AddCastles', AddCastles);
  Node.WriteAsSingle('CastlePlateauFactor', CastlePlateauFactor);
  Node.WriteAsString('CastleType', CastleType);
end;

{ @routine $71D2FC TXMapGenerator_Create }
constructor TXMapGenerator.Create;
begin
  GlobalParams := TXGlobalParams.Create;
  GlobalParams.Parent := Self;
  TerrainParamsCollection := TXTerrainLocalParamsCollection.Create;
  TerrainParamsCollection.MapGenerator := Self;
  Seed := System.Random(High(Integer));
  with GlobalParams do
  begin
    SetLength(TerrainCells, CellsResolution * 3, CellsResolution * 3);
    SetLength(BaseHeight, Size + 1, Size + 1);
    SetLength(HillsHeight, Size + 1, Size + 1);
    SetLength(WaterMap, Size + 1, Size + 1);
    SetLength(SedimentMap, Size + 1, Size + 1);
    SetLength(Elevation, Size * 3 + 3, Size * 3 + 3);
    SetLength(Hills, Size * 3 + 3, Size * 3 + 3);
    SetLength(Noise, Size * 3 + 3, Size * 3 + 3);
    SetLength(SurfaceTiles, Size * 3 + 3, Size * 3 + 3);
    SetLength(CliffTiles, Size * 3 + 3, Size * 3 + 3);
    SetLength(TileWeights, Size * 3 + 3, Size * 3 + 3);
    SetLength(PlacementAllowed, Size * 3 + 3, Size * 3 + 3);
    SetLength(PatternMask, Size * 3 + 3, Size * 3 + 3);
    SetLength(CastleMask, Size * 3 + 3, Size * 3 + 3);
  end;
  Points := TAffineVectorList.Create;
  SetLength(ZoneMinHeight, 0);
  SetLength(ZoneMaxHeight, 0);
  UseBorders := True;
  Width := 0;
  Height := 0;
  MapScale := 0;
  LowestElevation := 0;
  OffsetY := 0;
  RegionIndex := 0;
  StepX := 1;
  StepY := 1;
  ClimaticZonesCollection := TXClimaticZonesCollection.Create;
  ClimaticZoneParams := TXClimaticZoneParamsList.Create;
  TileSmoothing := TXTileSmoothList.Create;
  PatternCovers := TXPatternCoverList.Create;
  CastlePositions := TAffineVectorList.Create;
  CastlePositions.Add(AffineVectorMake(0, 0, 0));
  Castles := TXCastleGenerator.Create;
  CastleIndices := TIntegerList.Create;
  PatternIndices := TIntegerList.Create;
  ProgressPercent := 0;
  OnProgressMapGenPositionChange := nil;
  PatternPlayer := nil;
  CastlePlayer := nil;
  CastlePatternsPlayer := nil;
end;
{ @end $71D2FC }

{ @routine $71D67C TXMapGenerator_Destroy }
destructor TXMapGenerator.Destroy;
begin
  SetLength(TerrainCells, 0, 0);
  SetLength(BaseHeight, 0, 0);
  SetLength(HillsHeight, 0, 0);
  SetLength(WaterMap, 0, 0);
  SetLength(SedimentMap, 0, 0);
  SetLength(Elevation, 0, 0);
  SetLength(Hills, 0, 0);
  SetLength(Noise, 0, 0);
  SetLength(SurfaceTiles, 0, 0);
  SetLength(CliffTiles, 0, 0);
  SetLength(TileWeights, 0, 0);
  SetLength(PlacementAllowed, 0, 0);
  SetLength(PatternMask, 0, 0);
  SetLength(CastleMask, 0, 0);
  Points.Destroy;
  TerrainParamsCollection.Destroy;
  GlobalParams.Destroy;
  ClimaticZonesCollection.Destroy;
  ClimaticZoneParams.Destroy;
  TileSmoothing.Destroy;
  PatternCovers.Destroy;
  CastlePositions.Destroy;
  Castles.Destroy;
  CastleIndices.Destroy;
  PatternIndices.Destroy;
end;
{ @end $71D67C }

{ @routine $71D89C TXMapGenerator_GetTerrain }
function TXMapGenerator.GetTerrain: TXTerrain;
begin
  if Assigned(Project) then Result := TXProject(FProject).GetTerrain else Result := nil;
end;
{ @end $71D89C }

{ @routine $71D8B0 TXMapGenerator_SetProject }
procedure TXMapGenerator.SetProject(Value: TObject);
begin
  FProject := Value;
  TileSmoothing.Project := Value;
  Castles.Project := Value;
end;
{ @end $71D8B0 }

{ @routine $71D8C0 TXMapGenerator_GetDecalSetManager }
function TXMapGenerator.GetDecalSetManager: TXDecalSetManager;
begin
  if Assigned(Project) then Result := TXProject(FProject).DecalSetManager else Result := nil;
end;
{ @end $71D8C0 }

{ @routine $71D8D4 TXMapGenerator_FillZeros }
procedure TXMapGenerator.FillZeros(var Grid: TXHeightMap);
var
  X, RowCount: Integer;
begin
  if Length(Grid) = 0 then Exit;
  RowCount := High(Grid[0]);
  if RowCount <= 0 then Exit;
  for X := High(Grid) - 1 downto 0 do
    FillChar(Grid[X, 0], RowCount * SizeOf(Single), 0);
end;
{ @end $71D8D4 }

{ @routine $71D910 TXMapGenerator_FillZerosTileMap }
procedure TXMapGenerator.FillZeros(var Grid: TXTileMap); // @identity FillZerosTileMap
var
  X, RowCount: Integer;
begin
  if Length(Grid) = 0 then Exit;
  RowCount := High(Grid[0]);
  if RowCount <= 0 then Exit;
  for X := High(Grid) - 1 downto 0 do
    FillChar(Grid[X, 0], RowCount * SizeOf(Grid[0, 0]), 0);
end;
{ @end $71D910 }

{ @routine $71D94C TXMapGenerator_ResetPatternMaps }
procedure TXMapGenerator.ResetPatternMaps;
var
  X, Dim: Integer;
begin
  with GlobalParams do
  begin
    Dim := Size * 3 + 3;
    SetLength(PatternMask, Dim, Dim);
    for X := 0 to Dim - 1 do
      FillChar(PatternMask[X, 0], Dim * SizeOf(Boolean), 0);
    SetLength(CastleMask, Dim, Dim);
    for X := 0 to Dim - 1 do
      FillChar(CastleMask[X, 0], Dim * SizeOf(Boolean), 0);
  end;
end;
{ @end $71D94C }

{ @routine $71DA24 TXMapGenerator_InitializeArrays }
procedure TXMapGenerator.InitializeArrays;
var
  X, Y: Integer;
begin
  with GlobalParams do
  begin
    SetLength(BaseHeight, Size + 1, Size + 1);
    FillZeros(BaseHeight);
    SetLength(HillsHeight, Size + 1, Size + 1);
    FillZeros(HillsHeight);
    SetLength(WaterMap, Size + 1, Size + 1);
    FillZeros(WaterMap);
    SetLength(SedimentMap, Size + 1, Size + 1);
    FillZeros(SedimentMap);
    SetLength(Elevation, Size * 3 + 3, Size * 3 + 3);
    FillZeros(Elevation);
    SetLength(Hills, Size * 3 + 3, Size * 3 + 3);
    FillZeros(Hills);
    SetLength(Noise, Size * 3 + 3, Size * 3 + 3);
    FillZeros(Noise);
    SetLength(SurfaceTiles, Size * 3 + 3, Size * 3 + 3);
    FillZeros(SurfaceTiles);
    SetLength(CliffTiles, Size * 3 + 3, Size * 3 + 3);
    FillZeros(CliffTiles);
    SetLength(TileWeights, Size * 3 + 3, Size * 3 + 3);
    FillZeros(TileWeights);
    SetLength(PlacementAllowed, Size * 3 + 3, Size * 3 + 3);
    for X := 0 to High(PlacementAllowed) do
      for Y := 0 to High(PlacementAllowed[0]) do
        PlacementAllowed[X, Y] := True;
    ResetPatternMaps;
    SetLength(TerrainCells, CellsResolution * 3, CellsResolution * 3);
    for X := 0 to TerrainParamsCollection.Count - 1 do
    begin
      ZoneMinHeight[X] := 3.4e38;
      ZoneMaxHeight[X] := -3.4e38;
    end;
  end;
end;
{ @end $71DA24 }

{ @routine $71DCC4 TXMapGenerator_InitializeAllCellsInfo }
procedure TXMapGenerator.InitializeAllCellsInfo;
var
  X, Y: Integer;
begin
  if TerrainParamsCollection.Count > 0 then
    for X := 0 to GlobalParams.CellsResolution * 3 - 1 do
      for Y := 0 to GlobalParams.CellsResolution * 3 - 1 do
        TerrainCells[X,Y] := TerrainParamsCollection.GetTerrainParamsItem(0);
end;
{ @end $71DCC4 }

{ @routine $71DD24 TXMapGenerator_CheckMapSizeAndBorders }
procedure TXMapGenerator.CheckMapSizeAndBorders;
var
  Border: Integer;
begin
  if not Assigned(Project) then Exit;
  UseBorders := TXTerrainBorders(GetTerrain.Borders).Enabled;
  if UseBorders then
  begin
    GlobalParams.CellCount := GlobalParams.CellsResolution * 3;
    GlobalParams.FirstCell := 0;
    GlobalParams.LastCell := GlobalParams.CellsResolution * 3 - 1;
    Border := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize);
    Width := Border * 2 + GetTerrain.Width;
    Height := Border * 2 + GetTerrain.Height;
    MapScale := 3;
  end
  else
  begin
    GlobalParams.CellCount := GlobalParams.CellsResolution;
    GlobalParams.FirstCell := GlobalParams.CellsResolution;
    GlobalParams.LastCell := GlobalParams.CellsResolution * 2 - 1;
    Border := 0;
    Width := GetTerrain.Width;
    Height := GetTerrain.Height;
    MapScale := 1;
  end;
  with TXProject(FProject).GetTerrain do
    Border := MaxInteger(Integer(Border * 2 + Width), Integer(Border * 2 + Height));
  Border := Math.Ceil(Math.Log2(Border));
  GlobalParams.Size := Round(Math.Power(2, Border));
  InitializeArrays;
end;
{ @end $71DD24 }

{ @routine $71DE84 TXMapGenerator_Initialize }
procedure TXMapGenerator.Initialize;
begin
  ClimaticZonesCollection.Project := Project;
  ClimaticZoneParams.Project := Project;
  CheckMapSizeAndBorders;
  ClimaticZonesCollection.Initialize;
  ClimaticZoneParams.Initialize;
  InitializeArrays;
  InitializeAllCellsInfo;
end;
{ @end $71DE84 }

{ @routine $71DEC0 TXMapGenerator_Prepare }
procedure TXMapGenerator.Prepare;
begin
  with GlobalParams do
  begin
    PatternPlayer := TXProject(FProject).FPlayers.GetPlayerByName(PatternPlayerName);
    if PatternPlayer = nil then
    begin
      with TXProject(FProject).FPlayers do
      begin
        PatternPlayer := Add;
        PatternPlayer.SetPlayerRace(TXProject(Project).FPlayers.GetRaces.GetRaceByName(PatternPlayerRace));
      end;
      PatternPlayer.FCurrentPlayerName := PatternPlayerName;
      PatternPlayer.SetControlMode(cmNone);
    end
    else PatternPlayer.DestroyGameObjects;
    if AddCastles then
    begin
      CastlePlayer := TXProject(FProject).FPlayers.GetPlayerByName(CastlePlayerName);
      if CastlePlayer = nil then
      begin
        CastlePlayer := TXProject(FProject).FPlayers.Add;
        CastlePlayer.FCurrentPlayerName := CastlePlayerName;
        CastlePlayer.SetPlayerRace(TXProject(FProject).FPlayers.GetRaces.GetRaceByName(CastlePlayerRace));
        CastlePlayer.SetControlMode(cmNone);
      end
      else CastlePlayer.DestroyGameObjects;
      CastlePatternsPlayer := TXProject(FProject).FPlayers.GetPlayerByName(CastlePatternsPlayerName);
      if CastlePatternsPlayer = nil then
      begin
        CastlePatternsPlayer := TXProject(FProject).FPlayers.Add;
        CastlePatternsPlayer.FCurrentPlayerName := CastlePatternsPlayerName;
        CastlePatternsPlayer.SetPlayerRace(TXProject(FProject).FPlayers.GetRaces.GetRaceByName(CastlePatternsPlayerRace));
        CastlePatternsPlayer.SetControlMode(cmNone);
      end
      else CastlePatternsPlayer.DestroyGameObjects;
    end;
  end;
  if Castles.CastleTypeName = '' then Castles.CastleTypeName := GlobalParams.CastleType;
  Castles.Prepare;
  TXWallConstructor(TXProject(FProject).WallConstructor).Reset;
  TXWallConstructor(TXProject(FProject).WallConstructor).AlignWallLength := False;
  with Castles do
  begin
    Bitmap := TBitmap.Create;
    if SelectedScheme <> nil then Bitmap.LoadFromFile(SelectedScheme.FileName);
  end;
end;
{ @end $71DEC0 }

{ @routine $71E06C TXMapGenerator_UnPrepare }
procedure TXMapGenerator.UnPrepare;
begin
  Castles.UnPrepare;
  SetLength(BaseHeight, 0, 0);
  SetLength(HillsHeight, 0, 0);
  SetLength(WaterMap, 0, 0);
  SetLength(SedimentMap, 0, 0);
  SetLength(Elevation, 0, 0);
  SetLength(Hills, 0, 0);
  SetLength(Noise, 0, 0);
  SetLength(SurfaceTiles, 0, 0);
  SetLength(CliffTiles, 0, 0);
  SetLength(TileWeights, 0, 0);
  SetLength(PlacementAllowed, 0, 0);
  SetLength(PatternMask, 0, 0);
  SetLength(CastleMask, 0, 0);
  with Castles do
  begin
    Bitmap.Free;
    Bitmap := nil;
  end;
end;
{ @end $71E06C }

{ @routine $71E200 TXMapGenerator_GetAllCellsIndices }
procedure TXMapGenerator.GetAllCellsIndices(X, Y: Integer; var CellX, CellY: Integer);
var
  TerrainWidth, TerrainHeight, Border: Integer;
begin
  TerrainWidth := GetTerrain.Width;
  TerrainHeight := GetTerrain.Height;
  Border := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize);
  if not UseBorders then
  begin
    CellX := GlobalParams.FirstCell + Math.Floor(X / (TerrainWidth / GlobalParams.CellsResolution));
    CellY := GlobalParams.FirstCell + Math.Floor(Y / (TerrainHeight / GlobalParams.CellsResolution));
    CellX := ClampValue(CellX, GlobalParams.FirstCell, GlobalParams.LastCell);
    CellY := ClampValue(CellY, GlobalParams.FirstCell, GlobalParams.LastCell);
  end
  else
  begin
    if X <= Border then
      CellX := Math.Floor(X / (Border / GlobalParams.CellsResolution))
    else if X > Border + TerrainWidth then
      CellX := Math.Floor((X - Border - TerrainWidth) / (Border / GlobalParams.CellsResolution)) + GlobalParams.CellsResolution * 2
    else
      CellX := Math.Floor((X - Border) / (TerrainWidth / GlobalParams.CellsResolution)) + GlobalParams.CellsResolution;
    if Y <= Border then
      CellY := Math.Floor(Y / (Border / GlobalParams.CellsResolution))
    else if Y > Border + TerrainHeight then
      CellY := Math.Floor((Y - Border - TerrainHeight) / (Border / GlobalParams.CellsResolution)) + GlobalParams.CellsResolution * 2
    else
      CellY := Math.Floor((Y - Border) / (TerrainHeight / GlobalParams.CellsResolution)) + GlobalParams.CellsResolution;
    CellX := ClampValue(CellX, GlobalParams.FirstCell, GlobalParams.LastCell);
    CellY := ClampValue(CellY, GlobalParams.FirstCell, GlobalParams.LastCell);
  end;
end;
{ @end $71E200 }

procedure TXMapGenerator.CopyAllCellsInfoToCellsInfo(MapWidth, MapHeight: Integer);
begin
end;

{ @routine $71E438 TXMapGenerator_ChooseHillPoints }
procedure TXMapGenerator.ChooseHillPoints(MapWidth, MapHeight: Integer);
var
  CellX, CellY, I, J, Zone, OtherZone, Count: Integer;
  X, Y, Z, Weight, OriginX, OriginY, Remainder, CritDist: Single;
  PtI, PtJ: TAffineVector;
begin
  Points.Clear;
  Remainder := 0;
  for CellX := GlobalParams.FirstCell to GlobalParams.LastCell do
    for CellY := GlobalParams.FirstCell to GlobalParams.LastCell do
    begin
      OriginX := (CellX - GlobalParams.FirstCell) * MapWidth / GlobalParams.CellCount;
      OriginY := (CellY - GlobalParams.FirstCell) * MapHeight / GlobalParams.CellCount;
      Zone := TerrainParamsCollection.IndexOf(TerrainCells[CellX, CellY]);
      if Zone > -1 then
      begin
        Count := Math.Floor(MapWidth * TerrainCells[CellX, CellY].HillPointsDensity * MapHeight /
          Sqr(GlobalParams.CellCount) + Remainder);
        Remainder := Frac(MapWidth * TerrainCells[CellX, CellY].HillPointsDensity * MapHeight /
          Sqr(GlobalParams.CellCount) + Remainder);
        for I := 0 to Count - 1 do
        begin
          X := Random(MapWidth) / GlobalParams.CellCount + OriginX;
          Y := Random(MapHeight) / GlobalParams.CellCount + OriginY;
          Z := 0;
          Points.Add(AffineVectorMake(X, Y, Z));
        end;
      end;
    end;
  for I := 0 to TerrainParamsCollection.Count - 1 do ZoneMinHeight[I] := -1;
  for I := Points.Count - 1 downto 0 do
  begin
    PtI := Points.Data^[I];
    GetAllCellsIndices(Math.Floor(PtI[0]), Math.Floor(PtI[1]), CellX, CellY);
    Zone := TerrainParamsCollection.IndexOf(TerrainCells[CellX, CellY]);
    if Zone > -1 then
      CritDist := TerrainParamsCollection.GetTerrainParamsItem(Zone).CriticalPointsDist
    else
      CritDist := 0;
    for J := Points.Count - 1 downto I + 1 do
    begin
      PtJ := Points.Data^[J];
      GetAllCellsIndices(Math.Floor(PtJ[0]), Math.Floor(PtJ[1]), CellX, CellY);
      OtherZone := TerrainParamsCollection.IndexOf(TerrainCells[CellX, CellY]);
      if Zone = OtherZone then
        if VectorDistance(PtI, PtJ) < CritDist then
        begin
          Points.Put(I, VectorCombine(PtI, PtJ, 0.5, 0.5));
          Points.Delete(J);
          Break;
        end;
    end;
  end;
  for I := 0 to Points.Count - 1 do
  begin
    PtI := Points.Data^[I];
    GetAllCellsIndices(Math.Floor(PtI[0]), Math.Floor(PtI[1]), CellX, CellY);
    Zone := TerrainParamsCollection.IndexOf(TerrainCells[CellX, CellY]);
    if ZoneMinHeight[Zone] < 0 then
    begin
      Z := 1;
      ZoneMinHeight[Zone] := 1;
    end
    else
    begin
      Weight := Random;
      Z := Math.Power(Weight, TerrainCells[CellX, CellY].HillsHeightFactor);
    end;
    Points.Put(I, AffineVectorMake(PtI[0], PtI[1], Z));
  end;
end;
{ @end $71E438 }

{ @routine $71E930 TXMapGenerator_GenerateHills }
procedure TXMapGenerator.GenerateHills(MapWidth, MapHeight: Integer);
var
  X, Y, I, PtCount: Integer;
  Distance, Closest, SecondClosest, PointHeight, FX, FY, DX, DY, DXSq: Single;
  PtData: PAffineVectorArray;
  PtX, PtY, PtZ, PtDXSq: array of Single;
  HillCol: PMapGenSingleArray;
  {$IFDEF MAPGEN_FPC_WIN}
  HillsCtx: TMapGenHillsCtx;
  {$ENDIF}
begin
  PointHeight := 0;
  PtCount := Points.Count;
  if PtCount <= 0 then
  begin
    for X := 0 to MapWidth do
      for Y := 0 to MapHeight do
        HillsHeight[X, Y] := 0;
    Exit;
  end;
  PtData := Points.Data;
  SetLength(PtX, PtCount);
  SetLength(PtY, PtCount);
  SetLength(PtZ, PtCount);
  for I := 0 to PtCount - 1 do
  begin
    PtX[I] := PtData^[I][0];
    PtY[I] := PtData^[I][1];
    PtZ[I] := PtData^[I][2];
  end;
  {$IFDEF MAPGEN_FPC_WIN}
  if MapGenUseParallel and (MapWidth >= 16) and (MapHeight >= 0) then
  begin
    HillsCtx.Gen := Self;
    HillsCtx.MapHeight := MapHeight;
    HillsCtx.PtCount := PtCount;
    HillsCtx.PtX := @PtX[0];
    HillsCtx.PtY := @PtY[0];
    HillsCtx.PtZ := @PtZ[0];
    FramePoolParallelFor(MapWidth + 1, 8, @MapGenHillsWorker, @HillsCtx);
    Exit;
  end;
  {$ENDIF}
  SetLength(PtDXSq, PtCount);
  for X := 0 to MapWidth do
  begin
    FX := X;
    for I := 0 to PtCount - 1 do
    begin
      DX := PtX[I] - FX;
      PtDXSq[I] := DX * DX;
    end;
    HillCol := @HillsHeight[X, 0];
    for Y := 0 to MapHeight do
    begin
      FY := Y;
      Closest := MaxInt;
      SecondClosest := MaxInt;
      for I := PtCount - 1 downto 0 do
      begin
        DXSq := PtDXSq[I];
        if DXSq >= SecondClosest then Continue;
        DY := PtY[I] - FY;
        Distance := DXSq + DY * DY;
        if Distance < Closest then
        begin
          SecondClosest := Closest;
          Closest := Distance;
          PointHeight := PtZ[I];
        end
        else if Distance < SecondClosest then
          SecondClosest := Distance;
      end;
      HillCol^[Y] := (SecondClosest - Closest) * PointHeight;
    end;
  end;
end;
{ @end $71E930 }

{ @routine $71EA5C TXMapGenerator_GenerateHeightMap }
procedure TXMapGenerator.GenerateHeightMap;
var
  I, J, SideCount, Neighbors: Integer;
  Span: Single;
  SideLength, X, Y: Integer;
begin
  for I := 0 to GlobalParams.Size do
    for J := 0 to GlobalParams.Size do
      BaseHeight[I, J] := 0;
  Span := GlobalParams.HeightScale;
  SideLength := GlobalParams.Size;
  BaseHeight[0, 0] := FRandom(Span);
  BaseHeight[0, SideLength] := FRandom(Span);
  BaseHeight[SideLength, 0] := FRandom(Span);
  BaseHeight[SideLength, SideLength] := FRandom(Span);
  while SideLength > 1 do
  begin
    SideCount := GlobalParams.Size div SideLength;
    for I := 0 to SideCount - 1 do
      for J := 0 to SideCount - 1 do
      begin
        X := SideLength div 2 + I * SideLength;
        Y := SideLength div 2 + J * SideLength;
        BaseHeight[X, Y] := (BaseHeight[X - SideLength div 2, Y - SideLength div 2] +
          BaseHeight[X + SideLength div 2, Y - SideLength div 2] +
          BaseHeight[X - SideLength div 2, Y + SideLength div 2] +
          BaseHeight[X + SideLength div 2, Y + SideLength div 2]) / 4;
        BaseHeight[X, Y] := BaseHeight[X, Y] + FRandom(Span);
      end;
    for I := 0 to SideCount * 2 do
      for J := 0 to SideCount * 2 do
        if (I + J) mod 2 <> 0 then
        begin
          X := I * SideLength div 2;
          Y := J * SideLength div 2;
          Neighbors := 0;
          if X - SideLength div 2 >= 0 then
          begin
            BaseHeight[X, Y] := BaseHeight[X, Y] + BaseHeight[X - SideLength div 2, Y];
            Neighbors := Neighbors + 1;
          end;
          if X + SideLength div 2 <= GlobalParams.Size then
          begin
            BaseHeight[X, Y] := BaseHeight[X, Y] + BaseHeight[X + SideLength div 2, Y];
            Neighbors := Neighbors + 1;
          end;
          if Y - SideLength div 2 >= 0 then
          begin
            BaseHeight[X, Y] := BaseHeight[X, Y] + BaseHeight[X, Y - SideLength div 2];
            Neighbors := Neighbors + 1;
          end;
          if Y + SideLength div 2 <= GlobalParams.Size then
          begin
            BaseHeight[X, Y] := BaseHeight[X, Y] + BaseHeight[X, Y + SideLength div 2];
            Neighbors := Neighbors + 1;
          end;
          BaseHeight[X, Y] := BaseHeight[X, Y] / Neighbors + FRandom(Span);
        end;
    SideLength := SideLength div 2;
    Span := Span * GlobalParams.Sharpness;
  end;
end;
{ @end $71EA5C }

{ @routine $71EE14 TXMapGenerator_CombineHeightMapWithHills }
procedure TXMapGenerator.CombineHeightMapWithHills(MapWidth, MapHeight: Integer);
var
  CellX, CellY: Integer;
  BaseWeight, HillWeight: Single;
  X, Y: Integer;
  {$IFDEF MAPGEN_FPC_WIN}
  LimX, LimY: Integer;
  CellYTable: array of Integer;
  CombineCtx: TMapGenCombineCtx;
  {$ENDIF}
begin
  {$IFDEF MAPGEN_FPC_WIN}
  LimX := MinInteger(MapWidth, Width + MapScale);
  LimY := MinInteger(MapHeight, Height + MapScale);
  if MapGenUseParallel and (LimX >= 32) and (LimY >= 0) and (MapHeight > 0) and (GlobalParams.CellCount > 0) then
  begin
    SetLength(CellYTable, LimY + 1);
    for Y := 0 to LimY do
    begin
      CellY := GlobalParams.FirstCell + Math.Floor(Y / (MapHeight / GlobalParams.CellCount));
      if CellY > GlobalParams.LastCell then CellY := GlobalParams.LastCell;
      CellYTable[Y] := CellY;
    end;
    CombineCtx.Gen := Self;
    CombineCtx.MapWidth := MapWidth;
    CombineCtx.LimY := LimY;
    CombineCtx.FirstCell := GlobalParams.FirstCell;
    CombineCtx.LastCell := GlobalParams.LastCell;
    CombineCtx.CellCount := GlobalParams.CellCount;
    CombineCtx.CellYTable := @CellYTable[0];
    FramePoolParallelFor(LimX + 1, 16, @MapGenCombineWorker, @CombineCtx);
    Exit;
  end;
  {$ENDIF}
  for X := 0 to MapWidth do
    for Y := 0 to MapHeight do
      if (X <= Width + MapScale) and (Y <= Height + MapScale) then
      begin
        CellX := GlobalParams.FirstCell + Math.Floor(X / (MapWidth / GlobalParams.CellCount));
        CellY := GlobalParams.FirstCell + Math.Floor(Y / (MapHeight / GlobalParams.CellCount));
        if CellX > GlobalParams.LastCell then CellX := GlobalParams.LastCell;
        if CellY > GlobalParams.LastCell then CellY := GlobalParams.LastCell;
        BaseWeight := TerrainCells[CellX, CellY].GlobalMixFactor;
        HillWeight := TerrainCells[CellX, CellY].LocalMixFactor;
        BaseHeight[X, Y] := BaseWeight * BaseHeight[X, Y] + HillWeight * HillsHeight[X, Y];
      end;
end;
{ @end $71EE14 }

{ @routine $71EF40 TXMapGenerator_NormalizeLocalHeightMap }
procedure TXMapGenerator.NormalizeLocalHeightMap(Grid: TXHeightMap; MapWidth, MapHeight: Integer);
var
  HighValue, LowValue, Fraction, ScaleX, ScaleY: Single;
  BlockX, BlockY, X, Y, LocalX, LocalY, CellX, CellY, Zone: Integer;
begin
  for X := 0 to TerrainParamsCollection.Count - 1 do
  begin
    ZoneMinHeight[X] := 3.4e38;
    ZoneMaxHeight[X] := -3.4e38;
  end;
  ScaleX := MapWidth / GlobalParams.CellCount;
  ScaleY := MapHeight / GlobalParams.CellCount;
  with GlobalParams do
    for BlockX := FirstCell div CellsResolution to LastCell div CellsResolution do
      for BlockY := FirstCell div CellsResolution to LastCell div CellsResolution do
      begin
        for X := 0 to TerrainParamsCollection.Count - 1 do
        begin
          ZoneMinHeight[X] := 3.4e38;
          ZoneMaxHeight[X] := -3.4e38;
        end;
        for LocalX := FirstCell mod CellsResolution to LastCell mod CellsResolution do
          for LocalY := FirstCell mod CellsResolution to LastCell mod CellsResolution do
          begin
            CellX := BlockX * CellsResolution + LocalX;
            CellY := BlockY * CellsResolution + LocalY;
            Zone := TerrainParamsCollection.IndexOf(TerrainCells[CellX, CellY]);
            if Zone > -1 then
              for X := Math.Floor((CellX - GlobalParams.FirstCell) * ScaleX) to
                Math.Floor((CellX - GlobalParams.FirstCell + 1) * ScaleX) - 1 do
                for Y := Math.Floor((CellY - GlobalParams.FirstCell) * ScaleY) to
                  Math.Floor((CellY - GlobalParams.FirstCell + 1) * ScaleY) - 1 do
                  begin
                    if Grid[X, Y] < ZoneMinHeight[Zone] then ZoneMinHeight[Zone] := Grid[X, Y];
                    if Grid[X, Y] > ZoneMaxHeight[Zone] then ZoneMaxHeight[Zone] := Grid[X, Y];
                  end;
          end;
        for LocalX := FirstCell mod CellsResolution to LastCell mod CellsResolution do
          for LocalY := FirstCell mod CellsResolution to LastCell mod CellsResolution do
          begin
            CellX := BlockX * CellsResolution + LocalX;
            CellY := BlockY * CellsResolution + LocalY;
            Zone := TerrainParamsCollection.IndexOf(TerrainCells[CellX, CellY]);
            if Zone > -1 then
            begin
              HighValue := TerrainCells[CellX, CellY].MaxHeight;
              LowValue := TerrainCells[CellX, CellY].MinHeight;
              if HighValue - LowValue > 1e-6 then
                for X := Math.Floor((CellX - GlobalParams.FirstCell) * ScaleX) to
                  Math.Floor((CellX - GlobalParams.FirstCell + 1) * ScaleX) - 1 do
                  for Y := Math.Floor((CellY - GlobalParams.FirstCell) * ScaleY) to
                    Math.Floor((CellY - GlobalParams.FirstCell + 1) * ScaleY) - 1 do
                    begin
                      if ZoneMaxHeight[Zone] > ZoneMinHeight[Zone] then
                        Fraction := (Grid[X, Y] - ZoneMinHeight[Zone]) /
                          (ZoneMaxHeight[Zone] - ZoneMinHeight[Zone])
                      else
                        Fraction := 0;
                      Grid[X, Y] := (HighValue - LowValue) * Fraction + LowValue;
                    end;
            end;
          end;
      end;
end;
{ @end $71EF40 }

procedure TXMapGenerator.NormalizeHeightMap(Grid: TXHeightMap; Minimum, Maximum: Single);
var
  X, Y: Integer;
  Lowest, Highest, Fraction: Single;
begin
  Lowest := 3.4e38;
  Highest := -3.4e38;
  for X := 0 to Terrain.Width do
    for Y := 0 to Terrain.Height do
    begin
      if Grid[X, Y] < Lowest then Lowest := Grid[X, Y];
      if Grid[X, Y] > Highest then Highest := Grid[X, Y];
    end;
  if Abs(Highest - Lowest) < 0.000001 then Exit;
  for X := 0 to GlobalParams.Size do
    for Y := 0 to GlobalParams.Size do
    begin
      Fraction := (Grid[X, Y] - Lowest) / (Highest - Lowest);
      Grid[X, Y] := (Maximum - Minimum) * Fraction + Minimum;
    end;
end;

procedure TXMapGenerator.NormalizeHillsInCells;
begin
end;

{ @routine $71F420 TXMapGenerator_NormalizeHillsOnMap }
procedure TXMapGenerator.NormalizeHillsOnMap(MapWidth, MapHeight: Integer);
var
  LowValue, HighValue, MinHill, MaxHill, Fraction: Single;
  Zone, StartX, StartY, EndX, EndY, BlockX, BlockY, LocalX, LocalY, CellX, CellY, X, Y: Integer;
begin
  with GlobalParams do
    for BlockX := FirstCell div CellsResolution to LastCell div CellsResolution do
      for BlockY := FirstCell div CellsResolution to LastCell div CellsResolution do
      begin
        for CellX := 0 to TerrainParamsCollection.Count - 1 do
        begin
          ZoneMinHeight[CellX] := 3.4e38;
          ZoneMaxHeight[CellX] := -3.4e38;
        end;
        for LocalX := FirstCell mod CellsResolution to LastCell mod CellsResolution do
          for LocalY := FirstCell mod CellsResolution to LastCell mod CellsResolution do
          begin
            CellX := BlockX * CellsResolution + LocalX;
            CellY := BlockY * CellsResolution + LocalY;
            Zone := TerrainParamsCollection.IndexOf(TerrainCells[CellX, CellY]);
            if Zone > -1 then
            begin
              StartX := Math.Floor((CellX - GlobalParams.FirstCell) * MapWidth / GlobalParams.CellCount);
              StartY := Math.Floor((CellY - GlobalParams.FirstCell) * MapHeight / GlobalParams.CellCount);
              if CellX < GlobalParams.CellCount - 1 then
                EndX := Math.Floor((CellX - GlobalParams.FirstCell + 1) * MapWidth / GlobalParams.CellCount - 1)
              else EndX := MapWidth;
              if CellY < GlobalParams.CellCount - 1 then
                EndY := Math.Floor((CellY - GlobalParams.FirstCell + 1) * MapHeight / GlobalParams.CellCount - 1)
              else EndY := MapHeight;
              for X := StartX to EndX do
                for Y := StartY to EndY do
                  begin
                    if HillsHeight[X, Y] < ZoneMinHeight[Zone] then ZoneMinHeight[Zone] := HillsHeight[X, Y];
                    if HillsHeight[X, Y] > ZoneMaxHeight[Zone] then ZoneMaxHeight[Zone] := HillsHeight[X, Y];
                  end;
            end;
          end;
        LowValue := 0;
        for LocalX := FirstCell mod CellsResolution to LastCell mod CellsResolution do
          for LocalY := FirstCell mod CellsResolution to LastCell mod CellsResolution do
          begin
            CellX := BlockX * CellsResolution + LocalX;
            CellY := BlockY * CellsResolution + LocalY;
            Zone := TerrainParamsCollection.IndexOf(TerrainCells[CellX, CellY]);
            if Zone > -1 then
            begin
              HighValue := TerrainCells[CellX, CellY].MaxHillsHeight;
              StartX := Math.Floor((CellX - GlobalParams.FirstCell) * MapWidth / GlobalParams.CellCount);
              StartY := Math.Floor((CellY - GlobalParams.FirstCell) * MapHeight / GlobalParams.CellCount);
              MinHill := ZoneMinHeight[Zone];
              MaxHill := ZoneMaxHeight[Zone];
              if CellX <= GlobalParams.LastCell then
                EndX := Math.Floor((CellX - GlobalParams.FirstCell + 1) * MapWidth / GlobalParams.CellCount - 1)
              else EndX := MapWidth;
              if CellY <= GlobalParams.LastCell then
                EndY := Math.Floor((CellY - GlobalParams.FirstCell + 1) * MapHeight / GlobalParams.CellCount - 1)
              else EndY := MapHeight;
              for X := StartX to EndX do
                for Y := StartY to EndY do
                  begin
                    if MaxHill > MinHill then
                      Fraction := (HillsHeight[X, Y] - MinHill) / (MaxHill - MinHill)
                    else
                      Fraction := 0;
                    HillsHeight[X, Y] := (HighValue - LowValue) * Fraction + LowValue;
                  end;
            end;
          end;
      end;
end;
{ @end $71F420 }

{ @routine $71F968 TXMapGenerator_MakeThermalErosion }
procedure TXMapGenerator.MakeThermalErosion(Grid: TXHeightMap; MapWidth, MapHeight: Integer);
var
  X, Y, Pass, PresetIndex, CellX, CellY, CellDim: Integer;
  Difference, Total, Largest, CurrentHeight, NeighborHeight, Transfer, SmoothLevel, SmoothFactor: Single;
  Preset: TXTerrainLocalParamsItem;
  MaxPasses, DX, DY: Integer;
  CellXTable, CellYTable: array of Integer;
  CellPasses: array of array of Integer;
  CellLevel, CellFactor: array of array of Single;
  ColPrev, ColCur, ColNext: PMapGenSingleArray;
  D0, D1, D2, D3, D4, D5, D6, D7: Single;
begin
  for X := 0 to TerrainParamsCollection.Count - 1 do
    ZoneMaxHeight[X] := TerrainParamsCollection.GetTerrainParamsItem(X).SmoothPasses;
  MaxPasses := 0;
  for X := GlobalParams.FirstCell to GlobalParams.LastCell do
    for Y := GlobalParams.FirstCell to GlobalParams.LastCell do
      if MaxPasses < TerrainCells[X, Y].SmoothPasses then
        MaxPasses := TerrainCells[X, Y].SmoothPasses;
  if (MaxPasses <= 0) or (MapWidth <= 0) or (MapHeight <= 0) then Exit;
  SetLength(CellXTable, MapWidth);
  for X := 0 to MapWidth - 1 do
    GetAllCellsIndices(X, 0, CellXTable[X], CellY);
  SetLength(CellYTable, MapHeight);
  for Y := 0 to MapHeight - 1 do
    GetAllCellsIndices(0, Y, CellX, CellYTable[Y]);
  CellDim := Length(TerrainCells);
  SetLength(CellPasses, CellDim, CellDim);
  SetLength(CellLevel, CellDim, CellDim);
  SetLength(CellFactor, CellDim, CellDim);
  for CellX := 0 to CellDim - 1 do
    for CellY := 0 to CellDim - 1 do
    begin
      Preset := TerrainCells[CellX, CellY];
      PresetIndex := TerrainParamsCollection.IndexOf(Preset);
      if PresetIndex >= 0 then
      begin
        CellPasses[CellX, CellY] := Preset.SmoothPasses;
        CellLevel[CellX, CellY] := Preset.SmoothLevel;
        CellFactor[CellX, CellY] := Preset.SmoothFactor;
      end
      else
      begin
        CellPasses[CellX, CellY] := 0;
        CellLevel[CellX, CellY] := 0;
        CellFactor[CellX, CellY] := 0;
      end;
    end;
  for Pass := MaxPasses - 1 downto 0 do
    for X := 0 to MapWidth - 1 do
    begin
      CellX := CellXTable[X];
      if (X > 0) and (X < MapWidth - 1) then
      begin
        ColPrev := @Grid[X - 1, 0];
        ColCur := @Grid[X, 0];
        ColNext := @Grid[X + 1, 0];
        for Y := 0 to MapHeight - 1 do
        begin
          CellY := CellYTable[Y];
          if Pass < CellPasses[CellX, CellY] then
          begin
            SmoothLevel := CellLevel[CellX, CellY];
            SmoothFactor := CellFactor[CellX, CellY];
            CurrentHeight := ColCur^[Y];
            Largest := -3.4E38;
            Total := 0;
            if (Y > 0) and (Y < MapHeight - 1) then
            begin
              D0 := CurrentHeight - ColPrev^[Y - 1];
              if D0 > SmoothLevel then begin Total := Total + D0; if D0 > Largest then Largest := D0; end;
              D1 := CurrentHeight - ColPrev^[Y];
              if D1 > SmoothLevel then begin Total := Total + D1; if D1 > Largest then Largest := D1; end;
              D2 := CurrentHeight - ColPrev^[Y + 1];
              if D2 > SmoothLevel then begin Total := Total + D2; if D2 > Largest then Largest := D2; end;
              D3 := CurrentHeight - ColCur^[Y - 1];
              if D3 > SmoothLevel then begin Total := Total + D3; if D3 > Largest then Largest := D3; end;
              D4 := CurrentHeight - ColCur^[Y + 1];
              if D4 > SmoothLevel then begin Total := Total + D4; if D4 > Largest then Largest := D4; end;
              D5 := CurrentHeight - ColNext^[Y - 1];
              if D5 > SmoothLevel then begin Total := Total + D5; if D5 > Largest then Largest := D5; end;
              D6 := CurrentHeight - ColNext^[Y];
              if D6 > SmoothLevel then begin Total := Total + D6; if D6 > Largest then Largest := D6; end;
              D7 := CurrentHeight - ColNext^[Y + 1];
              if D7 > SmoothLevel then begin Total := Total + D7; if D7 > Largest then Largest := D7; end;
              if Largest > SmoothLevel then
              begin
                Transfer := (Largest - SmoothLevel) * SmoothFactor;
                if D0 > SmoothLevel then ColPrev^[Y - 1] := Transfer * D0 / Total + ColPrev^[Y - 1];
                if D1 > SmoothLevel then ColPrev^[Y] := Transfer * D1 / Total + ColPrev^[Y];
                if D2 > SmoothLevel then ColPrev^[Y + 1] := Transfer * D2 / Total + ColPrev^[Y + 1];
                if D3 > SmoothLevel then ColCur^[Y - 1] := Transfer * D3 / Total + ColCur^[Y - 1];
                if D4 > SmoothLevel then ColCur^[Y + 1] := Transfer * D4 / Total + ColCur^[Y + 1];
                if D5 > SmoothLevel then ColNext^[Y - 1] := Transfer * D5 / Total + ColNext^[Y - 1];
                if D6 > SmoothLevel then ColNext^[Y] := Transfer * D6 / Total + ColNext^[Y];
                if D7 > SmoothLevel then ColNext^[Y + 1] := Transfer * D7 / Total + ColNext^[Y + 1];
                ColCur^[Y] := CurrentHeight - Transfer;
              end;
            end
            else
            begin
              for DX := -1 to 1 do
                for DY := -1 to 1 do
                  if ((DX <> 0) or (DY <> 0)) and
                    (Y + DY >= 0) and (Y + DY < MapHeight) then
                  begin
                    NeighborHeight := Grid[X + DX, Y + DY];
                    Difference := CurrentHeight - NeighborHeight;
                    if Difference > SmoothLevel then
                    begin
                      Total := Total + Difference;
                      if Difference > Largest then Largest := Difference;
                    end;
                  end;
              if Largest > SmoothLevel then
              begin
                Transfer := (Largest - SmoothLevel) * SmoothFactor;
                for DX := -1 to 1 do
                  for DY := -1 to 1 do
                    if ((DX <> 0) or (DY <> 0)) and
                      (Y + DY >= 0) and (Y + DY < MapHeight) then
                    begin
                      NeighborHeight := Grid[X + DX, Y + DY];
                      Difference := CurrentHeight - NeighborHeight;
                      if Difference > SmoothLevel then
                        Grid[X + DX, Y + DY] := Transfer * Difference / Total + NeighborHeight;
                    end;
                ColCur^[Y] := CurrentHeight - Transfer;
              end;
            end;
          end;
        end;
      end
      else
      begin
        for Y := 0 to MapHeight - 1 do
        begin
          CellY := CellYTable[Y];
          if Pass < CellPasses[CellX, CellY] then
          begin
            SmoothLevel := CellLevel[CellX, CellY];
            SmoothFactor := CellFactor[CellX, CellY];
            CurrentHeight := Grid[X, Y];
            Largest := -3.4E38;
            Total := 0;
            for DX := -1 to 1 do
              for DY := -1 to 1 do
                if ((DX <> 0) or (DY <> 0)) and
                  (X + DX >= 0) and (X + DX < MapWidth) and
                  (Y + DY >= 0) and (Y + DY < MapHeight) then
                begin
                  NeighborHeight := Grid[X + DX, Y + DY];
                  Difference := CurrentHeight - NeighborHeight;
                  if Difference > SmoothLevel then
                  begin
                    Total := Total + Difference;
                    if Difference > Largest then Largest := Difference;
                  end;
                end;
            if Largest > SmoothLevel then
            begin
              Transfer := (Largest - SmoothLevel) * SmoothFactor;
              for DX := -1 to 1 do
                for DY := -1 to 1 do
                  if ((DX <> 0) or (DY <> 0)) and
                    (X + DX >= 0) and (X + DX < MapWidth) and
                    (Y + DY >= 0) and (Y + DY < MapHeight) then
                  begin
                    NeighborHeight := Grid[X + DX, Y + DY];
                    Difference := CurrentHeight - NeighborHeight;
                    if Difference > SmoothLevel then
                      Grid[X + DX, Y + DY] := Transfer * Difference / Total + NeighborHeight;
                  end;
              Grid[X, Y] := CurrentHeight - Transfer;
            end;
          end;
        end;
      end;
    end;
end;
{ @end $71F968 }

procedure TXMapGenerator.MakeUpgradedErosion(Grid: TXHeightMap);
var
  X, Y, DX, DY, LowestX, LowestY, CellX, CellY: Integer;
  Difference, Transfer, Current, Largest, Neighbor: Single;
begin
  for X := 0 to GlobalParams.Size do
    for Y := 0 to GlobalParams.Size do
    begin
      Current := Grid[X, Y];
      Largest := 0;
      LowestX := -1;
      LowestY := -1;
      GetAllCellsIndices(X, Y, CellX, CellY);
      for DX := -1 to 1 do
        for DY := -1 to 1 do
          if ((DX <> 0) or (DY <> 0)) and
            (X + DX >= 0) and (X + DX <= GlobalParams.Size) and
            (Y + DY >= 0) and (Y + DY <= GlobalParams.Size) then
          begin
            Neighbor := Grid[X + DX, Y + DY];
            Difference := Current - Neighbor;
            if Difference > Largest then
            begin
              Largest := Difference;
              LowestX := X + DX;
              LowestY := Y + DY;
            end;
          end;
      if (Largest > 0) and (Largest >= TerrainCells[CellX, CellY].SmoothLevel) then
      begin
        Transfer := Largest * 0.5;
        Grid[LowestX, LowestY] := Grid[LowestX, LowestY] + Transfer;
        Grid[X, Y] := Grid[X, Y] - Transfer;
      end;
    end;
end;

procedure TXMapGenerator.AddNewWater(Amount: Single);
var
  X, Y: Integer;
begin
  for X := 0 to GlobalParams.Size do
    for Y := 0 to GlobalParams.Size do
      WaterMap[X, Y] := WaterMap[X, Y] + Amount;
end;

procedure TXMapGenerator.DissolveMaterial(Factor: Single);
var
  X, Y: Integer;
begin
  for X := 0 to GlobalParams.Size do
    for Y := 0 to GlobalParams.Size do
    begin
      BaseHeight[X, Y] := BaseHeight[X, Y] - Factor * WaterMap[X, Y];
      SedimentMap[X, Y] := SedimentMap[X, Y] + Factor * WaterMap[X, Y];
    end;
end;

procedure TXMapGenerator.WaterAndSedimentTransportation;
var
  X, Y: Integer;
  DX, DY, LowerCount: Integer;
  TotalDrop, Flow, Head, Load, Surface, Average, Sediment, Water, Neighbor, Drop: Single;
begin
  for X := 0 to GlobalParams.Size do
    for Y := 0 to GlobalParams.Size do
    begin
      Surface := BaseHeight[X, Y] + WaterMap[X, Y];
      Water := WaterMap[X, Y];
      Sediment := SedimentMap[X, Y];
      TotalDrop := 0;
      Average := 0;
      LowerCount := 0;
      for DX := -1 to 1 do
        for DY := -1 to 1 do
          if ((DX <> 0) or (DY <> 0)) and
            (X + DX >= 0) and (X + DX <= GlobalParams.Size) and
            (Y + DY >= 0) and (Y + DY <= GlobalParams.Size) then
          begin
            Neighbor := BaseHeight[X + DX, Y + DY] + WaterMap[X + DX, Y + DY];
            Drop := Surface - Neighbor;
            if Drop > 0 then
            begin
              LowerCount := LowerCount + 1;
              Average := Average + Neighbor;
              TotalDrop := TotalDrop + Drop;
            end;
          end;
      if LowerCount <> 0 then
      begin
        Average := Average / LowerCount;
        Head := Surface - Average;
        if Head > 0 then
        begin
          for DX := -1 to 1 do
            for DY := -1 to 1 do
              if ((DX <> 0) or (DY <> 0)) and
                (X + DX >= 0) and (X + DX <= GlobalParams.Size) and
                (Y + DY >= 0) and (Y + DY <= GlobalParams.Size) then
              begin
                Neighbor := BaseHeight[X + DX, Y + DY] + WaterMap[X + DX, Y + DY];
                Drop := Surface - Neighbor;
                if Drop > 0 then
                begin
                  Flow := MinFloat(Water, Head) * Drop / TotalDrop;
                  Load := Sediment * Flow / Water;
                  WaterMap[X + DX, Y + DY] := WaterMap[X + DX, Y + DY] + Flow;
                  SedimentMap[X + DX, Y + DY] := SedimentMap[X + DX, Y + DY] + Load;
                end;
              end;
          WaterMap[X, Y] := Water - MinFloat(Water, Head);
        end;
      end;
    end;
end;

procedure TXMapGenerator.OptimizedWaterAndSedimentTransportation;
var
  X, Y: Integer;
  TotalDrop, Flow, Head, Load, Surface, Average, Sediment, Water, Neighbor, Drop: Single;
begin
  for X := 0 to GlobalParams.Size do
    for Y := 0 to GlobalParams.Size do
    begin
      Surface := BaseHeight[X, Y] + WaterMap[X, Y];
      Water := WaterMap[X, Y];
      Sediment := SedimentMap[X, Y];
      TotalDrop := 0;
      Average := 0;
      if X < GlobalParams.Size then
      begin
        Neighbor := BaseHeight[X + 1, Y] + WaterMap[X + 1, Y];
        Average := Average + Neighbor;
        Drop := Surface - Neighbor;
        if Drop > 0 then TotalDrop := TotalDrop + Drop;
      end;
      if Y < GlobalParams.Size then
      begin
        Neighbor := BaseHeight[X, Y + 1] + WaterMap[X, Y + 1];
        Average := Average + Neighbor;
        Drop := Surface - Neighbor;
        if Drop > 0 then TotalDrop := TotalDrop + Drop;
      end;
      if X > 0 then
      begin
        Neighbor := BaseHeight[X - 1, Y] + WaterMap[X - 1, Y];
        Average := Average + Neighbor;
        Drop := Surface - Neighbor;
        if Drop > 0 then TotalDrop := TotalDrop + Drop;
      end;
      if Y > 0 then
      begin
        Neighbor := BaseHeight[X, Y - 1] + WaterMap[X, Y - 1];
        Average := Average + Neighbor;
        Drop := Surface - Neighbor;
        if Drop > 0 then TotalDrop := TotalDrop + Drop;
      end;
      Average := Average * 0.25;
      Head := Surface - Average;
      if Head > 0 then
      begin
        if X < GlobalParams.Size then
        begin
          Neighbor := BaseHeight[X + 1, Y] + WaterMap[X + 1, Y];
          Drop := Surface - Neighbor;
          if Drop > 0 then
          begin
            Flow := MinFloat(Water, Head) * Drop / TotalDrop;
            Load := Sediment * Flow / Water;
            WaterMap[X + 1, Y] := WaterMap[X + 1, Y] + Flow;
            SedimentMap[X + 1, Y] := SedimentMap[X + 1, Y] + Load;
          end;
        end;
        if Y < GlobalParams.Size then
        begin
          Neighbor := BaseHeight[X, Y + 1] + WaterMap[X, Y + 1];
          Drop := Surface - Neighbor;
          if Drop > 0 then
          begin
            Flow := MinFloat(Water, Head) * Drop / TotalDrop;
            Load := Sediment * Flow / Water;
            WaterMap[X, Y + 1] := WaterMap[X, Y + 1] + Flow;
            SedimentMap[X, Y + 1] := SedimentMap[X, Y + 1] + Load;
          end;
        end;
        if X > 0 then
        begin
          Neighbor := BaseHeight[X - 1, Y] + WaterMap[X - 1, Y];
          Drop := Surface - Neighbor;
          if Drop > 0 then
          begin
            Flow := MinFloat(Water, Head) * Drop / TotalDrop;
            Load := Sediment * Flow / Water;
            WaterMap[X - 1, Y] := WaterMap[X - 1, Y] + Flow;
            SedimentMap[X - 1, Y] := SedimentMap[X - 1, Y] + Load;
          end;
        end;
        if Y > 0 then
        begin
          Neighbor := BaseHeight[X, Y - 1] + WaterMap[X, Y - 1];
          Drop := Surface - Neighbor;
          if Drop > 0 then
          begin
            Flow := MinFloat(Water, Head) * Drop / TotalDrop;
            Load := Sediment * Flow / Water;
            WaterMap[X, Y - 1] := WaterMap[X, Y - 1] + Flow;
            SedimentMap[X, Y - 1] := SedimentMap[X, Y - 1] + Load;
          end;
        end;
        WaterMap[X, Y] := Water - MinFloat(Water, Head);
      end;
    end;
end;

procedure TXMapGenerator.BetterOptimizedWaterAndSedimentTransportation;
var
  X, Y: Integer;
  DX, DY: Integer;
  Neighbor, Flow, Head, Load, Surface, Sediment, Water, Lowest: Single;
begin
  for X := 0 to GlobalParams.Size do
    for Y := 0 to GlobalParams.Size do
    begin
      Surface := BaseHeight[X, Y] + WaterMap[X, Y];
      Water := WaterMap[X, Y];
      Sediment := SedimentMap[X, Y];
      Lowest := 3.4e38;
      DX := 0;
      DY := 0;
      if X < GlobalParams.Size then
      begin
        Neighbor := BaseHeight[X + 1, Y] + WaterMap[X + 1, Y];
        if (Surface - Neighbor > 0) and (Neighbor < Lowest) then
        begin
          Lowest := Neighbor;
          DX := 1;
          DY := 0;
        end;
      end;
      if Y < GlobalParams.Size then
      begin
        Neighbor := BaseHeight[X, Y + 1] + WaterMap[X, Y + 1];
        if (Surface - Neighbor > 0) and (Neighbor < Lowest) then
        begin
          Lowest := Neighbor;
          DX := 0;
          DY := 1;
        end;
      end;
      if X > 0 then
      begin
        Neighbor := BaseHeight[X - 1, Y] + WaterMap[X - 1, Y];
        if (Surface - Neighbor > 0) and (Neighbor < Lowest) then
        begin
          Lowest := Neighbor;
          DX := -1;
          DY := 0;
        end;
      end;
      if Y > 0 then
      begin
        Neighbor := BaseHeight[X, Y - 1] + WaterMap[X, Y - 1];
        if (Surface - Neighbor > 0) and (Neighbor < Lowest) then
        begin
          Lowest := Neighbor;
          DX := 0;
          DY := -1;
        end;
      end;
      { The last sampled neighbor must stand above the chosen destination. }
      if (Lowest < 1000) and (Neighbor > Lowest) then
      begin
        Head := (Surface - Lowest) * 0.5;
        Flow := MinFloat(Water, Head);
        Load := Sediment * Flow / Water;
        WaterMap[X + DX, Y + DY] := WaterMap[X + DX, Y + DY] + Flow;
        SedimentMap[X + DX, Y + DY] := SedimentMap[X + DX, Y + DY] + Load;
        WaterMap[X, Y] := Water - Flow;
      end;
    end;
end;

procedure TXMapGenerator.WaterEvaporation(Factor: Single);
var
  X, Y: Integer;
begin
  for X := 0 to GlobalParams.Size do
    for Y := 0 to GlobalParams.Size do
      WaterMap[X, Y] := WaterMap[X, Y] * (1 - Factor);
end;

procedure TXMapGenerator.DepositionOfSediment(Factor: Single);
var
  X, Y: Integer;
  Capacity, Deposit: Single;
begin
  for X := 0 to GlobalParams.Size do
    for Y := 0 to GlobalParams.Size do
    begin
      Capacity := Factor * WaterMap[X, Y];
      if SedimentMap[X, Y] > Capacity then
      begin
        Deposit := SedimentMap[X, Y] - Capacity;
        SedimentMap[X, Y] := SedimentMap[X, Y] - Deposit;
        BaseHeight[X, Y] := BaseHeight[X, Y] + Deposit;
      end;
    end;
end;

procedure TXMapGenerator.MakeHydraulicErosion(Grid: TXHeightMap);
begin
  AddNewWater(1);
  DissolveMaterial(0.01);
  WaterAndSedimentTransportation;
  WaterEvaporation(0.5);
  DepositionOfSediment(0.1);
end;

procedure TXMapGenerator.MakeOptimizedHydraulicErosion(Grid: TXHeightMap);
begin
  AddNewWater(1);
  DissolveMaterial(0.01);
  BetterOptimizedWaterAndSedimentTransportation;
  WaterEvaporation(0.5);
  DepositionOfSediment(0.1);
end;

{ @routine $71FCE0 TXMapGenerator_GenerateOffsetMap }
procedure TXMapGenerator.GenerateOffsetMap(MapWidth, MapHeight: Integer);
var
  CellX, CellY, LimitX, LimitY: Integer;
  X, Y: Integer;
begin
  LimitX := MinInteger(High(Hills), MapWidth);
  LimitY := MinInteger(High(Hills[0]), MapHeight);
  for X := 0 to LimitX - 1 do
    for Y := 0 to LimitY - 1 do
    begin
      GetAllCellsIndices(X, Y, CellX, CellY);
      Hills[X, Y] := (Random - 0.5) * TerrainCells[CellX, CellY].OffsetRadius;
      Noise[X, Y] := (Random - 0.5) * TerrainCells[CellX, CellY].OffsetRadius;
    end;
end;
{ @end $71FCE0 }

{ @routine $71FDC4 TXMapGenerator_ImplementOffsetMap }
procedure TXMapGenerator.ImplementOffsetMap(Grid: TXHeightMap; MapWidth, MapHeight: Integer);
var
  X, Y, SourceX, SourceY, NextY, NextX: Integer;
  PX, PY, SX, SY, RowHeight, ColumnHeight, BlendX, BlendY: Single;
  Source: TXHeightMap;
  {$IFDEF MAPGEN_FPC_WIN}
  OffsetCtx: TMapGenOffsetCtx;
  {$ENDIF}
begin
  SetLength(Source, High(Grid), High(Grid[0]));
  {$IFDEF MAPGEN_FPC_WIN}
  if (MapWidth > 0) and (MapHeight > 0) then
  begin
    for X := 0 to MapWidth - 1 do
      Move(Grid[X, 0], Source[X, 0], MapHeight * SizeOf(Single));
    if MapGenUseParallel and (MapWidth >= 32) then
    begin
      OffsetCtx.Gen := Self;
      OffsetCtx.Grid := @Grid;
      OffsetCtx.Source := @Source;
      OffsetCtx.MapWidth := MapWidth;
      OffsetCtx.MapHeight := MapHeight;
      FramePoolParallelFor(MapWidth, 16, @MapGenOffsetWorker, @OffsetCtx);
      Source := nil;
      Exit;
    end;
  end
  else
  {$ENDIF}
  for X := 0 to MapWidth - 1 do
    for Y := 0 to MapHeight - 1 do
      Source[X, Y] := Grid[X, Y];
  for Y := 0 to MapHeight - 1 do
    for X := 0 to MapWidth - 1 do
    begin
      PX := X;
      PY := Y;
      SX := PX + Hills[X, Y];
      SY := PY + Noise[X, Y];
      if (SX >= 0) and (SY >= 0) and (SX < MapWidth - 1) and (SY < MapHeight - 1) then
      begin
        SourceX := Math.Floor(SX);
        SourceY := Math.Floor(SY);
        NextX := SourceX + 1;
        NextY := SourceY + 1;
        BlendX := SX - SourceX;
        BlendY := SY - SourceY;
        RowHeight := OSWGeometry.Lerp(Source[SourceX, SourceY], Source[NextX, SourceY], BlendX);
        ColumnHeight := OSWGeometry.Lerp(Source[SourceX, SourceY], Source[SourceX, NextY], BlendY);
        Grid[X, Y] := OSWGeometry.Lerp(RowHeight, ColumnHeight, 0.5);
      end;
    end;
  Source := nil;
end;
{ @end $71FDC4 }

procedure TXMapGenerator.SaveHeightMapToCanvas(Canvas: TCanvas);
var
  MaxHeight, MinHeight: Single;
  X, Y: Integer;
begin
  MaxHeight := -3.4e38;
  MinHeight := 3.4e38;
  for X := 0 to Terrain.Width do
    for Y := 0 to Terrain.Height do
    begin
      if BaseHeight[X, Y] < MinHeight then MinHeight := BaseHeight[X, Y];
      if BaseHeight[X, Y] > MaxHeight then MaxHeight := BaseHeight[X, Y];
    end;
  for X := 0 to Terrain.Width do
    for Y := 0 to Terrain.Height do
      Canvas.Pixels[X, Y] := Math.Floor((BaseHeight[X, Y] - MinHeight) /
        (MaxHeight - MinHeight) * 256) * $010101;
end;

procedure TXMapGenerator.SaveHeightMapToBitmap(Bitmap: TBitmap);
{$IFDEF FPC}
var
  MaxHeight, MinHeight, InvRange: Single;
  X, Y, W, H, Row, Gray, BPP, ROff, GOff, BOff: Integer;
  RI: TRawImage;
  P: PByte;
  BottomUp: Boolean;
begin
  if Bitmap = nil then Exit;
  W := Terrain.Width;
  H := Terrain.Height;
  MaxHeight := -3.4e38;
  MinHeight := 3.4e38;
  for X := 0 to W do
    for Y := 0 to H do
    begin
      if BaseHeight[X, Y] < MinHeight then MinHeight := BaseHeight[X, Y];
      if BaseHeight[X, Y] > MaxHeight then MaxHeight := BaseHeight[X, Y];
    end;
  if MaxHeight > MinHeight then InvRange := 256.0 / (MaxHeight - MinHeight)
  else InvRange := 0;
  if (Bitmap.Width <= W) or (Bitmap.Height <= H) then
  begin
    Bitmap.PixelFormat := pf24bit;
    Bitmap.Width := W + 1;
    Bitmap.Height := H + 1;
  end;
  Bitmap.BeginUpdate(False);
  try
    RI := Bitmap.RawImage;
    if (RI.Data <> nil) and
       (RI.Description.BitsPerPixel in [24, 32]) and
       (RI.Description.ByteOrder = riboLSBFirst) and
       (RI.Description.RedPrec = 8) and
       (RI.Description.GreenPrec = 8) and
       (RI.Description.BluePrec = 8) and
       ((RI.Description.RedShift and 7) = 0) and
       ((RI.Description.GreenShift and 7) = 0) and
       ((RI.Description.BlueShift and 7) = 0) then
    begin
      BPP := RI.Description.BitsPerPixel shr 3;
      ROff := RI.Description.RedShift shr 3;
      GOff := RI.Description.GreenShift shr 3;
      BOff := RI.Description.BlueShift shr 3;
      BottomUp := RI.Description.LineOrder = riloBottomToTop;
      for Y := 0 to H do
      begin
        if BottomUp then Row := Bitmap.Height - 1 - Y else Row := Y;
        P := RI.Data;
        Inc(P, PtrUInt(Row) * PtrUInt(RI.Description.BytesPerLine));
        for X := 0 to W do
        begin
          Gray := Math.Floor((BaseHeight[X, Y] - MinHeight) * InvRange);
          if Gray < 0 then Gray := 0 else if Gray > 255 then Gray := 255;
          PByteArray(P)^[ROff] := Byte(Gray);
          PByteArray(P)^[GOff] := Byte(Gray);
          PByteArray(P)^[BOff] := Byte(Gray);
          Inc(P, BPP);
        end;
      end;
    end
    else
      SaveHeightMapToCanvas(Bitmap.Canvas);
  finally
    Bitmap.EndUpdate(False);
  end;
end;
{$ELSE}
begin
  SaveHeightMapToCanvas(Bitmap.Canvas);
end;
{$ENDIF}

procedure TXMapGenerator.SaveHeightMapToBMPFile(FileName: AnsiString);
var
  Bitmap: TBitmap;
begin
  Bitmap := TBitmap.Create;
  SaveHeightMapToBitmap(Bitmap);
  Bitmap.SaveToFile(FileName);
  Bitmap.Destroy;
end;

procedure TXMapGenerator.CopyHeightMapToTerrainWithBorders;
var
  MapWidth, MapHeight, Border, X, Y: Integer;
begin
  with Terrain do
  begin
    MapWidth := Width;
    MapHeight := Height;
  end;
  Border := Math.Floor(TXTerrainBorders(Terrain.Borders).BorderSize);
  for X := 0 to MapWidth do
    for Y := 0 to MapHeight do
      Elevation[Border + 1 + X, Border + 1 + Y] := BaseHeight[X, Y];
end;

procedure TXMapGenerator.CopyHeightMapToTerrainWithoutBorders;
var
  MapWidth, MapHeight, X, Y: Integer;
  MapTerrain: TXTerrain;
begin
  MapTerrain := Terrain;
  MapWidth := MapTerrain.Width;
  MapHeight := MapTerrain.Height;
  for X := 0 to MapWidth do
    for Y := 0 to MapHeight do
      Elevation[X, Y] := BaseHeight[X, Y];
end;

procedure TXMapGenerator.CopyHeightMapToLTBorder;
var
  Border, X, Y: Integer;
begin
  Border := Math.Floor(TXTerrainBorders(Terrain.Borders).BorderSize);
  for X := 0 to Border do
    for Y := 0 to Border do
      Elevation[X, Y] := BaseHeight[X, Y];
end;

procedure TXMapGenerator.CopyHeightMapToMTBorder;
var
  MapWidth, Border, X, Y: Integer;
begin
  MapWidth := Terrain.Width;
  Border := Math.Floor(TXTerrainBorders(Terrain.Borders).BorderSize);
  for X := 0 to MapWidth do
    for Y := 0 to Border do
      Elevation[Border + 1 + X, Y] := BaseHeight[X, Y];
end;

procedure TXMapGenerator.CopyHeightMapToRTBorder;
var
  MapWidth, Border, X, Y: Integer;
begin
  MapWidth := Terrain.Width;
  Border := Math.Floor(TXTerrainBorders(Terrain.Borders).BorderSize);
  for X := 0 to Border do
    for Y := 0 to Border do
      Elevation[Border + MapWidth + 2 + X, Y] := BaseHeight[X, Y];
end;

procedure TXMapGenerator.CopyHeightMapToLMBorder;
var
  MapHeight, Border, X, Y: Integer;
begin
  MapHeight := Terrain.Height;
  Border := Math.Floor(TXTerrainBorders(Terrain.Borders).BorderSize);
  for X := 0 to Border do
    for Y := 0 to MapHeight do
      Elevation[X, Border + 1 + Y] := BaseHeight[X, Y];
end;

procedure TXMapGenerator.CopyHeightMapToRMBorder;
var
  MapWidth, MapHeight, Border, X, Y: Integer;
begin
  MapWidth := Terrain.Width;
  MapHeight := Terrain.Height;
  Border := Math.Floor(TXTerrainBorders(Terrain.Borders).BorderSize);
  for X := 0 to Border do
    for Y := 0 to MapHeight do
      Elevation[Border + MapWidth + 2 + X, Border + 1 + Y] := BaseHeight[X, Y];
end;

procedure TXMapGenerator.CopyHeightMapToLBBorder;
var
  MapHeight, Border, X, Y: Integer;
begin
  MapHeight := Terrain.Height;
  Border := Math.Floor(TXTerrainBorders(Terrain.Borders).BorderSize);
  for X := 0 to Border do
    for Y := 0 to Border do
      Elevation[X, Border + MapHeight + 2 + Y] := BaseHeight[X, Y];
end;

procedure TXMapGenerator.CopyHeightMapToMBBorder;
var
  MapWidth, MapHeight, Border, X, Y: Integer;
begin
  MapWidth := Terrain.Width;
  MapHeight := Terrain.Height;
  Border := Math.Floor(TXTerrainBorders(Terrain.Borders).BorderSize);
  for X := 0 to MapWidth do
    for Y := 0 to Border do
      Elevation[Border + 1 + X, Border + MapHeight + 2 + Y] := BaseHeight[X, Y];
end;

procedure TXMapGenerator.CopyHeightMapToRBBorder;
var
  MapWidth, MapHeight, Border, X, Y: Integer;
begin
  MapWidth := Terrain.Width;
  MapHeight := Terrain.Height;
  Border := Math.Floor(TXTerrainBorders(Terrain.Borders).BorderSize);
  for X := 0 to Border do
    for Y := 0 to Border do
      Elevation[Border + MapWidth + 2 + X, Border + MapHeight + 2 + Y] := BaseHeight[X, Y];
end;

{ @routine $720010 TXMapGenerator_CopyHeightMapToFinalHeightMap }
procedure TXMapGenerator.CopyHeightMapToFinalHeightMap;
var
  X, Y: Integer;
begin
  for X := 0 to Width - 1 do
    for Y := 0 to Height - 1 do
      Elevation[X, Y] := BaseHeight[X, Y];
end;
{ @end $720010 }

{ @routine $720054 TXMapGenerator_CopyFinalHeightMapToTerrain }
procedure TXMapGenerator.CopyFinalHeightMapToTerrain;
var
  TerrainWidth, TerrainHeight: Integer;
  MapTerrain: TXTerrain;
  TD: TXTerrainData;
  SP: TXSpacePartition;
  Border, X, Y: Integer;
  FastMainWrite: Boolean;
  {$IFDEF MAPGEN_FPC_WIN}
  CopyHeightCtx: TMapGenCopyHeightCtx;
  {$ENDIF}

  procedure WriteBorderGridHeights(Grid: TXTerrainDataLite; OffX, OffY, MaxX, MaxY: Integer);
  var
    GX, GY: Integer;
  begin
    for GX := 0 to MaxX do
      for GY := 0 to MaxY do
        if (GY < Grid.Width + 1) and (GX < Grid.Height + 1) then
          Grid.Heights[GY, GX] := Elevation[OffX + GX, OffY + GY];
    Grid.DoOnChangeTerrainDataQuad(0, 0, tdlcHeights);
  end;

begin
  MapTerrain := GetTerrain;
  TD := MapTerrain.TerrainData;
  TerrainWidth := MapTerrain.Width;
  TerrainHeight := MapTerrain.Height;
  Border := Math.Floor(TXTerrainBorders(MapTerrain.Borders).BorderSize);
  SP := TXProject(FProject).GetSpacePartition;
  FastMainWrite := (SP = nil) or (SP.GetCount = 0);
  if UseBorders then
    with TXTerrainBorders(MapTerrain.Borders) do
    begin
      if FastMainWrite then
      begin
        {$IFDEF MAPGEN_FPC_WIN}
        if MapGenUseParallel and (TerrainWidth >= 64) and (TerrainHeight >= 0) then
        begin
          CopyHeightCtx.Gen := Self;
          CopyHeightCtx.TD := TD;
          CopyHeightCtx.TerrainHeight := TerrainHeight;
          CopyHeightCtx.OffsetX := Border + 1;
          CopyHeightCtx.OffsetY := Border + 1;
          FramePoolParallelFor(TerrainWidth + 1, 32, @MapGenCopyHeightWorker, @CopyHeightCtx);
        end
        else
        {$ENDIF}
        for X := 0 to TerrainWidth do
          for Y := 0 to TerrainHeight do
            TD.Heights[X, TerrainHeight - Y] := Elevation[Border + 1 + X, Border + 1 + Y];
        for X := 0 to High(TD.BlockBounds) do
          for Y := 0 to High(TD.BlockBounds[X]) do
            TD.BlockBounds[X, Y].Valid := False;
        TD.BoundsValid := False;
        TD.TextureDirty := True;
        if MapTerrain.FHeightField <> nil then
          MapTerrain.FHeightField.DoChangeSectors;
      end
      else
        for X := 0 to TerrainWidth do
          for Y := 0 to TerrainHeight do
            TD.SetHeightData(X, TerrainHeight - Y, Elevation[Border + 1 + X, Border + 1 + Y]);
      WriteBorderGridHeights(Grids[bdNorthWest], 0, 0, Border, Border);
      WriteBorderGridHeights(Grids[bdNorth], Border + 1, 0, TerrainWidth, Border);
      WriteBorderGridHeights(Grids[bdNorthEast], Border + TerrainWidth + 2, 0, Border, Border);
      WriteBorderGridHeights(Grids[bdWest], 0, Border + 1, Border, TerrainHeight);
      WriteBorderGridHeights(Grids[bdEast], Border + TerrainWidth + 2, Border + 1, Border, TerrainHeight);
      WriteBorderGridHeights(Grids[bdSouthWest], 0, Border + TerrainHeight + 2, Border, Border);
      WriteBorderGridHeights(Grids[bdSouth], Border + 1, Border + TerrainHeight + 2, TerrainWidth, Border);
      WriteBorderGridHeights(Grids[bdSouthEast], Border + TerrainWidth + 2, Border + TerrainHeight + 2, Border, Border);
    end
  else
  begin
    if FastMainWrite then
    begin
      {$IFDEF MAPGEN_FPC_WIN}
      if MapGenUseParallel and (TerrainWidth >= 64) and (TerrainHeight >= 0) then
      begin
        CopyHeightCtx.Gen := Self;
        CopyHeightCtx.TD := TD;
        CopyHeightCtx.TerrainHeight := TerrainHeight;
        CopyHeightCtx.OffsetX := 0;
        CopyHeightCtx.OffsetY := 0;
        FramePoolParallelFor(TerrainWidth + 1, 32, @MapGenCopyHeightWorker, @CopyHeightCtx);
      end
      else
      {$ENDIF}
      for X := 0 to TerrainWidth do
        for Y := 0 to TerrainHeight do
          TD.Heights[X, TerrainHeight - Y] := Elevation[X, Y];
      for X := 0 to High(TD.BlockBounds) do
        for Y := 0 to High(TD.BlockBounds[X]) do
          TD.BlockBounds[X, Y].Valid := False;
      TD.BoundsValid := False;
      TD.TextureDirty := True;
      if MapTerrain.FHeightField <> nil then
        MapTerrain.FHeightField.DoChangeSectors;
    end
    else
      for X := 0 to TerrainWidth do
        for Y := 0 to TerrainHeight do
          TD.SetHeightData(X, TerrainHeight - Y, Elevation[X, Y]);
  end;
end;
{ @end $720054 }

{ @routine $7203E4 TXMapGenerator_CopyTileMapToTerrain }
procedure TXMapGenerator.CopyTileMapToTerrain;
var
  MapTerrain: TXTerrain;
  TD: TXTerrainData;
  TerrainWidth, TerrainHeight, Border: Integer;
  TX, TY: Integer;
  {$IFDEF MAPGEN_FPC_WIN}
  CopyTileCtx: TMapGenCopyTileCtx;
  {$ENDIF}

  procedure WriteBorderGridTiles(Grid: TXTerrainDataLite; StartTX, EndTX, StartTY, EndTY, BaseRow, BaseCol: Integer);
  var
    X, Y, GridRow, GridCol: Integer;
  begin
    for X := StartTX to EndTX do
    begin
      GridCol := X - BaseCol;
      if (GridCol < 0) or (GridCol >= Grid.Height) then Continue;
      for Y := StartTY to EndTY do
      begin
        GridRow := BaseRow - Y;
        if (GridRow < 0) or (GridRow >= Grid.Width) then Continue;
        Grid.Surfaces[GridRow, GridCol].Corners[1, 0] := SurfaceTiles[X, Y];
        Grid.Surfaces[GridRow, GridCol].Corners[0, 0] := SurfaceTiles[X, Y + 1];
        Grid.Surfaces[GridRow, GridCol].Corners[1, 1] := SurfaceTiles[X + 1, Y];
        Grid.Surfaces[GridRow, GridCol].Corners[0, 1] := SurfaceTiles[X + 1, Y + 1];
      end;
    end;
    Grid.DoOnChangeTerrainDataQuad(0, 0, tdlcTiles);
  end;

begin
  MapTerrain := GetTerrain;
  TD := MapTerrain.TerrainData;
  TerrainWidth := MapTerrain.Width;
  TerrainHeight := MapTerrain.Height;
  Border := Math.Floor(TXTerrainBorders(MapTerrain.Borders).BorderSize);
  if UseBorders then
    with TXTerrainBorders(MapTerrain.Borders) do
    begin
      {$IFDEF MAPGEN_FPC_WIN}
      if MapGenUseParallel and (TerrainWidth >= 64) and (TerrainHeight > 0) then
      begin
        CopyTileCtx.Gen := Self;
        CopyTileCtx.TD := TD;
        CopyTileCtx.TerrainHeight := TerrainHeight;
        CopyTileCtx.BorderOffset := Border;
        FramePoolParallelFor(TerrainWidth, 32, @MapGenCopyTileWorker, @CopyTileCtx);
      end
      else
      {$ENDIF}
      for TX := 0 to TerrainWidth - 1 do
        for TY := 0 to TerrainHeight - 1 do
        begin
          TD.Surfaces[TX, TY].Corners[0, 0] := SurfaceTiles[Border + TX, Border + TY];
          TD.Surfaces[TX, TY].Corners[0, 1] := SurfaceTiles[Border + TX, Border + TY + 1];
          TD.Surfaces[TX, TY].Corners[1, 0] := SurfaceTiles[Border + TX + 1, Border + TY];
          TD.Surfaces[TX, TY].Corners[1, 1] := SurfaceTiles[Border + TX + 1, Border + TY + 1];
        end;
      WriteBorderGridTiles(Grids[bdNorthWest], 0, Border - 1, 0, Border - 1, Border - 1, 0);
      WriteBorderGridTiles(Grids[bdNorth], Border, Border + TerrainWidth - 1, 0, Border - 1, Border - 1, Border);
      WriteBorderGridTiles(Grids[bdNorthEast], Border + TerrainWidth, TerrainWidth + Border * 2 - 1, 0, Border - 1, Border - 1, Border + TerrainWidth);
      WriteBorderGridTiles(Grids[bdWest], 0, Border - 1, Border, Border + TerrainHeight - 1, Border + TerrainHeight - 1, 0);
      WriteBorderGridTiles(Grids[bdEast], Border + TerrainWidth, TerrainWidth + Border * 2 - 1, Border, Border + TerrainHeight - 1, Border + TerrainHeight - 1, Border + TerrainWidth);
      WriteBorderGridTiles(Grids[bdSouthWest], 0, Border - 1, Border + TerrainHeight, TerrainHeight + Border * 2 - 1, TerrainHeight + Border * 2 - 1, 0);
      WriteBorderGridTiles(Grids[bdSouth], Border, Border + TerrainWidth - 1, Border + TerrainHeight, TerrainHeight + Border * 2 - 1, TerrainHeight + Border * 2 - 1, Border);
      WriteBorderGridTiles(Grids[bdSouthEast], Border + TerrainWidth, TerrainWidth + Border * 2 - 1, Border + TerrainHeight, TerrainHeight + Border * 2 - 1, TerrainHeight + Border * 2 - 1, Border + TerrainWidth);
    end
  else
  begin
    {$IFDEF MAPGEN_FPC_WIN}
    if MapGenUseParallel and (TerrainWidth >= 64) and (TerrainHeight > 0) then
    begin
      CopyTileCtx.Gen := Self;
      CopyTileCtx.TD := TD;
      CopyTileCtx.TerrainHeight := TerrainHeight;
      CopyTileCtx.BorderOffset := 0;
      FramePoolParallelFor(TerrainWidth, 32, @MapGenCopyTileWorker, @CopyTileCtx);
    end
    else
    {$ENDIF}
    for TX := 0 to TerrainWidth - 1 do
      for TY := 0 to TerrainHeight - 1 do
      begin
        TD.Surfaces[TX, TY].Corners[0, 0] := SurfaceTiles[TX, TY];
        TD.Surfaces[TX, TY].Corners[0, 1] := SurfaceTiles[TX, TY + 1];
        TD.Surfaces[TX, TY].Corners[1, 0] := SurfaceTiles[TX + 1, TY];
        TD.Surfaces[TX, TY].Corners[1, 1] := SurfaceTiles[TX + 1, TY + 1];
      end;
  end;
  if MapTerrain.FHeightField <> nil then
    MapTerrain.FHeightField.DoChangeSectors;
end;
{ @end $7203E4 }

{ @routine $720DA0 TXMapGenerator_CopyTerrainToTileMap }
procedure TXMapGenerator.CopyTerrainToTileMap;
var
  TerrainWidth, TerrainHeight, Border: Integer;
  X, Y: Integer;
begin
  TerrainWidth := GetTerrain.Width;
  TerrainHeight := GetTerrain.Height;
  Border := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize);
  if UseBorders then
    with TXTerrainBorders(GetTerrain.Borders) do
    begin
      for X := 0 to TerrainWidth - 1 do
        for Y := 0 to TerrainHeight - 1 do
          SurfaceTiles[Border + X, Border + Y] := Terrain.TerrainData.GetTileInf(X, Y).Corners[0, 0];
      for X := 0 to Border - 1 do
        for Y := 0 to Border - 1 do
          SurfaceTiles[X, Y] := Grids[bdNorthWest].GetTileInf(Border - 1 - Y, X).Corners[0, 0];
      for X := Border to Border + TerrainWidth - 1 do
        for Y := 0 to Border - 1 do
          SurfaceTiles[X, Y] := Grids[bdNorth].GetTileInf(Border - 1 - Y, X - Border).Corners[0, 0];
      for X := Border + TerrainWidth to TerrainWidth + Border * 2 - 1 do
        for Y := 0 to Border - 1 do
          SurfaceTiles[X, Y] := Grids[bdNorthEast].GetTileInf(Border - 1 - Y, X - Border - TerrainWidth).Corners[0, 0];
      for X := 0 to Border - 1 do
        for Y := Border to Border + TerrainHeight - 1 do
          SurfaceTiles[X, Y] := Grids[bdWest].GetTileInf(Border + TerrainHeight - 1 - Y, X).Corners[0, 0];
      for X := Border + TerrainWidth to TerrainWidth + Border * 2 - 1 do
        for Y := Border to Border + TerrainHeight - 1 do
          SurfaceTiles[X, Y] := Grids[bdEast].GetTileInf(Border + TerrainHeight - 1 - Y, X - Border - TerrainWidth).Corners[0, 0];
      for X := 0 to Border - 1 do
        for Y := Border + TerrainHeight to TerrainHeight + Border * 2 - 1 do
          SurfaceTiles[X, Y] := Grids[bdSouthWest].GetTileInf(TerrainHeight + Border * 2 - 1 - Y, X).Corners[0, 0];
      for X := Border to Border + TerrainWidth - 1 do
        for Y := Border + TerrainHeight to TerrainHeight + Border * 2 - 1 do
          SurfaceTiles[X, Y] := Grids[bdSouth].GetTileInf(TerrainHeight + Border * 2 - 1 - Y, X - Border).Corners[0, 0];
      for X := Border + TerrainWidth to TerrainWidth + Border * 2 - 1 do
        for Y := Border + TerrainHeight to TerrainHeight + Border * 2 - 1 do
          SurfaceTiles[X, Y] := Grids[bdSouthEast].GetTileInf(TerrainHeight + Border * 2 - 1 - Y, X - Border - TerrainWidth).Corners[0, 0];
    end
  else
    for X := 0 to TerrainWidth - 1 do
      for Y := 0 to TerrainHeight - 1 do
        SurfaceTiles[X, Y] := GetTerrain.TerrainData.GetTileInf(X, Y).Corners[0, 0];
end;
{ @end $720DA0 }

{ @routine $7211D8 TXMapGenerator_FindMinHeight }
procedure TXMapGenerator.FindMinHeight(MapWidth, MapHeight: Integer);
var
  X, Y: Integer;
  {$IFDEF MAPGEN_FPC_WIN}
  MinCtx: TMapGenMinHeightCtx;
  WIdx: Integer;
  {$ENDIF}
begin
  LowestElevation := 3.4e38;
  {$IFDEF MAPGEN_FPC_WIN}
  if MapGenUseParallel and (MapWidth >= 64) and (MapHeight > 0) then
  begin
    MinCtx.Gen := Self;
    MinCtx.MapHeight := MapHeight;
    for WIdx := 0 to FRAME_POOL_MAX_WORKERS do
      MinCtx.WorkerMins[WIdx] := 3.4e38;
    FramePoolParallelFor(MapWidth, 32, @MapGenMinHeightWorker, @MinCtx);
    for WIdx := 0 to FRAME_POOL_MAX_WORKERS do
      if MinCtx.WorkerMins[WIdx] < LowestElevation then
        LowestElevation := MinCtx.WorkerMins[WIdx];
    Exit;
  end;
  {$ENDIF}
  for X := 0 to MapWidth - 1 do
    for Y := 0 to MapHeight - 1 do
      if Elevation[X, Y] < LowestElevation then
        LowestElevation := Elevation[X, Y];
end;
{ @end $7211D8 }

{ @routine $721230 TXMapGenerator_OffsetHeightMapToMinHeight }
procedure TXMapGenerator.OffsetHeightMapToMinHeight(MapWidth, MapHeight: Integer);
begin
end;
{ @end $721230 }

{ @routine $721234 TXMapGenerator_GenerateAngleMap }
procedure TXMapGenerator.GenerateAngleMap;
var
  X, Y: Integer;
  FirstPoint, SecondPoint, ThirdPoint: TVector3f;
  Sine, Cosine, FirstSlope, SecondSlope, H00, H10, H01, H11: Single;
  Normal, FirstEdge, SecondEdge: TVector3f;
  ElevCol0, ElevCol1, WeightCol: PMapGenSingleArray;
  {$IFDEF MAPGEN_FPC_WIN}
  AngleCtx: TMapGenAngleCtx;
  {$ENDIF}
begin
  {$IFDEF MAPGEN_FPC_WIN}
  if MapGenUseParallel and (Width >= 32) and (Height > 0) then
  begin
    AngleCtx.Gen := Self;
    AngleCtx.MapHeight := Height;
    FramePoolParallelFor(Width, 16, @MapGenAngleWorker, @AngleCtx);
    Exit;
  end;
  {$ENDIF}
  for X := 0 to Width - 1 do
  begin
    ElevCol0 := @Elevation[X, 0];
    ElevCol1 := @Elevation[X + 1, 0];
    WeightCol := @TileWeights[X, 0];
    for Y := 0 to Height - 1 do
    begin
      H00 := ElevCol0^[Y];
      H10 := ElevCol1^[Y];
      H01 := ElevCol0^[Y + 1];
      H11 := ElevCol1^[Y + 1];
      if (H00 = H11) and (H00 = H01) and (H00 = H10) then
      begin
        WeightCol^[Y] := 0;
        Continue;
      end;

      FirstPoint := AffineVectorMake(X, H00, Y);
      SecondPoint := AffineVectorMake(X + 1, H11, Y + 1);
      ThirdPoint := AffineVectorMake(X, H01, Y + 1);
      FirstEdge := VectorNormalize(VectorSubtract(ThirdPoint, FirstPoint));
      SecondEdge := VectorNormalize(VectorSubtract(ThirdPoint, SecondPoint));
      Normal := VectorNormalize(VectorCrossProduct(SecondEdge, FirstEdge));
      Sine := VectorLength(VectorCrossProduct(Normal, YVector));
      Cosine := VectorDotProduct(Normal, YVector);
      FirstSlope := Math.RadToDeg(AngleBySinCos(Sine, Cosine));
      if FirstSlope > 90 then FirstSlope := 180 - FirstSlope;

      FirstPoint := AffineVectorMake(X, H00, Y);
      SecondPoint := AffineVectorMake(X + 1, H11, Y + 1);
      ThirdPoint := AffineVectorMake(X + 1, H10, Y);
      FirstEdge := VectorNormalize(VectorSubtract(ThirdPoint, FirstPoint));
      SecondEdge := VectorNormalize(VectorSubtract(ThirdPoint, SecondPoint));
      Normal := VectorNormalize(VectorCrossProduct(SecondEdge, FirstEdge));
      Sine := VectorLength(VectorCrossProduct(Normal, YVector));
      Cosine := VectorDotProduct(Normal, YVector);
      SecondSlope := Math.RadToDeg(AngleBySinCos(Sine, Cosine));
      if SecondSlope > 90 then SecondSlope := 180 - SecondSlope;

      WeightCol^[Y] := MaxFloat(FirstSlope, SecondSlope);
      if WeightCol^[Y] < 0 then WeightCol^[Y] := -WeightCol^[Y];
    end;
  end;
end;
{ @end $721234 }

{ @routine $7215EC TXMapGenerator_GenerateCellsInfo }
procedure TXMapGenerator.GenerateCellsInfo;
var
  Preset: TXTerrainLocalPreset;
  Weight, MapWeight, BorderWeight: Single;
  X, Y, I: Integer;

  // @nested $7215B0 IsMap
  function IsMap(CellX, CellY: Integer): Boolean; // @addr $7215B0
  begin
    Result := (CellX >= GlobalParams.CellsResolution) and
      (CellX < GlobalParams.CellsResolution * 2) and
      (CellY >= GlobalParams.CellsResolution) and
      (CellY < GlobalParams.CellsResolution * 2);
  end;

begin
  if ClimaticZonesCollection.CurrentClimaticZone.LocalPresets.CurrentPreset <> nil then
  begin
    Preset := ClimaticZonesCollection.CurrentClimaticZone.LocalPresets.CurrentPreset;
    if Preset.Count > 0 then
      for X := 0 to GlobalParams.CellsResolution * 3 - 1 do
        for Y := 0 to GlobalParams.CellsResolution * 3 - 1 do
        begin
          MapWeight := 0;
          BorderWeight := 0;
          for I := 0 to Preset.Count - 1 do
          begin
            if Preset.GetTerrainLocalParams(I).OnMap then
              MapWeight := MapWeight + Preset.GetTerrainLocalParams(I).MapFrequency;
            if Preset.GetTerrainLocalParams(I).OnBorder then
              BorderWeight := BorderWeight + Preset.GetTerrainLocalParams(I).BorderFrequency;
          end;
          Weight := Random;
          if IsMap(X, Y) then
          begin
            if MapWeight > 0 then
              for I := 0 to Preset.Count - 1 do
                if Preset.GetTerrainLocalParams(I).OnMap then
                begin
                  Weight := Weight - Preset.GetTerrainLocalParams(I).MapFrequency / MapWeight;
                  if Weight < 0 then
                  begin
                    TerrainCells[X, Y] := Preset.GetTerrainLocalParams(I).LocalItem;
                    Break;
                  end;
                end;
          end
          else if BorderWeight > 0 then
            for I := 0 to Preset.Count - 1 do
              if Preset.GetTerrainLocalParams(I).OnBorder then
              begin
                Weight := Weight - Preset.GetTerrainLocalParams(I).BorderFrequency / BorderWeight;
                if Weight < 0 then
                begin
                  TerrainCells[X, Y] := Preset.GetTerrainLocalParams(I).LocalItem;
                  Break;
                end;
              end;
        end;
  end;
end;
{ @end $7215EC }

{ @routine $721800 TXMapGenerator_GenerateMap }
procedure TXMapGenerator.GenerateMap(MapWidth, MapHeight: Integer);
begin
  GenerateHeightMap;
  ChooseHillPoints(MapWidth, MapHeight);
  GenerateHills(MapWidth, MapHeight);
  NormalizeLocalHeightMap(BaseHeight, MapWidth, MapHeight);
  NormalizeHillsOnMap(MapWidth, MapHeight);
  CombineHeightMapWithHills(MapWidth, MapHeight);
end;
{ @end $721800 }

{ @routine $721850 TXMapGenerator_GenerateMapWithBorders }
procedure TXMapGenerator.GenerateMapWithBorders(LightPattern: AnsiString; RebuildHorizon: Boolean);
var
  X, Y: Integer;
begin
  TXPatternCollection(TXProject(FProject).Resources.FPatternCollection).LoadPatterns(True, True);
  LoadData;
  Prepare;
  ProgressPercent := 0;
  TXDecalManager(TXProject(FProject).GetDecalManager).Clear;
  CheckMapSizeAndBorders;
  ClimaticZonesCollection.FindTileIndicesByNames;
  TXProject(FProject).RenderTree.FPatternMask.Clear;
  TXProject(FProject).FMap.FWorld.ClearTags;
  with GetTerrain.TerrainData do
    for X := 0 to Width - 1 do
      for Y := 0 to Height - 1 do
        SetCliffInf(X, Y, cNullCliffInf);
  FillZeros(Elevation);
  GenerateMap(Width, Height);
  CopyHeightMapToFinalHeightMap;
  GenerateOffsetMap(Width + MapScale, Height + MapScale);
  ImplementOffsetMap(Elevation, Width + MapScale, Height + MapScale);
  MakeThermalErosion(Elevation, Width + MapScale, Height + MapScale);
  FindMinHeight(Width + MapScale, Height + MapScale);
  OffsetHeightMapToMinHeight(Width + MapScale, Height + MapScale);
  GenerateAngleMap;
  GenerateTileMap(CliffTiles, 8);
  GenerateTileMapByRoughMap(SurfaceTiles, CliffTiles, 4, 8, GlobalParams.TileChangeFactor);
  CopyTileMapToRoughTileMap;
  GenerateTileMapByRoughMap(SurfaceTiles, CliffTiles, 2, 4, GlobalParams.TileChangeFactor);
  CopyTileMapToRoughTileMap;
  GenerateTileMapByRoughMap(SurfaceTiles, CliffTiles, 1, 2, GlobalParams.TileChangeFactor);
  GenerateAngleTiles;
  CopyFinalHeightMapToTerrain;
  CopyTileMapToTerrain;
  if GlobalParams.AddCastles then AddCastles;
  PutPatternsOnMap;
  if GlobalParams.AddCastles then ModifyCastleTerrain;
  SmoothTiles;
  X := TXLightPatterns(TXProject(FProject).Resources.FLightPatternsLibrary).GetIndexByID(LightPattern);
  if (X >= 0) and (X < TXLightPatterns(TXProject(FProject).Resources.FLightPatternsLibrary).Count) then
    TXLightPatterns(TXProject(FProject).Resources.FLightPatternsLibrary).SetLightPattern(LightPattern)
  else
    SetLightPattern;
  if UseBorders then TXTerrainBorders(GetTerrain.Borders).NormalizeHeightData;
  TLog('Updating horizon texture');
  UnPrepare;
  GetTerrain.Update;
  if TXProject(FProject).RenderTree.FHorizon.FEnabled then
    if RebuildHorizon then TXProject(FProject).RenderTree.FHorizon.UpdateHorizonTexture;
  TXPatternCollection(TXProject(FProject).Resources.FPatternCollection).UnloadPatterns(True, True);
  TLog('Generation finished');
end;
{ @end $721850 }

{ @routine $721BD8 TXMapGenerator_GenerateTileMap }
procedure TXMapGenerator.GenerateTileMap(var Tiles: TXTileMap; Step: Integer);
var
  DX, TileIndex, X, Y, ZoneIndex: Integer;
  Total, Target, Weight, Average: Single;
  Season: TXSeasonType;
  DY: Integer;
begin
  if Step <> 0 then
  begin
    Season := TXProject(FProject).FMap.FSeasonSet.DefaultIndex;
    for X := 0 to Width div Step do
      for Y := 0 to Height div Step do
        if ClimaticZonesCollection.Count > 0 then
        begin
          Average := 0;
          for DX := 0 to Step - 1 do
            for DY := 0 to Step - 1 do
              if OSWGeometry.IsInRange(X * Step + DX, 0, Width) and OSWGeometry.IsInRange(Y * Step + DY, 0, Height) then
                Average := Average + Elevation[X * Step + DX, Y * Step + DY];
          Average := Average / Sqr(Step);
          with ClimaticZonesCollection.CurrentClimaticZone.HeightTileZones do
            for ZoneIndex := 0 to Count - 1 do
              if (Average - LowestElevation > GetHeightTileZoneItem(ZoneIndex).MinHeight) and
                (Average - LowestElevation < GetHeightTileZoneItem(ZoneIndex).MaxHeight) then
              begin
                Total := 0;
                for TileIndex := 0 to GetHeightTileZoneItem(ZoneIndex).Tiles.Count - 1 do
                  if GetHeightTileZoneItem(ZoneIndex).Tiles.GetTileCoverItem(TileIndex).Tiles[Season].Index > -1 then
                    Total := Total + GetHeightTileZoneItem(ZoneIndex).Tiles.GetTileCoverItem(TileIndex).Frequency;
                Target := Random * Total;
                Weight := 0;
                TileIndex := 0;
                while (Weight < Target) and (TileIndex < GetHeightTileZoneItem(ZoneIndex).Tiles.Count) do
                begin
                  if GetHeightTileZoneItem(ZoneIndex).Tiles.GetTileCoverItem(TileIndex).Tiles[Season].Index > -1 then
                    Weight := Weight + GetHeightTileZoneItem(ZoneIndex).Tiles.GetTileCoverItem(TileIndex).Frequency;
                  TileIndex := TileIndex + 1;
                end;
                TileIndex := MaxInteger(0, TileIndex - 1);
                if GetHeightTileZoneItem(ZoneIndex).Tiles.GetTileCoverItem(TileIndex).Tiles[Season].Index >= 0 then
                  for DX := 0 to Step - 1 do
                    for DY := 0 to Step - 1 do
                      if OSWGeometry.IsInRange(X * Step + DX, 0, Width) and OSWGeometry.IsInRange(Y * Step + DY, 0, Height) then
                        Tiles[X * Step + DX, Y * Step + DY] := GetHeightTileZoneItem(ZoneIndex).Tiles.GetTileCoverItem(TileIndex).Tiles[Season].Index;
              end;
        end;
  end;
end;
{ @end $721BD8 }

{ @routine $721FE8 TXMapGenerator_GenerateTileMapByRoughMap }
procedure TXMapGenerator.GenerateTileMapByRoughMap(var Tiles: TXTileMap; PreviousTiles: TXTileMap; Step, PreviousStep: Integer; Probability: Single);
var
  DX, DY, TileIndex, X, Y, ZoneIndex, ZoneCount, ChosenTile: Integer;
  Total, Target, Weight, Average, RelHeight: Single;
  Season: TXSeasonType;
  ZoneList: TXHeightTileZonesCollection;
  ZoneItem: TXHeightTileZoneItem;
  ZoneMinH, ZoneMaxH, ZoneTotal: array of Single;
  ZoneItems: array of TXHeightTileZoneItem;
begin
  if (Step = 0) or (PreviousStep <= Step) or (ClimaticZonesCollection.Count <= 0) then Exit;
  Season := TXProject(FProject).FMap.FSeasonSet.DefaultIndex;
  ZoneList := ClimaticZonesCollection.CurrentClimaticZone.HeightTileZones;
  ZoneCount := ZoneList.Count;
  SetLength(ZoneItems, ZoneCount);
  SetLength(ZoneMinH, ZoneCount);
  SetLength(ZoneMaxH, ZoneCount);
  SetLength(ZoneTotal, ZoneCount);
  for ZoneIndex := 0 to ZoneCount - 1 do
  begin
    ZoneItem := ZoneList.GetHeightTileZoneItem(ZoneIndex);
    ZoneItems[ZoneIndex] := ZoneItem;
    ZoneMinH[ZoneIndex] := ZoneItem.MinHeight;
    ZoneMaxH[ZoneIndex] := ZoneItem.MaxHeight;
    Total := 0;
    for TileIndex := 0 to ZoneItem.Tiles.Count - 1 do
      if ZoneItem.Tiles.GetTileCoverItem(TileIndex).Tiles[Season].Index > -1 then
        Total := Total + ZoneItem.Tiles.GetTileCoverItem(TileIndex).Frequency;
    ZoneTotal[ZoneIndex] := Total;
  end;
  for X := 0 to Width div Step do
    for Y := 0 to Height div Step do
      if Random > Probability then
      begin
        if Step = 1 then
          Tiles[X, Y] := PreviousTiles[X, Y]
        else
          for DX := 0 to Step - 1 do
            if X * Step + DX <= Width then
              for DY := 0 to Step - 1 do
                if Y * Step + DY <= Height then
                  Tiles[X * Step + DX, Y * Step + DY] := PreviousTiles[X * Step + DX, Y * Step + DY];
      end
      else
      begin
        if Step = 1 then
          Average := Elevation[X, Y]
        else
        begin
          Average := 0;
          for DX := 0 to Step - 1 do
            if X * Step + DX <= Width then
              for DY := 0 to Step - 1 do
                if Y * Step + DY <= Height then
                  Average := Average + Elevation[X * Step + DX, Y * Step + DY];
          Average := Average / Sqr(Step);
        end;
        RelHeight := Average - LowestElevation;
        for ZoneIndex := 0 to ZoneCount - 1 do
          if (RelHeight > ZoneMinH[ZoneIndex]) and (RelHeight < ZoneMaxH[ZoneIndex]) then
          begin
            ZoneItem := ZoneItems[ZoneIndex];
            Target := Random * ZoneTotal[ZoneIndex];
            Weight := 0;
            TileIndex := 0;
            while (Weight < Target) and (TileIndex < ZoneItem.Tiles.Count) do
            begin
              if ZoneItem.Tiles.GetTileCoverItem(TileIndex).Tiles[Season].Index > -1 then
                Weight := Weight + ZoneItem.Tiles.GetTileCoverItem(TileIndex).Frequency;
              TileIndex := TileIndex + 1;
            end;
            TileIndex := MaxInteger(0, TileIndex - 1);
            ChosenTile := ZoneItem.Tiles.GetTileCoverItem(TileIndex).Tiles[Season].Index;
            if ChosenTile >= 0 then
            begin
              if Step = 1 then
                Tiles[X, Y] := ChosenTile
              else
                for DX := 0 to Step - 1 do
                  if X * Step + DX <= Width then
                    for DY := 0 to Step - 1 do
                      if Y * Step + DY <= Height then
                        Tiles[X * Step + DX, Y * Step + DY] := ChosenTile;
            end;
          end;
      end;
end;
{ @end $721FE8 }

{ @routine $7224BC TXMapGenerator_GenerateAngleTiles }
procedure TXMapGenerator.GenerateAngleTiles;
var
  X, Y, I, ZoneCount, ActiveCount: Integer;
  Angle: Single;
  Season: TXSeasonType;
  ZoneList: TXAngleTileZonesCollection;
  ZoneItem: TXAngleTileZoneItem;
  ZoneMinA, ZoneMaxA, ZoneProb: array of Single;
  ZoneTileIdx: array of Integer;
  WeightCol: PMapGenSingleArray;
begin
  Season := TXProject(FProject).FMap.FSeasonSet.DefaultIndex;
  ZoneList := ClimaticZonesCollection.CurrentClimaticZone.AngleTileZones;
  ZoneCount := ZoneList.Count;
  if ZoneCount <= 0 then Exit;
  SetLength(ZoneMinA, ZoneCount);
  SetLength(ZoneMaxA, ZoneCount);
  SetLength(ZoneProb, ZoneCount);
  SetLength(ZoneTileIdx, ZoneCount);
  ActiveCount := 0;
  for I := 0 to ZoneCount - 1 do
  begin
    ZoneItem := ZoneList.GetAngleTileZoneItem(I);
    if ZoneItem.Tiles[Season].Index > -1 then
    begin
      ZoneMinA[ActiveCount] := ZoneItem.MinAngle;
      ZoneMaxA[ActiveCount] := ZoneItem.MaxAngle;
      ZoneProb[ActiveCount] := ZoneItem.Probability;
      ZoneTileIdx[ActiveCount] := ZoneItem.Tiles[Season].Index;
      Inc(ActiveCount);
    end;
  end;
  if ActiveCount = 0 then Exit;
  for X := 0 to Width + MapScale - 2 do
  begin
    WeightCol := @TileWeights[X, 0];
    for Y := 0 to Height + MapScale - 2 do
    begin
      Angle := WeightCol^[Y];
      for I := 0 to ActiveCount - 1 do
        if (ZoneMinA[I] < Angle) and (ZoneMaxA[I] > Angle) then
          if Random < ZoneProb[I] then
            SurfaceTiles[X, Y] := ZoneTileIdx[I];
    end;
  end;
end;
{ @end $7224BC }

{ @routine $722610 TXMapGenerator_SmoothTiles }
procedure TXMapGenerator.SmoothTiles;
var
  HadBorders: Boolean;
begin
  if GlobalParams.TileSmoothPasses > 0 then
  begin
    HadBorders := UseBorders;
    UseBorders := False;
    CopyTerrainToTileMap;
    TileSmoothing.SmoothTileMap(0, 0, GetTerrain.Width, GetTerrain.Height, SurfaceTiles,
      GlobalParams.TileSmoothPasses);
    CopyTileMapToTerrain;
    UseBorders := HadBorders;
  end;
end;
{ @end $722610 }

{ @routine $722670 TXMapGenerator_CopyTileMapToRoughTileMap }
procedure TXMapGenerator.CopyTileMapToRoughTileMap;
var
  X, RowLen: Integer;
begin
  if Length(SurfaceTiles) = 0 then Exit;
  RowLen := Length(SurfaceTiles[0]);
  if RowLen = 0 then Exit;
  for X := Low(SurfaceTiles) to High(SurfaceTiles) do
    Move(SurfaceTiles[X, 0], CliffTiles[X, 0], RowLen * SizeOf(SurfaceTiles[0, 0]));
end;
{ @end $722670 }

procedure TXMapGenerator.CombineTileMaps(Probability: Single);
var
  MapWidth, MapHeight, X, Y: Integer;
begin
  MapWidth := Terrain.Width;
  MapHeight := Terrain.Height;
  for X := 0 to MapWidth do
    for Y := 0 to MapHeight do
      if Random > Probability then SurfaceTiles[X, Y] := CliffTiles[X, Y];
end;

{ @routine $7226C8 TXMapGenerator_AreaAngleInRange }
function TXMapGenerator.AreaAngleInRange(Left, Right, Top, Bottom: Integer; Minimum, Maximum: Single): Boolean;
var
  TerrainWidth, TerrainHeight, MapWidth, MapHeight, Border, X, Y: Integer;
begin
  if (Minimum < 1E-6) or (90 - Maximum < 1E-6) then
  begin
    Result := True;
    Exit;
  end;
  TerrainWidth := GetTerrain.Width;
  TerrainHeight := GetTerrain.Height;
  Border := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize);
  MapWidth := TerrainWidth + 2 * Border;
  MapHeight := TerrainHeight + 2 * Border;
  Result := True;
  if (Left < 0) or (Right > MapWidth) or (Top < 0) or (Bottom > MapHeight) then
  begin
    Result := False;
    Exit;
  end;
  for X := Left to Right - 1 do
    for Y := Top to Bottom - 1 do
      if (X > 0) and (Y > 0) and (X < MapWidth) and (Y < MapHeight) and
        ((TileWeights[X, Y] < Minimum) or (TileWeights[X, Y] > Maximum)) then
      begin
        Result := False;
        Exit;
      end;
end;
{ @end $7226C8 }

{ @routine $7227EC TXMapGenerator_CheckPatternIntersect }
function TXMapGenerator.CheckPatternIntersect(X, Y: Integer; Pattern: TXPattern; Castle: Boolean; Angle: Single): Boolean;
var
  I, J, GridX, GridY, HalfW, HalfH, MinI, MaxI, MinJ, MaxJ: Integer;
  SinA, CosA, DX, DZ: Single;
begin
  Result := True;
  if Pattern <> nil then
  begin
    HalfW := Pattern.FWidth div 2;
    HalfH := Pattern.FHeight div 2;
    if Angle = 0 then
    begin
      MinI := X - HalfW;
      if MinI < 0 then MinI := 0;
      MaxI := X + HalfW;
      if MaxI >= Width then MaxI := Width - 1;
      MinJ := Y - HalfH;
      if MinJ < 0 then MinJ := 0;
      MaxJ := Y + HalfH;
      if MaxJ >= Height then MaxJ := Height - 1;
      if Castle then
      begin
        for I := MinI to MaxI do
          for J := MinJ to MaxJ do
            if CastleMask[I, J] and (not Pattern.GetMaskValue(J - Y + HalfH, I - X + HalfW)) then
            begin
              Result := False;
              Exit;
            end;
      end
      else
      begin
        for I := MinI to MaxI do
          for J := MinJ to MaxJ do
            if PatternMask[I, J] and (not Pattern.GetMaskValue(J - Y + HalfH, I - X + HalfW)) then
            begin
              Result := False;
              Exit;
            end;
      end;
      Exit;
    end;
    OSWGeometry.SinCos(-Angle, SinA, CosA);
    for I := X - HalfW to X + HalfW do
    begin
      DX := I - X;
      for J := Y - HalfH to Y + HalfH do
      begin
        DZ := J - Y;
        GridX := OSWGeometry.Round(X + (CosA * DX + SinA * DZ));
        GridY := OSWGeometry.Round(Y + (CosA * DZ - SinA * DX));
        if (Cardinal(GridX) < Cardinal(Width)) and (Cardinal(GridY) < Cardinal(Height)) then
          if not Pattern.GetMaskValue(J - Y + HalfH, I - X + HalfW) then
            if Castle then
            begin
              if CastleMask[GridX, GridY] then
              begin
                Result := False;
                Exit;
              end;
            end
            else if PatternMask[GridX, GridY] then
            begin
              Result := False;
              Exit;
            end;
      end;
    end;
  end;
end;
{ @end $7227EC }

{ @routine $7229AC TXMapGenerator_FillPatternMaps }
procedure TXMapGenerator.FillPatternMaps(X, Y: Integer; Pattern: TXPattern; Castle: Boolean; Angle: Single);
var
  I, J, GridX, GridY, HalfW, HalfH, MinI, MaxI, MinJ, MaxJ: Integer;
  SinA, CosA, DX, DZ: Single;
begin
  HalfW := Pattern.FWidth div 2;
  HalfH := Pattern.FHeight div 2;
  if Angle = 0 then
  begin
    MinI := X - HalfW;
    if MinI < 0 then MinI := 0;
    MaxI := X + HalfW;
    if MaxI >= Width then MaxI := Width - 1;
    MinJ := Y - HalfH;
    if MinJ < 0 then MinJ := 0;
    MaxJ := Y + HalfH;
    if MaxJ >= Height then MaxJ := Height - 1;
    for I := MinI to MaxI do
      for J := MinJ to MaxJ do
        if not Pattern.GetMaskValue(J - Y + HalfH, I - X + HalfW) then
        begin
          CastleMask[I, J] := True;
          if Castle then PatternMask[I, J] := True;
        end;
    Exit;
  end;
  OSWGeometry.SinCos(-Angle, SinA, CosA);
  for I := X - HalfW to X + HalfW do
  begin
    DX := I - X;
    for J := Y - HalfH to Y + HalfH do
    begin
      DZ := J - Y;
      GridX := OSWGeometry.Round(X + (CosA * DX + SinA * DZ));
      GridY := OSWGeometry.Round(Y + (CosA * DZ - SinA * DX));
      if (Cardinal(GridX) < Cardinal(Width)) and (Cardinal(GridY) < Cardinal(Height)) then
        if not Pattern.GetMaskValue(J - Y + HalfH, I - X + HalfW) then
        begin
          CastleMask[GridX, GridY] := True;
          if Castle then PatternMask[GridX, GridY] := True;
        end;
    end;
  end;
end;
{ @end $7229AC }

{ @routine $722B48 TXMapGenerator_IsMapCoords }
function TXMapGenerator.IsMapCoords(X, Y: Integer): Boolean;
var
  Border: Integer;
begin
  Result := False;
  if not UseBorders then
  begin
    if OSWGeometry.IsInRange(X, 0, Width) and OSWGeometry.IsInRange(Y, 0, Height) then
      Result := True;
  end
  else
  begin
    Border := OSWGeometry.Round(TXTerrainBorders(GetTerrain.Borders).BorderSize);
    if OSWGeometry.IsInRange(X, Border, Border + GetTerrain.Width) and
      OSWGeometry.IsInRange(Y, Border, Border + GetTerrain.Height) then
      Result := True;
  end;
end;
{ @end $722B48 }

{ @routine $722C5C TXMapGenerator_IsMapCell }
function TXMapGenerator.IsMapCell(X, Y: Integer): Boolean;
begin
  if not UseBorders then
    Result := True
  else
    Result := OSWGeometry.IsInRange(X, GlobalParams.CellsResolution, GlobalParams.CellsResolution * 2 - 1) and
      OSWGeometry.IsInRange(Y, GlobalParams.CellsResolution, GlobalParams.CellsResolution * 2 - 1);
end;
{ @end $722C5C }

{ @routine $722D04 TXMapGenerator_RightCellForPattern }
function TXMapGenerator.RightCellForPattern(Cover: TXPatternCover; CellX, CellY: Integer): Boolean;
var
  PatternWidth, PatternHeight: Integer;
  Area, Bounds: TXFloatRect;
begin
  with Self, Cover do
  begin
    Result := False;
    PatternWidth := Pattern.FWidth;
    PatternHeight := Pattern.FHeight;
    Bounds.Left := PatternWidth div 2;
    Bounds.Top := PatternHeight div 2;
    Bounds.Right := Width - PatternWidth div 2;
    Bounds.Bottom := Height - PatternHeight div 2;
    if (Bounds.Left > Bounds.Right) or (Bounds.Top > Bounds.Bottom) then Exit;
    Area.Left := Math.Floor((CellX - GlobalParams.FirstCell) * Width / (GlobalParams.LastCell - GlobalParams.FirstCell + 1));
    Area.Right := Math.Floor((CellX + 1 - GlobalParams.FirstCell) * Width / (GlobalParams.LastCell - GlobalParams.FirstCell + 1));
    Area.Top := Math.Floor((CellY - GlobalParams.FirstCell) * Height / (GlobalParams.LastCell - GlobalParams.FirstCell + 1));
    Area.Bottom := Math.Floor((CellY + 1 - GlobalParams.FirstCell) * Height / (GlobalParams.LastCell - GlobalParams.FirstCell + 1));
    if IntersectRects(Area, Bounds) then
      if not UseBorders then
      begin
        if OnMap then
        begin
          Bounds.Left := 0;
          Bounds.Top := 0;
          Bounds.Right := Width;
          Bounds.Bottom := Height;
          Result := IntersectRects(Area, Bounds);
        end;
      end
      else if OnMap and OnBorder then
      begin
        Bounds.Left := 0;
        Bounds.Top := 0;
        Bounds.Right := Width;
        Bounds.Bottom := Height;
        Result := IntersectRects(Area, Bounds);
      end
      else if OnMap then
      begin
        Bounds.Left := GlobalParams.CellsResolution * Width / (GlobalParams.LastCell - GlobalParams.FirstCell + 1);
        Bounds.Top := GlobalParams.CellsResolution * Height / (GlobalParams.LastCell - GlobalParams.FirstCell + 1);
        Bounds.Right := 2 * GlobalParams.CellsResolution * Width / (GlobalParams.LastCell - GlobalParams.FirstCell + 1);
        Bounds.Bottom := 2 * GlobalParams.CellsResolution * Height / (GlobalParams.LastCell - GlobalParams.FirstCell + 1);
        if not BorderIntersect then
        begin
          Bounds.Left := Bounds.Left + PatternWidth div 2;
          Bounds.Top := Bounds.Top + PatternHeight div 2;
          Bounds.Right := Bounds.Right - PatternWidth div 2;
          Bounds.Bottom := Bounds.Bottom - PatternHeight div 2;
        end;
        Result := IntersectRects(Area, Bounds);
      end
      else if OnBorder and
        not ((Pattern.FWidth div 2 > TXTerrainBorders(GetTerrain.Borders).BorderSize) or
          (Pattern.FHeight div 2 > TXTerrainBorders(GetTerrain.Borders).BorderSize)) then
      begin
        Bounds.Left := GlobalParams.CellsResolution * Width / (GlobalParams.LastCell - GlobalParams.FirstCell + 1) - PatternWidth div 2;
        Bounds.Top := GlobalParams.CellsResolution * Height / (GlobalParams.LastCell - GlobalParams.FirstCell + 1) - PatternHeight div 2;
        Bounds.Right := 2 * GlobalParams.CellsResolution * Width / (GlobalParams.LastCell - GlobalParams.FirstCell + 1) + PatternWidth div 2;
        Bounds.Bottom := 2 * GlobalParams.CellsResolution * Height / (GlobalParams.LastCell - GlobalParams.FirstCell + 1) + PatternHeight div 2;
        Result := not ((Area.Left > Bounds.Left) and (Area.Right < Bounds.Right) and
          (Area.Top > Bounds.Top) and (Area.Bottom < Bounds.Bottom));
      end;
  end;
end;
{ @end $722D04 }

{ @routine $7231B8 TXMapGenerator_PatternDeltaHeightExceed }
function TXMapGenerator.PatternDeltaHeightExceed(X, Y: Integer; Cover: TXPatternCover): Boolean;
var
  HalfWidth, HalfHeight: Integer;
begin
  HalfWidth := Cover.Pattern.FWidth div 2;
  HalfHeight := Cover.Pattern.FHeight div 2;
  if not OSWGeometry.IsInRange(X, HalfWidth, Width - HalfWidth - 1) or
     not OSWGeometry.IsInRange(Y, HalfHeight, Height - HalfHeight - 1) then
  begin
    Result := True;
    Exit;
  end;
  if (Elevation[X, Y] - Elevation[X - HalfWidth, Y] > Cover.MaxDeltaHeight) or
     (Elevation[X, Y] - Elevation[X - HalfWidth, Y] < Cover.MinDeltaHeight) then
  begin
    Result := True;
    Exit;
  end;
  if (Elevation[X, Y] - Elevation[X + HalfWidth, Y] > Cover.MaxDeltaHeight) or
     (Elevation[X, Y] - Elevation[X + HalfWidth, Y] < Cover.MinDeltaHeight) then
  begin
    Result := True;
    Exit;
  end;
  if (Elevation[X, Y] - Elevation[X, Y - HalfHeight] > Cover.MaxDeltaHeight) or
     (Elevation[X, Y] - Elevation[X, Y - HalfHeight] < Cover.MinDeltaHeight) then
  begin
    Result := True;
    Exit;
  end;
  if (Elevation[X, Y] - Elevation[X, Y + HalfHeight] > Cover.MaxDeltaHeight) or
     (Elevation[X, Y] - Elevation[X, Y + HalfHeight] < Cover.MinDeltaHeight) then
  begin
    Result := True;
    Exit;
  end;
  Result := False;
end;
{ @end $7231B8 }

{ @routine $7233B8 TXMapGenerator_GetMinHeightInArea }
function TXMapGenerator.GetMinHeightInArea(Left, Right, Top, Bottom: Integer): Single;
var
  X, Y: Integer;
  FirstX, LastX, FirstY, LastY: Integer;
begin
  Result := 3.4e38;
  FirstX := MaxInteger(Left, 0);
  LastX := MinInteger(Right, Width - 1);
  FirstY := MaxInteger(Top, 0);
  LastY := MinInteger(Bottom, Height - 1);
  for X := FirstX to LastX do
    for Y := FirstY to LastY do
      if Elevation[X, Y] < Result then
        Result := Elevation[X, Y];
end;
{ @end $7233B8 }

{ @routine $723748 TXMapGenerator_PutPatternsFromList }
procedure TXMapGenerator.PutPatternsFromList(Covers: TXPatternCoverList);
var
  Player: TXPlayer;
  CellX, CellY, MapWidth, MapHeight, BorderSize: Integer;
  Failures, PatternWidth, PatternHeight, X, Y, Index, I: Integer;
  Cover: TXPatternCover;
  ClimateCell: TXTerrainLocalParamsItem;
  LocalZone: TXPatternLocalZone;
  Found, Placed, SavedObjectsStand: Boolean;
  Angle, Frequency, HeightAboveMinimum, LowestHeight, OffsetX, OffsetZ: Single;
  // @nested $72344C RightPlaceOnMap
  function RightPlaceOnMap(PatternWidth, PatternHeight, X, Y: Integer;
    Cover: TXPatternCover): Boolean; // @addr $72344C
  var
    MinX, MaxX, MinY, MaxY: Single;
  begin
    Result := False;
    if (PatternWidth > Width) or (PatternHeight > Height) then Exit;
    MinX := PatternWidth div 2;
    MinY := PatternHeight div 2;
    MaxX := Width - PatternWidth div 2;
    MaxY := Height - PatternHeight div 2;
    if (MinX > MaxX) or (MinY > MaxY) then Exit;
    if not OSWGeometry.IsInRange(X, MinX, MaxX) or not OSWGeometry.IsInRange(Y, MinY, MaxY) then Exit;
    if Cover.OnMap and Cover.OnBorder then
    begin
      Result := True;
      Exit;
    end;
    if Cover.OnMap then
    begin
      if Cover.BorderIntersect then
        Result := OSWGeometry.IsInRange(X, BorderSize, BorderSize + MapWidth) and
          OSWGeometry.IsInRange(Y, BorderSize, BorderSize + MapHeight)
      else
        Result := OSWGeometry.IsInRange(X, BorderSize + Cover.Pattern.FWidth div 2,
          BorderSize + MapWidth - Cover.Pattern.FWidth div 2) and
          OSWGeometry.IsInRange(Y, BorderSize + Cover.Pattern.FHeight div 2,
          BorderSize + MapHeight - Cover.Pattern.FHeight div 2);
    end
    else if Cover.OnBorder then
      if not OSWGeometry.IsInRange(X, BorderSize - PatternWidth div 2,
        BorderSize + MapWidth + PatternWidth div 2) or
        not OSWGeometry.IsInRange(Y, BorderSize - PatternHeight div 2,
        BorderSize + MapHeight + PatternHeight div 2) then Result := True;
  end;
begin
  MapWidth := GetTerrain.Width;
  MapHeight := GetTerrain.Height;
  if UseBorders then BorderSize := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize)
  else BorderSize := 0;
  Player := TXPlayer(TXProject(FProject).FPlayers.GetPlayerByName(GlobalParams.PatternPlayerName));
  while True do
  begin
    if TargetPatternCount > 0 then
      ProgressPercent := Round((RegionIndex + OffsetY) / TargetPatternCount * 75) + 25
    else
      ProgressPercent := 100;
    if Assigned(OnProgressMapGenPositionChange) then OnProgressMapGenPositionChange(Self);
    Index := Random(Covers.Count);
    Found := False;
    if (Covers.GetPatternCover(Index).MapPlacementCount < Covers.GetPatternCover(Index).TargetMapCount) or
      (Covers.GetPatternCover(Index).BorderPlacementCount < Covers.GetPatternCover(Index).TargetBorderCount) then
      Found := True
    else
    begin
      for I := Index to Index + Covers.Count - 1 do
        if (Covers.GetPatternCover(I mod Covers.Count).MapPlacementCount < Covers.GetPatternCover(I mod Covers.Count).TargetMapCount) or
          (Covers.GetPatternCover(I mod Covers.Count).BorderPlacementCount < Covers.GetPatternCover(I mod Covers.Count).TargetBorderCount) then
        begin
          Found := True;
          Index := I mod Covers.Count;
          Break;
        end;
    end;
    if not Found then Break;
    Cover := Covers.GetPatternCover(Index);
    if (Cover.MapPlacementCount < Cover.TargetMapCount) or (Cover.BorderPlacementCount < Cover.TargetBorderCount) then
    begin
      Placed := False;
      Failures := 0;
      Cover.MapPlacementCount := Cover.MapPlacementCount + 1;
      Cover.BorderPlacementCount := Cover.BorderPlacementCount + 1;
      while not Placed do
      begin
        X := Random(Width);
        Y := Random(Height);
        if Cover.Pattern.FObjectsOffset then
        begin
          OffsetX := Random;
          OffsetZ := Random;
        end
        else
        begin
          OffsetX := 0;
          OffsetZ := 0;
        end;
        if (IsMapCoords(X, Y) and (Cover.MapPlacementCount <= Cover.TargetMapCount)) or
          (not IsMapCoords(X, Y) and (Cover.BorderPlacementCount <= Cover.TargetBorderCount)) then
        begin
          if Cover.RandomAngle then Angle := Random(4) * Pi / 2
          else Angle := 0;
          if Round(2 * Angle / Pi) mod 2 = 0 then
          begin
            PatternWidth := Cover.Pattern.FWidth;
            PatternHeight := Cover.Pattern.FHeight;
          end
          else
          begin
            PatternWidth := Cover.Pattern.FHeight;
            PatternHeight := Cover.Pattern.FWidth;
          end;
          if RightPlaceOnMap(PatternWidth, PatternHeight, X, Y, Cover) then
          begin
            GetAllCellsIndices(X, Y, CellX, CellY);
            if Cover.PatternLocalZones.Count = 0 then Frequency := Cover.Frequency
            else
            begin
              ClimateCell := TerrainCells[CellX, CellY];
              LocalZone := Cover.PatternLocalZones.PatternLocalZoneByName(ClimateCell.Name);
              if LocalZone <> nil then Frequency := LocalZone.Frequency
              else Frequency := Cover.Frequency;
            end;
            if Frequency / Cover.MaxLocalFrequency > Random then
            begin
              if Failures > GlobalParams.FailStandCount then Break;
              Failures := Failures + 1;
              HeightAboveMinimum := Elevation[X, Y] - LowestElevation;
              if (Cover.MinHeight < HeightAboveMinimum) and (Cover.MaxHeight > HeightAboveMinimum) then
                if not PatternDeltaHeightExceed(X, Y, Cover) then
                  if AreaAngleInRange(X - Cover.Pattern.FWidth div 2, X + Cover.Pattern.FWidth div 2,
                    Y - Cover.Pattern.FHeight div 2, Y + Cover.Pattern.FHeight div 2,
                    Cover.MinAngle, Cover.MaxAngle) then
                    if CheckPatternIntersect(X, Y, Cover.Pattern, Cover.NoIntersect, Angle) then
                    begin
                      if Cover.NoObjectsOnBorder and not IsMapCoords(X, Y) then
                      begin
                        SavedObjectsStand := Cover.Pattern.FGameObjectsStand;
                        Cover.Pattern.FGameObjectsStand := False;
                        if Cover.ObjectAngleEnabled then
                          Cover.Pattern.Stand(Player,
                            X - BorderSize - 1 - MapWidth div 2 + OffsetX,
                            Y - BorderSize - 1 - MapHeight div 2 + OffsetZ,
                            Angle, Cover.MinObjectAngle, Cover.MaxObjectAngle, False)
                        else Cover.Pattern.Stand(Player,
                          X - BorderSize - 1 - MapWidth div 2 + OffsetX,
                          Y - BorderSize - 1 - MapHeight div 2 + OffsetZ, Angle, False);
                        Cover.Pattern.FGameObjectsStand := SavedObjectsStand;
                      end
                      else
                      begin
                        if Cover.ObjectAngleEnabled then
                          Cover.Pattern.Stand(Player,
                            X - BorderSize - 1 - MapWidth div 2 + OffsetX,
                            Y - BorderSize - 1 - MapHeight div 2 + OffsetZ,
                            Angle, Cover.MinObjectAngle, Cover.MaxObjectAngle, False)
                        else Cover.Pattern.Stand(Player,
                          X - BorderSize - 1 - MapWidth div 2 + OffsetX,
                          Y - BorderSize - 1 - MapHeight div 2 + OffsetZ, Angle, False);
                        { With these casts Delphi evaluates the pattern width separately for each bound. }
                        LowestHeight := GetMinHeightInArea(
                          Integer(X) - Cover.Pattern.FWidth div 2, Integer(X) + Cover.Pattern.FWidth div 2,
                          Integer(Y) - Cover.Pattern.FHeight div 2, Integer(Y) + Cover.Pattern.FHeight div 2);
                        if not IsMapCoords(X, Y) and Cover.Pattern.FGameObjectsStand and
                          (Cover.Pattern.GetCount = 1) then
                          Player.GetGameObject(Player.CountOfGameObject - 1).FPosition.SetCoordinate(1, LowestHeight);
                      end;
                      if IsMapCoords(X, Y) then Cover.BorderPlacementCount := MaxInteger(Cover.BorderPlacementCount - 1, 0)
                      else Cover.MapPlacementCount := MaxInteger(Cover.MapPlacementCount - 1, 0);
                      FillPatternMaps(X, Y, Cover.Pattern, Cover.NoIntersect, Angle);
                      Placed := True;
                      if IsMapCoords(X, Y) then OffsetY := OffsetY + 1
                      else RegionIndex := RegionIndex + 1;
                    end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ @end $723748 }

{ @routine $723E48 TXMapGenerator_PutPatternsOnMap }
procedure TXMapGenerator.PutPatternsOnMap;
var
  BorderSize, J, Index, MapWidth, MapHeight, I: Integer;
  CellX, CellY, Failures, PatternWidth, PatternHeight, X, Y: Integer;
  ClimateCell: TXTerrainLocalParamsItem;
  LocalZone: TXPatternLocalZone;
  Found, Placed, SavedObjectsStand: Boolean;
  Angle, LocalFrequency, HeightAboveMinimum, LowestHeight, ExpectedMapCount, ExpectedBorderCount, Factor: Single;
  Player: TXPlayer;
  Season: TXSeasonType;
  Covers: TXPatternCoverList;
begin
  TLog('Adding patterns');
  if (ClimaticZonesCollection.CurrentClimaticZone <> nil) and
    (ClimaticZonesCollection.CurrentClimaticZone.PatternCovers.Count <> 0) then
  begin
    Season := TXProject(FProject).FMap.FSeasonSet.DefaultIndex;
    MapWidth := GetTerrain.Width;
    MapHeight := GetTerrain.Height;
    if UseBorders then BorderSize := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize)
    else BorderSize := 0;
    if GlobalParams.DefaultMapSize > 0 then
    begin
      StepX := (MapWidth * MapHeight) / Sqr(GlobalParams.DefaultMapSize);
      StepY := ((MapWidth + 2 * BorderSize) * (MapHeight + 2 * BorderSize) - MapWidth * MapHeight) /
        (8 * Sqr(GlobalParams.DefaultMapSize));
    end
    else
    begin
      StepX := 1;
      StepY := 1;
    end;
    for Index := 0 to ClimaticZonesCollection.CurrentClimaticZone.PatternCovers.Count - 1 do
    begin
      ClimaticZonesCollection.CurrentClimaticZone.PatternCovers.GetPatternCover(Index).MapPlacementCount := 0;
      ClimaticZonesCollection.CurrentClimaticZone.PatternCovers.GetPatternCover(Index).BorderPlacementCount := 0;
    end;
    for Index := 0 to ClimaticZonesCollection.CurrentClimaticZone.PatternCovers.Count - 1 do
      with ClimaticZonesCollection.CurrentClimaticZone.PatternCovers.GetPatternCover(Index) do
      begin
        ProgressPercent := Round(Index / ClimaticZonesCollection.CurrentClimaticZone.PatternCovers.Count * 25);
        if Assigned(OnProgressMapGenPositionChange) then OnProgressMapGenPositionChange(Self);
        MapPlacementCount := 0;
        BorderPlacementCount := 0;
        TargetMapCount := 0;
        TargetBorderCount := 0;
        if Pattern <> nil then
          if (((Season = stSummer) and Pattern.FSummer) or
             ((Season = stAutumn) and Pattern.FAutumn) or
             ((Season = stWinter) and Pattern.FWinter) or
             ((Season = stSpring) and Pattern.FSpring)) and
            not (OnBorder and not OnMap and (BorderSize = 0)) then
          begin
            ExpectedMapCount := 0;
            ExpectedBorderCount := 0;
            MaxLocalFrequency := 0;
            Factor := GlobalParams.FrequencyFactor / ClimaticZonesCollection.CurrentClimaticZone.PatternCovers.Count;
            if OnMap and OnBorder then
            begin
              if UseBorders then
              begin
                for I := 0 to 3 * GlobalParams.CellsResolution - 1 do
                  for J := 0 to 3 * GlobalParams.CellsResolution - 1 do
                  begin
                    ClimateCell := TerrainCells[I, J];
                    LocalZone := PatternLocalZones.PatternLocalZoneByName(ClimateCell.Name);
                    if LocalZone <> nil then LocalFrequency := LocalZone.Frequency
                    else LocalFrequency := Frequency;
                    if LocalFrequency > 0 then
                      if RightCellForPattern(ClimaticZonesCollection.CurrentClimaticZone.PatternCovers.GetPatternCover(Index), I, J) then
                      begin
                        if IsMapCell(I, J) then
                          ExpectedMapCount := ExpectedMapCount + Factor * LocalFrequency * Width * Height / Sqr(3 * GlobalParams.CellsResolution)
                        else
                          ExpectedBorderCount := ExpectedBorderCount + Factor * LocalFrequency * Width * Height / Sqr(3 * GlobalParams.CellsResolution);
                        if LocalFrequency > MaxLocalFrequency then MaxLocalFrequency := LocalFrequency;
                      end;
                  end;
              end
              else
              begin
                for I := GlobalParams.CellsResolution to 2 * GlobalParams.CellsResolution - 1 do
                  for J := GlobalParams.CellsResolution to 2 * GlobalParams.CellsResolution - 1 do
                  begin
                    ClimateCell := TerrainCells[I, J];
                    LocalZone := PatternLocalZones.PatternLocalZoneByName(ClimateCell.Name);
                    if LocalZone <> nil then LocalFrequency := LocalZone.Frequency
                    else LocalFrequency := Frequency;
                    if LocalFrequency > 0 then
                      if RightCellForPattern(ClimaticZonesCollection.CurrentClimaticZone.PatternCovers.GetPatternCover(Index), I, J) then
                      begin
                        ExpectedMapCount := ExpectedMapCount + Factor * LocalFrequency * GetTerrain.Width * GetTerrain.Height /
                          Sqr(GlobalParams.CellsResolution);
                        if LocalFrequency > MaxLocalFrequency then MaxLocalFrequency := LocalFrequency;
                      end;
                  end;
              end;
            end
            else if OnMap and not OnBorder then
            begin
              for I := GlobalParams.CellsResolution to 2 * GlobalParams.CellsResolution - 1 do
                for J := GlobalParams.CellsResolution to 2 * GlobalParams.CellsResolution - 1 do
                begin
                  if PatternLocalZones.Count = 0 then LocalFrequency := Frequency
                  else
                  begin
                    ClimateCell := TerrainCells[I, J];
                    LocalZone := PatternLocalZones.PatternLocalZoneByName(ClimateCell.Name);
                    if LocalZone <> nil then LocalFrequency := LocalZone.Frequency
                    else LocalFrequency := Frequency;
                  end;
                  if LocalFrequency > 0 then
                    if RightCellForPattern(ClimaticZonesCollection.CurrentClimaticZone.PatternCovers.GetPatternCover(Index), I, J) then
                    begin
                      ExpectedMapCount := ExpectedMapCount + Factor * LocalFrequency * GetTerrain.Width * GetTerrain.Height /
                        Sqr(GlobalParams.CellsResolution);
                      if LocalFrequency > MaxLocalFrequency then MaxLocalFrequency := LocalFrequency;
                    end;
                end;
            end
            else if not OnMap and OnBorder and (BorderSize > 0) then
            begin
              for I := 0 to 3 * GlobalParams.CellsResolution - 1 do
                for J := 0 to 3 * GlobalParams.CellsResolution - 1 do
                  if not OSWGeometry.IsInRange(I, GlobalParams.CellsResolution, 2 * GlobalParams.CellsResolution - 1) or
                    not OSWGeometry.IsInRange(J, GlobalParams.CellsResolution, 2 * GlobalParams.CellsResolution - 1) then
                  begin
                    if PatternLocalZones.Count = 0 then LocalFrequency := Frequency
                    else
                    begin
                      ClimateCell := TerrainCells[I, J];
                      LocalZone := PatternLocalZones.PatternLocalZoneByName(ClimateCell.Name);
                      if LocalZone <> nil then LocalFrequency := LocalZone.Frequency
                      else LocalFrequency := Frequency;
                    end;
                    if LocalFrequency > 0 then
                      if RightCellForPattern(ClimaticZonesCollection.CurrentClimaticZone.PatternCovers.GetPatternCover(Index), I, J) then
                      begin
                        ExpectedBorderCount := ExpectedBorderCount + Factor * LocalFrequency * Width * Height /
                          Sqr(3 * GlobalParams.CellsResolution);
                        if LocalFrequency > MaxLocalFrequency then MaxLocalFrequency := LocalFrequency;
                      end;
                  end;
            end;
            if ExpectedMapCount > MaxMapCount * StepX then ExpectedMapCount := MaxMapCount * StepX;
            if ExpectedBorderCount > MaxBorderCount * StepY then ExpectedBorderCount := MaxBorderCount * StepY;
            TargetMapCount := Math.Floor(ExpectedMapCount);
            if Random < Frac(ExpectedMapCount) then TargetMapCount := TargetMapCount + 1;
            TargetBorderCount := Math.Floor(ExpectedBorderCount);
            if Random < Frac(ExpectedBorderCount) then TargetBorderCount := TargetBorderCount + 1;
          end;
      end;
    OffsetY := 0;
    RegionIndex := 0;
    TargetPatternCount := 0;
    PatternCovers.Clear;
    with ClimaticZonesCollection.CurrentClimaticZone.PatternCovers do
      for I := 0 to Count - 1 do
      begin
        if not GetPatternCover(I).LastStand then PatternCovers.Add(GetPatternCover(I));
        TargetPatternCount := TargetPatternCount + GetPatternCover(I).TargetMapCount + GetPatternCover(I).TargetBorderCount;
      end;
    if PatternCovers.Count > 0 then PutPatternsFromList(PatternCovers);
    PatternCovers.Clear;
    with ClimaticZonesCollection.CurrentClimaticZone.PatternCovers do
      for I := 0 to Count - 1 do
        if GetPatternCover(I).LastStand then PatternCovers.Add(GetPatternCover(I));
    if PatternCovers.Count > 0 then PutPatternsFromList(PatternCovers);
    PatternCovers.Clear;
    ProgressPercent := 100;
    if Assigned(OnProgressMapGenPositionChange) then OnProgressMapGenPositionChange(Self);
  end;
end;
{ @end $723E48 }

{ @routine $72479C TXMapGenerator_SetLightPattern }
procedure TXMapGenerator.SetLightPattern;
var
  I, SelectedIdx: Integer;
  Season: TXSeasonType;
  Zone: TXClimaticZoneItem;
  Target, Weight, Total: Single;
begin
  Zone := ClimaticZonesCollection.CurrentClimaticZone;
  Season := TXProject(FProject).FMap.FSeasonSet.DefaultIndex;
  if Zone.LightPatterns[Season].Count = 0 then Exit;
  Total := 0;
  for I := 0 to Zone.LightPatterns[Season].Count - 1 do
    Total := Total + Zone.LightPatterns[Season].GetLightPattern(I).Frequency;
  Target := Random * Total;
  Weight := 0;
  SelectedIdx := Zone.LightPatterns[Season].Count - 1;
  for I := 0 to Zone.LightPatterns[Season].Count - 1 do
  begin
    Weight := Weight + Zone.LightPatterns[Season].GetLightPattern(I).Frequency;
    if Weight >= Target then
    begin
      SelectedIdx := I;
      Break;
    end;
  end;
  if (SelectedIdx > -1) and (SelectedIdx < Zone.LightPatterns[Season].Count) then
    TXLightPatterns(TXProject(FProject).Resources.FLightPatternsLibrary).SetLightPattern(Zone.LightPatterns[Season].GetLightPattern(SelectedIdx).ID);
end;
{ @end $72479C }

{ @routine $72489C TXMapGenerator_AddPatternMapValue }
procedure TXMapGenerator.AddPatternMapValue(X, Y: Single);
var
  TerrainWidth, TerrainHeight, Border, GX, GY: Integer;
begin
  TerrainWidth := GetTerrain.Width;
  TerrainHeight := GetTerrain.Height;
  Border := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize);
  GX := Border + Math.Floor(X) + TerrainWidth div 2;
  GY := Border + Math.Floor(Y) + TerrainHeight div 2;
  if (GX >= 0) and (GX <= High(CastleMask)) and (GY >= 0) and (GY <= High(CastleMask[0])) then
  begin
    CastleMask[GX, GY] := True;
    PatternMask[GX, GY] := True;
  end;
end;
{ @end $72489C }

function TXMapGenerator.GetAllPatternMapValue(X, Y: Integer): Boolean;
var
  MapWidth, MapHeight, Border: Integer;
begin
  MapWidth := Terrain.Width;
  MapHeight := Terrain.Height;
  Border := Math.Floor(TXTerrainBorders(Terrain.Borders).BorderSize);
  if (X > -1) and (X < Terrain.Width) and (Y > -1) and (Y < Terrain.Height) then
    Result := CastleMask[Border + X, Border + Y]
  else
    Result := True;
end;

{ @routine $7249AC TXMapGenerator_AddPatternMapLine }
procedure TXMapGenerator.AddPatternMapLine(StartX, StartZ, EndX, EndZ: Single; Radius: Integer);
const
  HalfTile = 1 / 2;
var
  Candidate, Hit: TAffineVector;
  Corner1, Corner2, Corner3: TVector2f;
  Offset1, Offset2, Offset3: TVector2f;
  InitialOffset1, InitialOffset2, InitialOffset3: TVector2f;
  Position, Step, Direction, StartPoint, EndPoint: TAffineVector;
  Coordinate: Single;
  CellX, CellY, MapWidth, MapHeight, BorderSize: Integer;
  DirectionX, DirectionZ: Single;
  X, Y: Integer;
  Missed: Boolean;

  // @nested $72497C MySign
  function MySign(Value: Single): Single; // @addr $72497C
  begin
    if Value < 0 then
      Result := -1
    else
      Result := 1;
  end;

begin
  MapWidth := GetTerrain.Width;
  MapHeight := GetTerrain.Height;
  BorderSize := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize);
  StartPoint := AffineVectorMake(StartX, 0, StartZ);
  EndPoint := AffineVectorMake(EndX, 0, EndZ);
  Direction := VectorNormalize(VectorSubtract(EndPoint, StartPoint));
  Position := StartPoint;
  Hit := StartPoint;
  Step := VectorScale(Direction, 0.05);
  DirectionX := MySign(Direction[0]);
  DirectionZ := MySign(Direction[2]);
  Offset1[0] := -DirectionX * HalfTile;
  Offset1[1] := HalfTile * DirectionZ;
  Offset2[0] := HalfTile * DirectionX;
  Offset2[1] := HalfTile * DirectionZ;
  Offset3[0] := HalfTile * DirectionX;
  Offset3[1] := -DirectionZ * HalfTile;
  InitialOffset1 := Offset1;
  InitialOffset2 := Offset2;
  InitialOffset3 := Offset3;
  while VectorDistance(Hit, StartPoint) < VectorDistance(EndPoint, StartPoint) do
  begin
    Candidate := Position;
    Coordinate := Position[0];
    if Abs(OSWGeometry.Round(Coordinate) - Coordinate) < 0.000001 then
      if Direction[0] < 0 then Candidate[0] := Candidate[0] - 0.05
      else Candidate[0] := Candidate[0] + 0.05;
    Coordinate := Position[2];
    if Abs(OSWGeometry.Round(Coordinate) - Coordinate) < 0.000001 then
      if Direction[2] < 0 then Candidate[2] := Candidate[2] - 0.05
      else Candidate[2] := Candidate[2] + 0.05;
    Corner1[0] := Candidate[0] + Offset1[0];
    Corner1[1] := Candidate[2] + Offset1[1];
    Corner2[0] := Candidate[0] + Offset2[0];
    Corner2[1] := Candidate[2] + Offset2[1];
    Corner3[0] := Candidate[0] + Offset3[0];
    Corner3[1] := Candidate[2] + Offset3[1];
    Missed := not LightInfiniteLineIntersection(Corner1[0], Corner1[1], Corner2[0], Corner2[1],
      StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2], Hit[0], Hit[2]);
    if LightInfiniteLineIntersection(Corner2[0], Corner2[1], Corner3[0], Corner3[1],
      StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2], Candidate[0], Candidate[2]) then
      if Missed or (VectorDistance2XZ(Candidate, StartPoint) < VectorDistance2XZ(Hit, StartPoint)) then
        Hit := Candidate;
    Position := VectorAdd(Hit, Step);
    CellX := Math.Floor(Position[0]) + MapWidth div 2;
    CellY := Math.Floor(Position[2]) + MapHeight div 2;
    for X := CellX - Radius to CellX + Radius do
      for Y := CellY - Radius to CellY + Radius do
        if Sqr(X - CellX) + Sqr(Y - CellY) <= Sqr(Radius) then
          if (BorderSize + X >= 0) and (BorderSize + X <= High(CastleMask)) and
             (BorderSize + Y >= 0) and (BorderSize + Y <= High(CastleMask[0])) then
          begin
            CastleMask[BorderSize + X, BorderSize + Y] := True;
            PatternMask[BorderSize + X, BorderSize + Y] := True;
          end;
  end;
end;
{ @end $7249AC }

{ @routine $724E48 TXMapGenerator_GetImageColorByTerrainCoords }
function TXMapGenerator.GetImageColorByTerrainCoords(Bitmap: TBitmap; X, Z: Integer): Integer;
var
  Column, Row: Integer;
begin
  Column := Math.Floor(Bitmap.Width div 2 + X / Castles.SchemeScale);
  Row := Math.Floor(Bitmap.Height div 2 + Z / Castles.SchemeScale);
  if OSWGeometry.IsInRange(Column, 0, Bitmap.Width - 1) and OSWGeometry.IsInRange(Row, 0, Bitmap.Height - 1) then
    Result := {$IFDEF FPC}MapGenFastGetBitmapPixel(Bitmap, Column, Row){$ELSE}Bitmap.Canvas.Pixels[Column, Row]{$ENDIF}
  else Result := clWhite;
end;
{ @end $724E48 }

{ @routine $724F30 TXMapGenerator_GetRandomPattern }
function TXMapGenerator.GetRandomPattern(Patterns: TXPatternFreqs): TXPattern;
var
  I, SelectedIdx: Integer;
  Position, Sum: Single;
begin
  if Patterns.Count = 0 then
  begin
    Result := nil;
    Exit;
  end;
  Sum := 0;
  for I := 0 to Patterns.Count - 1 do Sum := Sum + Patterns.GetPatternFreq(I).Frequency;
  if Sum = 0 then
  begin
    Result := TXPattern(Patterns.GetPatternFreq(0).ResolvedPattern);
    Exit;
  end;
  Position := Random * Sum;
  Sum := 0;
  SelectedIdx := Patterns.Count - 1;
  for I := 0 to Patterns.Count - 1 do
  begin
    Sum := Sum + Patterns.GetPatternFreq(I).Frequency;
    if Sum > Position then
    begin
      SelectedIdx := I;
      Break;
    end;
  end;
  Result := TXPattern(Patterns.GetPatternFreq(SelectedIdx).ResolvedPattern);
end;
{ @end $724F30 }

{ @routine $724FEC TXMapGenerator_AddCastlePatterns }
procedure TXMapGenerator.AddCastlePatterns;
var
  I, J, X, Z, MapWidth, MapHeight, Border, OriginX, OriginZ: Integer;
  MinX, MinZ, MaxX, MaxZ: Integer;
  Scale, Angle: Single;
  Pattern: TXPattern;
begin
  TLog('Adding castle patterns');
  OriginX := Math.Floor(CastlePositions[0][0]);
  OriginZ := Math.Floor(CastlePositions[0][2]);
  MapWidth := GetTerrain.Width;
  MapHeight := GetTerrain.Height;
  if UseBorders then Border := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize)
  else Border := 0;
  Scale := Castles.SchemeScale;
  for I := 0 to Castles.Donjons.Count - 1 do
    if Castles.Donjons.GetSchemeDonjon(I).Patterns.Count > 0 then
    begin
      Pattern := GetRandomPattern(Castles.Donjons.GetSchemeDonjon(I).Patterns);
      if Pattern <> nil then
      begin
        X := OriginX + Round(Scale * Castles.Donjons.GetSchemeDonjon(I).X);
        Z := OriginZ + Round(Scale * Castles.Donjons.GetSchemeDonjon(I).Z);
        Angle := Random(4) * Pi / 2;
        if CheckPatternIntersect(Border + X + MapWidth div 2, Border + Z + MapHeight div 2, Pattern, True, Angle) then
        begin
          Pattern.Stand(CastlePatternsPlayer, X, Z, Angle, False);
          FillPatternMaps(Border + X + MapWidth div 2, Border + Z + MapHeight div 2, Pattern, True, Angle);
        end;
      end;
    end;

  with Castles do
  begin
    for I := 0 to SchemeWidth - 1 do
      for J := 0 to SchemeHeight - 1 do
        if GetPatternMapValue(I, J) then
        begin
          Pattern := GetRandomPattern(SelectedCastleType.ResolvedPatternList.PatternList);
          if Pattern <> nil then
          begin
            Angle := Random(4) * Pi / 2;
            MinX := OriginX + Round((I - (SchemeWidth + 1) / 2) * Scale);
            MinZ := OriginZ + Round((J - (SchemeHeight + 1) / 2) * Scale);
            MaxX := OriginX + Round((I + 1 - (SchemeWidth + 1) / 2) * Scale);
            MaxZ := OriginZ + Round((J + 1 - (SchemeHeight + 1) / 2) * Scale);
            for X := MinX to MaxX do
              for Z := MinZ to MaxZ do
                if CheckPatternIntersect(Border + X + MapWidth div 2, Border + Z + MapHeight div 2, Pattern, True, Angle) then
                begin
                  Pattern.Stand(CastlePatternsPlayer, X, Z, Angle, False);
                  FillPatternMaps(Border + X + MapWidth div 2, Border + Z + MapHeight div 2, Pattern, True, Angle);
                end;
          end;
        end;
  end;
end;
{ @end $724FEC }

{ @routine $7254AC TXMapGenerator_AddCastleRoads }
procedure TXMapGenerator.AddCastleRoads;
var
  I, J, K, FirstDecal, Border, OriginX, OriginZ, LastDecal, MapWidth, MapHeight: Integer;
  Track: TAffineVectorList;
  DecalPosition, StartPoint, FinishPoint: TAffineVector;
begin
  TLog('Adding castle roads');
  if Castles.RoadDecalSet <> nil then
  begin
    OriginX := Math.Floor(CastlePositions[0][0]);
    OriginZ := Math.Floor(CastlePositions[0][2]);
    Track := TAffineVectorList.Create;
    FirstDecal := TXProject(FProject).GetDecalManager.GetDecalCount;
    with Castles.Roads do
      for I := 0 to Count - 1 do
      begin
        GetDecalTrackNode(I).Decal := nil;
        GetDecalTrackNode(I).DecalInfo := nil;
      end;
    with Castles.Roads do
      for I := 0 to Count - 1 do
        for J := I + 1 to Count - 1 do
          if GetDecalTrackNode(I).Links.IndexOf(GetDecalTrackNode(J)) > -1 then
          begin
            Track.Clear;
            StartPoint := VectorAdd(GetDecalTrackNode(I).Position, AffineVectorMake(OriginX, 0, OriginZ));
            FinishPoint := VectorAdd(GetDecalTrackNode(J).Position, AffineVectorMake(OriginX, 0, OriginZ));
            Track.Add(StartPoint);
            Track.Add(FinishPoint);
            GetDecalSetManager.BuildConnections(TXDecalSet(Castles.RoadDecalSet).Name,
              Track, nil, nil, False, False);
            for K := 0 to GetDecalSetManager.FDecalList.Count - 1 do
            begin
              if (GetDecalTrackNode(I).Decal = nil) or (GetDecalTrackNode(I).DecalInfo = nil) then
                if VectorDistance(StartPoint, Track[K]) < 0.000001 then
                begin
                  GetDecalTrackNode(I).Switched := Boolean(GetDecalSetManager.FSwitchedList.Get(K));
                  GetDecalTrackNode(I).Decal := TXDecal(GetDecalSetManager.FDecalList.Get(K));
                  GetDecalTrackNode(I).DecalInfo := TXDecalInfo(GetDecalSetManager.FDecalInfoList.Get(K));
                end;
              if (GetDecalTrackNode(J).Decal = nil) or (GetDecalTrackNode(J).DecalInfo = nil) then
                if VectorDistance(FinishPoint, Track[K]) < 0.000001 then
                begin
                  GetDecalTrackNode(J).Switched := Boolean(GetDecalSetManager.FSwitchedList.Get(K));
                  if K = 0 then GetDecalTrackNode(J).Switched := not GetDecalTrackNode(J).Switched;
                  GetDecalTrackNode(J).Decal := TXDecal(GetDecalSetManager.FDecalList.Get(K));
                  GetDecalTrackNode(J).DecalInfo := TXDecalInfo(GetDecalSetManager.FDecalInfoList.Get(K));
                end;
            end;
          end;

    LastDecal := TXProject(FProject).GetDecalManager.GetDecalCount;
    MapWidth := GetTerrain.Width;
    MapHeight := GetTerrain.Height;
    if UseBorders then Border := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize)
    else Border := 0;
    for I := FirstDecal to LastDecal - 1 do
    begin
      DecalPosition := TXProject(FProject).GetDecalManager.GetDecal(I).FPosition.AsAffineVector;
      if OSWGeometry.IsInRange(Math.Floor(DecalPosition[0]) + MapWidth div 2, 0.0, MapWidth - 1) and
         OSWGeometry.IsInRange(Math.Floor(DecalPosition[2]) + MapHeight div 2, 0.0, MapHeight - 1) then
      begin
        CastleMask[Border + Math.Floor(DecalPosition[0]) + MapWidth div 2][Border + Math.Floor(DecalPosition[2]) + MapHeight div 2] := True;
        PatternMask[Border + Math.Floor(DecalPosition[0]) + MapWidth div 2][Border + Math.Floor(DecalPosition[2]) + MapHeight div 2] := True;
      end;
    end;
    Track.Destroy;
  end;
end;
{ @end $7254AC }

{ @routine $725A68 TXMapGenerator_AddCastlePatternMap }
procedure TXMapGenerator.AddCastlePatternMap;
var
  Index, Radius, CenterX, CenterZ, MapWidth, MapHeight, BorderSize: Integer;
  BlockName: AnsiString;
  Castle: TXCastleItem;
  Params: TXCastleBlock;
  X, Z: Integer;
begin
  MapWidth := GetTerrain.Width;
  MapHeight := GetTerrain.Height;
  if UseBorders then BorderSize := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize)
  else BorderSize := 0;
  Castle := TXWallConstructor(TXProject(FProject).WallConstructor).CurrentCastle;
  for Index := 0 to Castle.FMainWallBlocks.Count - 1 do
  begin
    BlockName := Castle.GetMainWallBlock(Index).FName;
    Params := Castles.SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockByName(BlockName);
    CenterX := OSWGeometry.Round(Castle.GetMainWallBlock(Index).FPosition[0]);
    CenterZ := OSWGeometry.Round(Castle.GetMainWallBlock(Index).FPosition[2]);
    Radius := Params.PatternMaskRadius;
    for X := CenterX - Radius to CenterX + Radius do
      for Z := CenterZ - Radius to CenterZ + Radius do
        if Sqr(X - CenterX) + Sqr(Z - CenterZ) <= Sqr(Radius) then
          if (X + BorderSize + MapWidth div 2 >= 0) and (X + BorderSize + MapWidth div 2 <= High(CastleMask)) and
             (Z + BorderSize + MapHeight div 2 >= 0) and (Z + BorderSize + MapHeight div 2 <= High(CastleMask[0])) then
          begin
            CastleMask[X + BorderSize + MapWidth div 2, Z + BorderSize + MapHeight div 2] := True;
            PatternMask[X + BorderSize + MapWidth div 2, Z + BorderSize + MapHeight div 2] := True;
          end;
  end;
end;
{ @end $725A68 }

{ @routine $725C60 TXMapGenerator_PutCastlePatternPlateau }
procedure TXMapGenerator.PutCastlePatternPlateau;
var
  TowerX, TowerZ, WeightedHeight, TotalWeight, Distance, Weight, PlateauBlend, PlateauHeightOffset, TerrainHeight: Single;
  X, Z, MapWidth, MapHeight, I, Color, Green, Col, Row: Integer;
  ExactTowerHit: Boolean;
{$IFDEF FPC}
  BmpView: TMapGenBitmapView;
{$ENDIF}
begin
  with Castles do
  begin
    MarkTowers;
    MapWidth := GetTerrain.Width;
    MapHeight := GetTerrain.Height;
    PlateauHeightOffset := SelectedScheme.PlateauHeight;
{$IFDEF FPC}
    MapGenBitmapViewInitRead(BmpView, Bitmap);
    try
{$ENDIF}
    for X := -MapWidth div 2 to MapWidth div 2 do
      for Z := -MapHeight div 2 to MapHeight div 2 do
      begin
{$IFDEF FPC}
        Col := Math.Floor(BmpView.Width div 2 + X / SchemeScale);
        Row := Math.Floor(BmpView.Height div 2 + Z / SchemeScale);
        if OSWGeometry.IsInRange(Col, 0, BmpView.Width - 1) and OSWGeometry.IsInRange(Row, 0, BmpView.Height - 1) then
          Color := MapGenBitmapViewGetPixel(BmpView, Col, Row)
        else
          Color := clWhite;
{$ELSE}
        Color := GetImageColorByTerrainCoords(Bitmap, X, Z);
{$ENDIF}
        Green := Color mod 65536 div 256;
        if Green = 255 then Continue;
        PlateauBlend := (255 - Green) /
          (255 - SelectedScheme.Green);
        TotalWeight := 0;
        WeightedHeight := 0;
        ExactTowerHit := False;
        for I := 0 to Towers.Count - 1 do
          if Towers.GetSchemeTower(I).Visited then
          begin
            TowerX := CastlePositions[0][0] + SchemeScale * Towers.GetSchemeTower(I).X;
            TowerZ := CastlePositions[0][2] + SchemeScale * Towers.GetSchemeTower(I).Z;
            Distance := Sqrt(Sqr(TowerX - X) + Sqr(TowerZ - Z));
            if Distance <= 1e-6 then
            begin
              WeightedHeight := Towers.GetSchemeTower(I).Block.FPosition[1];
              ExactTowerHit := True;
              Break;
            end;
            Weight := Math.Power(1 / Distance, GlobalParams.CastlePlateauFactor);
            TotalWeight := Weight + TotalWeight;
            WeightedHeight := Weight *
              Towers.GetSchemeTower(I).Block.FPosition[1] + WeightedHeight;
          end;
        if not ExactTowerHit and (TotalWeight > 0) then WeightedHeight := WeightedHeight / TotalWeight;
        TerrainHeight := GetTerrain.TerrainData.GetHeightData(X + MapWidth div 2, MapHeight div 2 - Z);
        GetTerrain.TerrainData.SetHeightData(X + MapWidth div 2, MapHeight div 2 - Z,
          (WeightedHeight + PlateauHeightOffset) * PlateauBlend + (1 - PlateauBlend) * TerrainHeight);
      end;
{$IFDEF FPC}
    finally
      MapGenBitmapViewDone(BmpView);
    end;
{$ENDIF}
  end;
end;
{ @end $725C60 }

{ @routine $725F28 TXMapGenerator_JustifyTowerPositions }
procedure TXMapGenerator.JustifyTowerPositions;
var
  FirstParams, SecondParams: TXCastleBlock;
  Height, MaxHeightGap: Single;
  I, J: Integer;
  Changed: Boolean;
  First, Second: TXSchemeTower;
  FirstBlock, SecondBlock: TXMainWallBlockItem;
begin
  Changed := True;
  while Changed do
  begin
    Changed := False;
    for I := 0 to Castles.Towers.Count - 1 do
      if not Changed then
        for J := I + 1 to Castles.Towers.Count - 1 do
        begin
          First := Castles.Towers.GetSchemeTower(I);
          Second := Castles.Towers.GetSchemeTower(J);
          if (First.Neighbours.IndexOf(Second) > -1) or (Second.Neighbours.IndexOf(First) > -1) then
          begin
            with TXWallConstructor(TXProject(FProject).WallConstructor) do
            begin
              FirstBlock := CurrentCastle.GetMainWallBlock(I);
              SecondBlock := CurrentCastle.GetMainWallBlock(J);
            end;
            if Assigned(FirstBlock) and Assigned(SecondBlock) then
            begin
              FirstParams := Castles.SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockByName(FirstBlock.FName);
              SecondParams := Castles.SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockByName(SecondBlock.FName);
              MaxHeightGap := MinFloat(FirstParams.DeltaHeight, SecondParams.DeltaHeight);
              if MaxHeightGap + 1e-6 < Abs(FirstBlock.FPosition[1] - SecondBlock.FPosition[1]) then
              begin
                if FirstBlock.FPosition[1] > SecondBlock.FPosition[1] then
                begin
                  Height := SecondBlock.FPosition[1] + MaxHeightGap;
                  FirstBlock.FPosition := AffineVectorMake(FirstBlock.FPosition[0], Height, FirstBlock.FPosition[2]);
                end
                else
                begin
                  Height := FirstBlock.FPosition[1] + MaxHeightGap;
                  SecondBlock.FPosition := AffineVectorMake(SecondBlock.FPosition[0], Height, SecondBlock.FPosition[2]);
                end;
                Changed := True;
                Break;
              end;
            end;
          end;
        end;
  end;
end;
{ @end $725F28 }

{ @routine $726108 TXMapGenerator_GetTowerRaycastPositions }
procedure TXMapGenerator.GetTowerRaycastPositions;
var
  Castle: TXCastleItem;
  I: Integer;
  Y: Single;
begin
  Castle := TXWallConstructor(TXProject(FProject).WallConstructor).CurrentCastle;
  for I := 0 to Castle.FMainWallBlocks.Count - 1 do
  begin
    Y := GetTerrain.RayCastIntersect(Castle.GetMainWallBlock(I).FPosition[0], -Castle.GetMainWallBlock(I).FPosition[2]);
    Castle.GetMainWallBlock(I).FPosition := AffineVectorMake(Castle.GetMainWallBlock(I).FPosition[0], Y, Castle.GetMainWallBlock(I).FPosition[2]);
  end;
end;
{ @end $726108 }

{ @routine $7261B0 TXMapGenerator_ModifyTerrainUnderTowers }
procedure TXMapGenerator.ModifyTerrainUnderTowers;
var
  Castle: TXCastleItem;
  I: Integer;
begin
  Castle := TXWallConstructor(TXProject(FProject).WallConstructor).CurrentCastle;
  for I := 0 to Castle.FMainWallBlocks.Count - 1 do
    if Castle.GetMainWallBlock(I).FBlockType <> btWall then
      SetHeightInRadius(Castle.GetMainWallBlock(I).FPosition[0],
        Castle.GetMainWallBlock(I).FPosition[2], Castle.GetMainWallBlock(I).FPosition[1]);
end;
{ @end $7261B0 }

{ @routine $726218 TXMapGenerator_AddWallsPatternMap }
procedure TXMapGenerator.AddWallsPatternMap;
var
  FirstTower, SecondTower: TXSchemeTower;
  I, J: Integer;
  Start, Finish: TAffineVector;
begin
  for I := 0 to Castles.Towers.Count - 1 do
    for J := I + 1 to Castles.Towers.Count - 1 do
    begin
      FirstTower := Castles.Towers.GetSchemeTower(I);
      SecondTower := Castles.Towers.GetSchemeTower(J);
      if Castles.IsConnected(FirstTower, SecondTower) then
        with TXWallConstructor(TXProject(FProject).WallConstructor) do
        begin
          Start := CurrentCastle.GetMainWallBlock(I).FPosition;
          Finish := CurrentCastle.GetMainWallBlock(J).FPosition;
          AddPatternMapLine(Start[0], Start[2], Finish[0], Finish[2], Self.Castles.WallMaskRadius);
        end;
    end;
end;
{ @end $726218 }

{ @routine $726310 TXMapGenerator_AddGatesPatternMap }
procedure TXMapGenerator.AddGatesPatternMap;
var
  Radius: Integer;
  I, Column, Row: Integer;
  Block: TXMainWallBlockItem;
  Position: TAffineVector;
begin
  Radius := Castles.GatesMaskRadius;
  with TXWallConstructor(TXProject(FProject).WallConstructor) do
    for I := 0 to CurrentCastle.FMainWallBlocks.Count - 1 do
    begin
      Block := CurrentCastle.GetMainWallBlock(I);
      Position := Block.FPosition;
      if Block.FBlockType = btGates then
        for Column := Math.Floor(Position[0] - Radius) to Math.Floor(Position[0] + Radius) do
          for Row := Math.Floor(Position[2] - Radius) to Math.Floor(Position[2] + Radius) do
            if Sqr(Column - Position[0]) + Sqr(Row - Position[2]) <= Sqr(Radius) then
              AddPatternMapValue(Column, Row);
    end;
end;
{ @end $726310 }

{ @routine $726488 TXMapGenerator_AddCastles }
procedure TXMapGenerator.AddCastles;
var
  FirstTower, LastTower: TXSchemeTower;
  Block, LastBlock: TXMainWallBlockItem;
  Variation, WallVariation: TXBlockVariationItem;
  CastleName: AnsiString;
  I, J: Integer;
  X, Z: Single;
  OriginX, OriginZ: Integer;
  Obj: TOSWBaseSceneObject;
  Reversed: Boolean;
  Direction: TAffineVector;
  Castle: TXCastleItem;
begin
  if CastlePositions.Count = 0 then Exit;
  if Castles.SelectedCastleType = nil then
  begin
    TLog('Unknown castle type');
    Exit;
  end;
  if Castles.SelectedScheme = nil then
  begin
    TLog('Unknown castle scheme');
    Exit;
  end;

  OriginX := Math.Floor(CastlePositions[0][0]);
  OriginZ := Math.Floor(CastlePositions[0][2]);
  TLog('castle type: ' + Castles.SelectedCastleType.Name);
  TLog('castle scheme: ' + Castles.SelectedScheme.FileName);
  TLog('Recognizing castle scheme');
  Castles.GenerateCastleScheme;
  with TXProject(FProject).WallConstructor do
  begin
    CastleName := Self.Castles.BaseCastleName;
    Castle := AddCastle(CastleName);
    Castle.FPlayerName := 'castle';
  end;
  with TXProject(FProject).WallConstructor do
    for I := 0 to Self.Castles.Towers.Count - 1 do
    begin
      Block := Self.Castles.Towers.GetSchemeTower(I).Block;
      Variation := Self.Castles.Towers.GetSchemeTower(I).Variation;
      StartTemplate := Block;
      FirstPlacementPoint := AffineVectorMake(3.4e38, 3.4e38, 3.4e38);
      LastPlacementPoint := AffineVectorMake(3.4e38, 3.4e38, 3.4e38);
      X := Self.Castles.SchemeScale * Self.Castles.Towers.GetSchemeTower(I).X;
      Z := Self.Castles.SchemeScale * Self.Castles.Towers.GetSchemeTower(I).Z;
      AddTower(OriginX + X, OriginZ + Z, Variation, False);
      Self.Castles.Towers.GetSchemeTower(I).Block := CurrentCastle.GetMainWallBlock(CurrentCastle.FMainWallBlocks.Count - 1);
      AddPatternMapValue(OriginX + X, OriginZ + Z);
    end;

  TLog('Modify tower positions');
  JustifyTowerPositions;
  PutCastlePatternPlateau;
  AddWallsPatternMap;
  AddGatesPatternMap;
  AddCastlePatterns;
  GetTowerRaycastPositions;
  JustifyTowerPositions;
  ModifyTerrainUnderTowers;
  TLog('Adding walls');

  for I := 0 to Castles.Towers.Count - 1 do
    for J := I + 1 to Castles.Towers.Count - 1 do
    begin
      FirstTower := Castles.Towers.GetSchemeTower(I);
      LastTower := Castles.Towers.GetSchemeTower(J);
      if Castles.IsConnected(FirstTower, LastTower) then
        with TXProject(FProject).WallConstructor do
        begin
          Block := CurrentCastle.GetMainWallBlock(I);
          LastBlock := CurrentCastle.GetMainWallBlock(J);
          LastPlacementPoint := Block.FPosition;
          WallTemplate := Self.Castles.WallConnection.Block;
          WallVariation := Self.Castles.WallConnection.Variation;
          AddWall(Block, LastBlock, WallTemplate);
          UpdateWall(CurrentCastle.LastMainWallBlock, WallVariation);
          Obj := GetGameObjectByWallBlock(CurrentCastle.LastMainWallBlock);
          Direction := AffineVectorMake(Obj.AbsoluteUp);
          NegateVector(Direction);
          Reversed := False;
          if VectorDotProduct(Direction, Self.Castles.WallConnection.Direction) < 0 then
          begin
            FlipWall(CurrentCastle.LastMainWallBlock);
            Reversed := True;
          end;
          if Block.FBlockType = btGates then
          begin
            Obj := GetGameObjectByWallBlock(Block);
            Direction := VectorSubtract(Block.FPosition, LastBlock.FPosition);
            Direction[1] := 0;
            NormalizeVector(Direction);
            RotateVectorAroundY(Direction, Pi / 2);
            if Reversed then RotateVectorAroundY(Direction, Pi);
            Obj.SetAbsoluteUp(VectorMake(Direction, 0));
          end;
          if LastBlock.FBlockType = btGates then
          begin
            Obj := GetGameObjectByWallBlock(LastBlock);
            Direction := VectorSubtract(LastBlock.FPosition, Block.FPosition);
            NormalizeVector(Direction);
            RotateVectorAroundY(Direction, Pi / 2);
            if Reversed then RotateVectorAroundY(Direction, Pi);
            Obj.SetAbsoluteUp(VectorMake(Direction, 0));
          end;
        end;
    end;
  AddCastleRoads;
  AddCastlePatternMap;
end;
{ @end $726488 }

{ @routine $726AE8 TXMapGenerator_SmoothTerrain }
procedure TXMapGenerator.SmoothTerrain(X, Z, Passes: Integer; Radius: Single);
var
  BorderSize, MapWidth, MapHeight, CenterX, CenterY: Integer;
  Value: Single;
  Pass, I, J: Integer;
begin
  MapWidth := GetTerrain.Width;
  MapHeight := GetTerrain.Height;
  BorderSize := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize);
  CenterX := MapWidth div 2 + X;
  CenterY := -Z + MapHeight div 2;
  for Pass := 0 to Passes - 1 do
    for I := CenterX - Math.Floor(Radius) to CenterX + Math.Floor(Radius) do
      for J := CenterY - Math.Floor(Radius) to CenterY + Math.Floor(Radius) do
        if PlacementAllowed[BorderSize + I, BorderSize + J] and
           (Sqr(I - CenterX) + Sqr(J - CenterY) < Sqr(Radius)) then
          if OSWGeometry.IsInRange(I, 1, MapWidth - 1) then
            if OSWGeometry.IsInRange(J, 1, MapHeight - 1) then
              with GetTerrain.TerrainData do
              begin
                Value := (GetHeightData(I, J) + GetHeightData(I - 1, J) + GetHeightData(I + 1, J) +
                  GetHeightData(I, J - 1) + GetHeightData(I, J + 1)) / 5;
                SetHeightData(I, J, Value);
              end;
end;
{ @end $726AE8 }

{ @routine $726D2C TXMapGenerator_SetHeightInRadius }
procedure TXMapGenerator.SetHeightInRadius(X, Z, Radius, Value: Single);
var
  TerrainWidth, TerrainHeight, Left, Top, Right, Bottom: Integer;
  LowX, HighX, LowY, HighY: Single;
  I, J: Integer;
begin
  TerrainWidth := GetTerrain.Width;
  TerrainHeight := GetTerrain.Height;
  LowX := X - Radius + TerrainWidth div 2;
  HighX := X + Radius + TerrainWidth div 2;
  LowY := -Z - Radius + TerrainHeight div 2;
  HighY := -Z + Radius + TerrainHeight div 2;
  Left := Math.Floor(LowX);
  Top := Math.Floor(LowY);
  Right := Math.Ceil(HighX);
  Bottom := Math.Ceil(HighY);
  for I := Left to Right do
    for J := Top to Bottom do
      if OSWGeometry.IsInRange(I, 0, TerrainWidth) and OSWGeometry.IsInRange(J, 0, TerrainHeight) and
        (Sqr(I - X - TerrainWidth div 2) + Sqr(J + Z - TerrainHeight div 2) <= Sqr(Radius)) then
        GetTerrain.TerrainData.SetHeightData(I, J, Value);
end;
{ @end $726D2C }

{ @routine $726F04 TXMapGenerator_SetVertexHeightInRadius }
procedure TXMapGenerator.SetHeightInRadius(X, Z, Value: Single); // @identity SetVertexHeightInRadius
var
  TerrainWidth, TerrainHeight: Integer;
  BaseX, BaseY, I, J: Integer;
begin
  TerrainWidth := GetTerrain.Width;
  TerrainHeight := GetTerrain.Height;
  BaseX := Math.Floor(TerrainWidth div 2 + X);
  BaseY := Math.Floor(-Z + TerrainHeight div 2);
  for I := 0 to 1 do
    for J := 0 to 1 do
      if OSWGeometry.IsInRange(I, 0, TerrainWidth) and OSWGeometry.IsInRange(J, 0, TerrainHeight) then
        GetTerrain.TerrainData.SetHeightData(BaseX + I, BaseY + J, Value);
end;
{ @end $726F04 }

{ @routine $726FF8 TXMapGenerator_SetWallHeightInRadius }
procedure TXMapGenerator.SetWallHeightInRadius(X, Z: Integer; Radius, Value: Single);
var
  TerrainWidth, TerrainHeight, Left, Top, Right, Bottom, Border: Integer;
  LowX, HighX, LowY, HighY: Single;
  I, J: Integer;
begin
  TerrainWidth := GetTerrain.Width;
  TerrainHeight := GetTerrain.Height;
  Border := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize);
  LowX := X - Radius + TerrainWidth div 2;
  HighX := X + Radius + TerrainWidth div 2;
  LowY := -Z - Radius + TerrainHeight div 2;
  HighY := -Z + Radius + TerrainHeight div 2;
  Left := Math.Floor(LowX);
  Top := Math.Floor(LowY);
  Right := Math.Ceil(HighX);
  Bottom := Math.Ceil(HighY);
  for I := Left to Right do
    for J := Top to Bottom do
      if OSWGeometry.IsInRange(I, 0, TerrainWidth) and OSWGeometry.IsInRange(J, 0, TerrainHeight) and
        (Sqr(I - X - TerrainWidth div 2) + Sqr(J + Z - TerrainHeight div 2) <= Sqr(Radius)) then
      begin
        if Hills[Border + I, Border + J] > Sqr(I - X - TerrainWidth div 2) + Sqr(J + Z - TerrainHeight div 2) then
        begin
          GetTerrain.TerrainData.SetHeightData(I, J, Value);
          Hills[Border + I, Border + J] := Sqr(I - X - TerrainWidth div 2) + Sqr(J + Z - TerrainHeight div 2);
        end
        else
          GetTerrain.TerrainData.SetHeightData(I, J, GetTerrain.TerrainData.GetHeightData(I, J));
      end;
end;
{ @end $726FF8 }

procedure TXMapGenerator.SetWallHeightInRadius(X, Z: Integer; Direction: TVector3f; Radius, Value: Single); // @identity SetWallHeightInDirection
var
  MapWidth, MapHeight, Border, Limit, DX, DY: Integer;
  Offset, Horizontal: TAffineVector;
begin
  MapWidth := Terrain.Width;
  MapHeight := Terrain.Height;
  Border := Math.Floor(TXTerrainBorders(Terrain.Borders).BorderSize);
  Horizontal := Direction;
  Horizontal[1] := 0;
  Limit := Math.Ceil(Radius);
  for DX := -Limit to Limit do
    for DY := -Limit to Limit do
      if OSWGeometry.IsInRange(DX + X + MapWidth div 2, 0, MapWidth) and
        OSWGeometry.IsInRange(DY - Z + MapHeight div 2, 0, MapHeight) and
        (Sqr(DX) + Sqr(DY) <= Sqr(Radius)) then
      begin
        if Hills[DX + Border + X + MapWidth div 2, DY + Border + Z + MapHeight div 2] > Sqr(DX - X - MapWidth div 2) + Sqr(DY + Z - MapHeight div 2) then
        begin
          Offset := AffineVectorMake(DX, 0, DY);
          if VectorDotProduct(Offset, Horizontal) < 0 then
          begin
            Terrain.TerrainData.SetHeightData(DX + X + MapWidth div 2, DY - Z + MapHeight div 2, Value);
            Hills[DX + Border + X + MapWidth div 2, DY + Border + Z + MapHeight div 2] := Sqr(DX) + Sqr(DY);
          end
          else
          begin
            Terrain.TerrainData.SetHeightData(DX, DY, Value + 3);
            Hills[DX + Border + X + MapWidth div 2, DY + Border + Z + MapHeight div 2] := Sqr(DX) + Sqr(DY);
          end;
        end;
      end;
end;

{ @routine $7272C4 TXMapGenerator_SetSmoothInRadius }
procedure TXMapGenerator.SetSmoothInRadius(X, Z, Radius: Single; Value: Boolean);
var
  TerrainWidth, TerrainHeight, Top, Bottom, Left, Right, Border: Integer;
  LowX, HighX, LowY, HighY: Single;
  I, J: Integer;
begin
  TerrainWidth := GetTerrain.Width;
  TerrainHeight := GetTerrain.Height;
  Border := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize);
  LowX := X - Radius + Border + TerrainWidth div 2;
  HighX := X + Radius + Border + TerrainWidth div 2;
  LowY := -Z - Radius + Border + TerrainHeight div 2;
  HighY := -Z + Radius + Border + TerrainHeight div 2;
  Left := Math.Floor(LowX);
  Top := Math.Floor(LowY);
  Right := Math.Ceil(HighX);
  Bottom := Math.Ceil(HighY);
  for I := Left to Right do
    for J := Top to Bottom do
      if OSWGeometry.IsInRange(I, 0, TerrainWidth + Border * 2) and OSWGeometry.IsInRange(J, 0, TerrainHeight + Border * 2) and
        (Sqr(I - X - Border - TerrainWidth div 2) + Sqr(J + Z - Border - TerrainHeight div 2) <= Sqr(Radius)) then
        PlacementAllowed[I, J] := Value;
end;
{ @end $7272C4 }

{ @routine $727504 TXMapGenerator_ModifyCastleTerrain }
procedure TXMapGenerator.ModifyCastleTerrain;
var
  X, Y, BorderSize, MapWidth, MapHeight, DX, DY, I, GridY: Integer;
  TargetHeight, Height, GroundHeight, SmoothRadius, PlateauRadius, DeltaHeight: Single;
  LastName: AnsiString;
  Block: TXCastleBlock;
begin
  TLog('Smoothing castle terrain');
  if TXWallConstructor(TXProject(FProject).WallConstructor).CurrentCastle <> nil then
  begin
    MapWidth := GetTerrain.Width;
    MapHeight := GetTerrain.Height;
    if UseBorders then BorderSize := Math.Floor(TXTerrainBorders(GetTerrain.Borders).BorderSize)
    else BorderSize := 0;
    LastName := '';
    Block := nil;
    with TXWallConstructor(TXProject(FProject).WallConstructor) do
      for I := 0 to CurrentCastle.FMainWallBlocks.Count - 1 do
        if CurrentCastle.GetMainWallBlock(I).FBlockType = btWall then
        begin
          if LastName <> CurrentCastle.GetMainWallBlock(I).FName then
          begin
            Block := Self.Castles.SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockByName(CurrentCastle.GetMainWallBlock(I).FName);
            if Block <> nil then LastName := Block.BlockName;
          end;
          if Block <> nil then
          begin
            Height := CurrentCastle.GetMainWallBlock(I).FPosition[1];
            GroundHeight := GetTerrain.RayCastIntersect(CurrentCastle.GetMainWallBlock(I).FPosition[0], -CurrentCastle.GetMainWallBlock(I).FPosition[2]);
            if (Height + Block.MinHeight > GroundHeight) or (Height + Block.MaxHeight < GroundHeight) then
            begin
              X := OSWGeometry.Round(CurrentCastle.GetMainWallBlock(I).FPosition[0]);
              Y := OSWGeometry.Round(CurrentCastle.GetMainWallBlock(I).FPosition[2]);
              X := X + MapWidth div 2;
              Y := -Y + MapHeight div 2;
              for DX := 0 to 0 do
                for DY := 0 to 0 do
                  if OSWGeometry.IsInRange(X + DX, 0, GetTerrain.Width) and
                    OSWGeometry.IsInRange(Y + DY, 0, GetTerrain.Height) then
                  begin
                  end;
            end;
          end;
        end
        else
        begin
          X := Math.Floor(CurrentCastle.GetMainWallBlock(I).FPosition[0] + MapWidth div 2);
          Y := Math.Floor(MapHeight div 2 - CurrentCastle.GetMainWallBlock(I).FPosition[2]);
          for DX := 0 to 1 do
            for DY := 0 to 1 do
              if OSWGeometry.IsInRange(X + DX, 0, GetTerrain.Width) and OSWGeometry.IsInRange(Y + DY, 0, GetTerrain.Height) then
                PlacementAllowed[BorderSize + X + DX, BorderSize + Y + DY] := False;
        end;
    with TXWallConstructor(TXProject(FProject).WallConstructor) do
      for I := 0 to CurrentCastle.FMainWallBlocks.Count - 1 do
        if CurrentCastle.GetMainWallBlock(I).FBlockType = btWall then
        begin
          if LastName <> CurrentCastle.GetMainWallBlock(I).FName then
          begin
            Block := Self.Castles.SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockByName(CurrentCastle.GetMainWallBlock(I).FName);
            if Block <> nil then LastName := Block.BlockName;
          end;
          if Block <> nil then
          begin
            Height := CurrentCastle.GetMainWallBlock(I).FPosition[1];
            GroundHeight := GetTerrain.RayCastIntersect(CurrentCastle.GetMainWallBlock(I).FPosition[0], -CurrentCastle.GetMainWallBlock(I).FPosition[2]);
            if (Height + Block.MinHeight > GroundHeight) or (Height + Block.MaxHeight < GroundHeight) then
            begin
              TargetHeight := OSWGeometry.MinFloat(OSWGeometry.MaxFloat(GroundHeight, Height + Block.MinHeight), Height + Block.MaxHeight);
              X := OSWGeometry.Round(CurrentCastle.GetMainWallBlock(I).FPosition[0]);
              Y := OSWGeometry.Round(CurrentCastle.GetMainWallBlock(I).FPosition[2]);
              X := X + MapWidth div 2;
              Y := -Y + MapHeight div 2;
              if OSWGeometry.IsInRange(X, 0, GetTerrain.Width) and OSWGeometry.IsInRange(Y, 0, GetTerrain.Height) then
              begin
                DeltaHeight := Abs(GetTerrain.TerrainData.GetHeightData(X, Y) - TargetHeight);
                SmoothRadius := DeltaHeight * Block.SmoothRadiusFactor;
                GetTerrain.TerrainData.SetHeightData(X, Y, TargetHeight);
                with CurrentCastle.GetMainWallBlock(I) do
                begin
                  PlateauRadius := DeltaHeight * Block.PlateauRadiusFactor;
                  SetHeightInRadius(FPosition[0], FPosition[2], PlateauRadius, FPosition[1]);
                end;
                X := OSWGeometry.Round(CurrentCastle.GetMainWallBlock(I).FPosition[0]);
                Y := OSWGeometry.Round(CurrentCastle.GetMainWallBlock(I).FPosition[2]);
                SmoothTerrain(X, Y, Block.SmoothPasses, SmoothRadius);
              end;
            end;
          end;
        end;
    for I := 0 to High(Hills) - 1 do
      for GridY := 0 to High(Hills[0]) - 1 do
        Hills[I, GridY] := 3.4e38;
    with TXWallConstructor(TXProject(FProject).WallConstructor) do
      for I := 0 to CurrentCastle.FMainWallBlocks.Count - 1 do
        if CurrentCastle.GetMainWallBlock(I).FBlockType = btWall then
        begin
          if LastName <> CurrentCastle.GetMainWallBlock(I).FName then
          begin
            Block := Self.Castles.SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockByName(CurrentCastle.GetMainWallBlock(I).FName);
            if Block <> nil then LastName := Block.BlockName;
          end;
          if Block <> nil then
          begin
            X := OSWGeometry.Round(CurrentCastle.GetMainWallBlock(I).FPosition[0]);
            Y := OSWGeometry.Round(CurrentCastle.GetMainWallBlock(I).FPosition[2]);
            X := X + MapWidth div 2;
            Y := -Y + MapHeight div 2;
            if OSWGeometry.IsInRange(X, 0, GetTerrain.Width) and OSWGeometry.IsInRange(Y, 0, GetTerrain.Height) then
              with CurrentCastle.GetMainWallBlock(I) do
                SetWallHeightInRadius(OSWGeometry.Round(FPosition[0]), OSWGeometry.Round(FPosition[2]), Block.PlateauRadius, FPosition[1]);
          end;
        end;
    with TXWallConstructor(TXProject(FProject).WallConstructor) do
    begin
      for I := 0 to CurrentCastle.FMainWallBlocks.Count - 1 do
        if CurrentCastle.GetMainWallBlock(I).FBlockType = btWall then
        begin
          if LastName <> CurrentCastle.GetMainWallBlock(I).FName then
          begin
            Block := Self.Castles.SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockByName(CurrentCastle.GetMainWallBlock(I).FName);
            if Block <> nil then LastName := Block.BlockName;
          end;
          if Block <> nil then
          begin
            X := OSWGeometry.Round(CurrentCastle.GetMainWallBlock(I).FPosition[0]);
            Y := OSWGeometry.Round(CurrentCastle.GetMainWallBlock(I).FPosition[2]);
            X := X + MapWidth div 2;
            Y := Y + MapHeight div 2;
            if OSWGeometry.IsInRange(X, 0, GetTerrain.Width) and OSWGeometry.IsInRange(Y, 0, GetTerrain.Height) then
              with CurrentCastle.GetMainWallBlock(I) do
                SetSmoothInRadius(FPosition[0], FPosition[2], Block.FinalSmoothMinRadius, False);
          end;
        end;
      for I := 0 to CurrentCastle.FMainWallBlocks.Count - 1 do
        if CurrentCastle.GetMainWallBlock(I).FBlockType = btWall then
        begin
          if LastName <> CurrentCastle.GetMainWallBlock(I).FName then
          begin
            Block := Self.Castles.SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockByName(CurrentCastle.GetMainWallBlock(I).FName);
            if Block <> nil then LastName := Block.BlockName;
          end;
          if Block <> nil then
          begin
            X := OSWGeometry.Round(CurrentCastle.GetMainWallBlock(I).FPosition[0]);
            Y := OSWGeometry.Round(CurrentCastle.GetMainWallBlock(I).FPosition[2]);
            if OSWGeometry.IsInRange(X, -MapWidth div 2, MapWidth div 2) and OSWGeometry.IsInRange(Y, -MapHeight div 2, MapHeight div 2) then
              with CurrentCastle.GetMainWallBlock(I) do
                SmoothTerrain(X, Y, Block.FinalSmoothPasses, Block.FinalSmoothMaxRadius);
          end;
        end;
    end;
    with TXWallConstructor(TXProject(FProject).WallConstructor) do
      for I := 0 to CurrentCastle.FMainWallBlocks.Count - 1 do
        if CurrentCastle.GetMainWallBlock(I).FBlockType <> btWall then
        begin
          if LastName <> CurrentCastle.GetMainWallBlock(I).FName then
          begin
            Block := Self.Castles.SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockByName(CurrentCastle.GetMainWallBlock(I).FName);
            if Block <> nil then LastName := Block.BlockName;
          end;
          if Block <> nil then
          begin
            SetHeightInRadius(CurrentCastle.GetMainWallBlock(I).FPosition[0], CurrentCastle.GetMainWallBlock(I).FPosition[2],
              Block.PlateauRadius, CurrentCastle.GetMainWallBlock(I).FPosition[1]);
            SetSmoothInRadius(CurrentCastle.GetMainWallBlock(I).FPosition[0],
              CurrentCastle.GetMainWallBlock(I).FPosition[2], Block.SmoothRadius, True);
          end;
        end;
    with TXWallConstructor(TXProject(FProject).WallConstructor) do
      for I := 0 to CurrentCastle.FMainWallBlocks.Count - 1 do
        if CurrentCastle.GetMainWallBlock(I).FBlockType <> btWall then
        begin
          if LastName <> CurrentCastle.GetMainWallBlock(I).FName then
          begin
            Block := Self.Castles.SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockByName(CurrentCastle.GetMainWallBlock(I).FName);
            if Block <> nil then LastName := Block.BlockName;
          end;
          if Block <> nil then
          begin
            X := OSWGeometry.Round(CurrentCastle.GetMainWallBlock(I).FPosition[0]);
            Y := OSWGeometry.Round(CurrentCastle.GetMainWallBlock(I).FPosition[2]);
            SmoothTerrain(X, Y, Block.SmoothPasses, Block.SmoothRadius);
          end;
        end;
  end;
end;
{ @end $727504 }

{ @routine $7281AC TXMapGenerator_LoadData }
procedure TXMapGenerator.LoadData;
begin
  Castles.LoadFromFile(GlobalParams.CastlesFileName);
end;
{ @end $7281AC }

procedure TXMapGenerator.RenderPatternMap(var RCI: TRenderContextInfo);
const
  HalfCellWidth = 1 / 4;
var
  Source: TBlendFunction;
  Destination: TDstBlendFunction;
  CullFaceEnabled, LightingEnabled, Texture2D, Blend: Boolean;
  Projection, ModelView: TMatrix4f;
  VisibleQuad, CulledQuad, Quad: TQuad;
  MinX, MaxX, MinY, MaxY: Single;
  First, Last: TCellPoint;
  VertexPosition: TAffineVector;
  SavedColor: TVector;
  I, J: Integer;
begin
  with TXProject(FProject).RenderTree.FWorldViewer do
  begin
    glGetFloatv($BA7, @Projection);
    glGetFloatv($BA6, @ModelView);
    CullFaceEnabled := stCullFace in RCI.States.EnabledStates;
    LightingEnabled := stLighting in RCI.States.EnabledStates;
    Texture2D := stTexture2D in RCI.States.EnabledStates;
    Source := RCI.States.BlendSourceAlpha;
    Destination := RCI.States.BlendDestinationAlpha;
    Blend := stBlend in RCI.States.EnabledStates;
    glGetFloatv($B00, @SavedColor);
    RCI.States.Disable(stCullFace);
    RCI.States.Disable(stLighting);
    RCI.States.Disable(stTexture2D);
    RCI.States.SetBlendFunc(bfOne, bfOne);
    RCI.States.Enable(stBlend);
    glColor4f(FWorldViewerCollisionColor[0], FWorldViewerCollisionColor[1],
      FWorldViewerCollisionColor[2], FWorldViewerCollisionColor[3]);
    for I := 0 to FWorld.Width - 1 do
      for J := 0 to FWorld.Height - 1 do
        if ((FWorld.Cells[J, I].Priority <> 1) and (FWorld.Cells[J, I].Count > 0)) or
          (FWorld.Cells[J, I].Priority > 1) then
        begin
          glBegin(5);
          VertexPosition := FWorld.WorldToPosition(J, I);
          VertexPosition[0] := VertexPosition[0] - HalfCellWidth;
          VertexPosition[2] := VertexPosition[2] - HalfCellWidth;
          VertexPosition[1] := FTerrain.RayCastIntersect(VertexPosition[0], VertexPosition[2]);
          glVertex3f(VertexPosition[0], VertexPosition[1] + FWorldViewerCollisionOffset, VertexPosition[2]);
          VertexPosition := FWorld.WorldToPosition(J + 1, I);
          VertexPosition[0] := VertexPosition[0] - HalfCellWidth;
          VertexPosition[2] := VertexPosition[2] - HalfCellWidth;
          VertexPosition[1] := FTerrain.RayCastIntersect(VertexPosition[0], VertexPosition[2]);
          glVertex3f(VertexPosition[0], VertexPosition[1] + FWorldViewerCollisionOffset, VertexPosition[2]);
          VertexPosition := FWorld.WorldToPosition(J, I + 1);
          VertexPosition[0] := VertexPosition[0] - HalfCellWidth;
          VertexPosition[2] := VertexPosition[2] - HalfCellWidth;
          VertexPosition[1] := FTerrain.RayCastIntersect(VertexPosition[0], VertexPosition[2]);
          glVertex3f(VertexPosition[0], VertexPosition[1] + FWorldViewerCollisionOffset, VertexPosition[2]);
          VertexPosition := FWorld.WorldToPosition(J + 1, I + 1);
          VertexPosition[0] := VertexPosition[0] - HalfCellWidth;
          VertexPosition[2] := VertexPosition[2] - HalfCellWidth;
          VertexPosition[1] := FTerrain.RayCastIntersect(VertexPosition[0], VertexPosition[2]);
          glVertex3f(VertexPosition[0], VertexPosition[1] + FWorldViewerCollisionOffset, VertexPosition[2]);
          glEnd;
        end;
    glColor4fv(@SavedColor);
    RCI.States.SetGLState(stBlend, Blend);
    RCI.States.SetBlendFunc(Source, Destination);
    RCI.States.SetGLState(stTexture2D, Texture2D);
    RCI.States.SetGLState(stLighting, LightingEnabled);
    RCI.States.SetGLState(stCullFace, CullFaceEnabled);
  end;
end;

{ @routine $7281BC TXMapGenerator_Random }
function TXMapGenerator.Random: Single;
const
  cInvTwoPow32: Double = 1.0 / 4294967296.0;
var
  NextSeed: Int64;
begin
  NextSeed := 64525 * Seed + 1013904223;
  if NextSeed >= 0 then
    Seed := NextSeed and $FFFFFFFF
  else
    Seed := NextSeed mod 4294967296;
  Result := Seed * cInvTwoPow32;
end;
{ @end $7281BC }

{ @routine $728200 TXMapGenerator_RandomIndex }
function TXMapGenerator.Random(Count: Integer): Integer; // @identity RandomIndex
begin
  Result := OSWGeometry.Trunc(Random * Count);
end;
{ @end $728200 }

{ @routine $728228 TXMapGenerator_FRandom }
function TXMapGenerator.FRandom(Span: Single): Single;
begin
  Result := Random(OSWGeometry.Round(2000 * Span)) / 1000 - Span;
end;
{ @end $728228 }

// @unit-initialization $7282A4
// @unit-finalization $728274
initialization
finalization
end.
