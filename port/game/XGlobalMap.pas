unit XGlobalMap;
{$I oc3.inc}

{ The global map generator settings (unit XGlobalMap). Translated from this repository's decomp/ recovery and checked
  against the game binary (constructor 0x71A0C8, profile loader 0x71A72C: keys, defaults and field offsets).
  The game links only the settings part of the generator: no generation routine and no destructor (the instance
  is released with TObject.Destroy, its lists are not freed, as in the original). }

interface

uses Classes, Graphics, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, OSWSerializer, XTileSmooth, XTown,
  XGlobalCover, XTrackNode;

type
  { game VMT 0x7183E0 }
  TXTileMapSchemesList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                                       { 0x719E20 }
  end;

  { game VMT 0x7184C8, size 0x10: Color = Red + Green * 256 + Blue * 65536 }
  TXRiverColor = class(TObject)
  public
    FMinWidth: Integer;                          { 04 }
    FMaxWidth: Integer;                          { 08 }
    FColor: Integer;                             { 0C }
    constructor Create;                                                 { 0x719E4C }
    procedure Sub_00719E94(Node: TOSWParserStruct);                     { read MinWidth, MaxWidth, Color }
  end;

  { game VMT 0x718524 }
  TXRiverColorList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                                       { 0x719F6C }
    function Sub_00719F98: TXRiverColor;                                { add a new colour }
    procedure Sub_00719FB8(Node: TOSWParserStruct);                     { read all colours }
  end;

  { game VMT 0x718604 }
  TXColorPatternsList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                                       { 0x71A008 }
  end;

  { game VMT 0x7186E4, size 0x20 }
  TXTileChallengeList = class(TPersistentObjectList)
  public
    FProject: TObject;                           { 1C }
    constructor Create; override;                                       { 0x71A034 }
    destructor Destroy; override;                                       { 0x71A070 }
  published
    property Project: TObject read FProject write FProject;
  end;

  { game VMT 0x7187E8 }
  TXBridgeInfoList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                                       { 0x71A09C }
  end;

  { game VMT 0x718B50, size 0x1B4 }
  TXGlobalMapGenerator = class(TObject)
  public
    FProject: TObject;                           { 04 TXProject }
    FTileCoverFileName: String;                  { 08 }
    FHeightDataFileName: String;                 { 0C }
    FSurfaceFileName: String;                    { 10 }
    FDepthDataFileName: String;                  { 14 }
    FTileSmoothListFileName: String;             { 18 }
    FTownTypesFileName: String;                  { 1C }
    FFractionsFileName: String;                  { 20 }
    FGlobalCoverFileName: String;                { 24 }
    FDecalPositionsFileName: String;             { 28 }
    FUnpreparedRiversFileName: String;           { 2C }
    FRiverMapFileName: String;                   { 30 }
    FForestPatternsFileName: String;             { 34 }
    FForestMapFileName: String;                  { 38 }
    FTileChallengeFileName: String;              { 3C }
    FForestTileChallengeFileName: String;        { 40 }
    FRiverKeyPointsFileName: String;             { 44 }
    FOutputDataFileName: String;                 { 48 }
    FMinHeight: Single;                          { 4C }
    FMaxHeight: Single;                          { 50 }
    FMaxDepth: Single;                           { 54 }
    FMapWidth: Integer;                          { 58 }
    FMapHeight: Integer;                         { 5C }
    FSharpFactor: Single;                        { 60 }
    FSmoothPasses: Integer;                      { 64 }
    FTileSmoothPasses: Integer;                  { 68 }
    FTownFailCount: Integer;                     { 6C }
    FTownPlayerName: String;                     { 70 }
    FTownPlayerRace: String;                     { 74 }
    FForestPlayerName: String;                   { 78 }
    FForestPlayerRace: String;                   { 7C }
    FBridgePlayerName: String;                   { 80 }
    FBridgePlayerRace: String;                   { 84 }
    FTownRoadName: String;                       { 88 }
    FVillageRoadName: String;                    { 8C }
    FIsAddWater: Boolean;                        { 90 }
    FIsGenerateTerrain: Boolean;                 { 91 }
    FIsAddPatterns: Boolean;                     { 92 }
    FIsAddTowns: Boolean;                        { 93 }
    FIsAddRoads: Boolean;                        { 94 }
    FIsAddRivers: Boolean;                       { 95 }
    FIsResetHeightField: Boolean;                { 96 }
    FIsAddForest: Boolean;                       { 97 }
    FNoIntersect: Boolean;                       { 98 }
    FUpdateTerrain: Boolean;                     { 99 }
    FLoadRivers: Boolean;                        { 9A }
    FGetRiverPoints: Boolean;                    { 9B }
    FRoadFactor: Single;                         { 9C }
    FWaterBlocks: Integer;                       { A0 }
    FWaterOffset: Single;                        { A4 }
    FWaterSmoothPasses: Integer;                 { A8 }
    FWaterSmoothFactor: Single;                  { AC }
    FWaterSmoothRadius: Single;                  { B0 }
    FRiverPointsDistance: Single;                { B4 }
    FWaterCollisionTag: Integer;                 { B8 }
    FRiverMinPlateauRadius: Single;              { BC }
    FRiverPlateauFactor: Single;                 { C0 }
    FRiverDepthFactor: Single;                   { C4 }
    FRiverSmRadiusFactor: Single;                { C8 }
    FRiverSmPassesFactor: Single;                { CC }
    FTileChallengeFactor: Single;                { D0 }
    FFieldsRedColor: Integer;                    { D4 }
    FTownSmoothRadiusFactor: Single;             { D8 }
    FTownSmoothFactor: Single;                   { DC }
    FTownSmoothPasses: Integer;                  { E0 }
    FStraightRoadDistance: Single;               { E4 }
    FMinBridgeDistance: Single;                  { E8 }
    FRoadFailCount: Integer;                     { EC }
    FBridgeCollapseDist: Single;                 { F0 }
    FMinBridgeAngle: Single;                     { F4 }
    FRiverDecalCurve: Single;                    { F8 }
    FRoadWaterFactor: Single;                    { FC }
    FRoadTerrainMaxAngle: Single;                { 100 }
    FRandKey: Int64;                             { 108 }
    FHeightMap: array of array of Single;        { 110 }
    FTileMap: TXTileMap;                         { 114 }
    FDepthMap: array of array of Single;         { 118 }
    FWaterMask: array of array of Boolean;       { 11C }
    FVectorMap: array of array of TAffineVector; { 120 }
    FRoadMask: array of array of Boolean;        { 124 }
    FIndexMap: array of array of Integer;        { 128 }
    FTownMask: array of array of Boolean;        { 12C }
    FTileMapSchemes: TXTileMapSchemesList;       { 130 }
    FTileSmoothList: TXTileSmoothList;           { 134 }
    FTownTypes: TXTownTypeCollection;            { 138 }
    FFractions: TXFractionList;                  { 13C }
    FAllTowns: TXTownList;                       { 140 }
    FGlobalCover: TXGlobalTileList;              { 144 }
    FTownTrackNodes: TXTrackNodeList;            { 148 }
    FForestPlayer: TObject;                      { 14C }
    FBridgePlayer: TObject;                      { 150 }
    FConnectedIndices: TIntegerList;             { 154 }
    FUnconnectedIndices: TIntegerList;           { 158 }
    FTownPositionsList: TAffineVectorList;       { 15C }
    FRiverPositionsList: TAffineVectorList;      { 160 }
    FTmpList: TPersistentObjectList;             { 164 }
    FRiverColor: Integer;                        { 168 }
    FEndRiverColor: Integer;                     { 16C }
    FBgColor: Integer;                           { 170 }
    FUnrecognizedColor: Integer;                 { 174 }
    FRiverColors: TXRiverColorList;              { 178 }
    FRiverKeyPoints: TXRiverKeyPointsList;       { 17C }
    FBridgeInfoList: TXBridgeInfoList;           { 180 }
    FLastBridgeIndex: Integer;                   { 184 }
    FLastDecalIndex: Integer;                    { 188 }
    FWaterMinY: Single;                          { 18C }
    FWaterMaxY: Single;                          { 190 }
    FRiverDecalFirstInd: Integer;                { 194 }
    FRiverDecalLastInd: Integer;                 { 198 }
    FForestPatterns: TXColorPatternsList;        { 19C }
    FTileChallengeList: TXTileChallengeList;     { 1A0 }
    FForestTileChallengeList: TXTileChallengeList; { 1A4 }
    FBitMap: TBitmap;                            { 1A8 }
    FForestMask: array of array of Boolean;      { 1AC }
    FSurfaceMap: array of array of Single;       { 1B0 }
  public
    constructor Create;                                                 { 0x71A0C8 }
    procedure SetProject(AProject: TObject);                           { 0x71A64C }
    function GetTerrain: TObject;                                       { 0x71A6AC TXTerrain }
    function GetDecalSetManager: TObject;                               { 0x71A6C0 TXDecalSetManager }
    procedure Sub_0071A6CC(const AFileName: AnsiString);                { load the settings file }
    procedure Sub_0071A72C(Stream: TStream);                            { load the settings }
    function Sub_0071B8DC(X, Y: Integer): Integer;                      { index map value or -1 }
    property Field108: Int64 read FRandKey write FRandKey;
  end;

implementation

uses SysUtils, OC3Random, OSWGeometry, OSWApplicationFileIO, XProject, XMap, XWorld, XDecalSet;

{ list destructors: Clean (VMT slot $4C), then inherited }

{ 0x719E20 }
destructor TXTileMapSchemesList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ 0x719F6C }
destructor TXRiverColorList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ 0x71A008 }
destructor TXColorPatternsList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ 0x71A070 }
destructor TXTileChallengeList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ 0x71A09C }
destructor TXBridgeInfoList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ TXRiverColor }

{ 0x719E4C }
constructor TXRiverColor.Create;
begin
  inherited Create;
  FMinWidth := -1;
  FMaxWidth := -1;
  FColor := 0;
end;

{ 0x719E94 }
procedure TXRiverColor.Sub_00719E94(Node: TOSWParserStruct);
var
  R, G, B: Integer;
begin
  if Node = nil then Exit;
  FMinWidth := Node.Sub_00896A8C('MinWidth', FMinWidth);
  FMaxWidth := Node.Sub_00896A8C('MaxWidth', FMaxWidth);
  R := Node.Sub_00896A8C('Color.Red', 0);
  G := Node.Sub_00896A8C('Color.Green', 0);
  B := Node.Sub_00896A8C('Color.Blue', 0);
  FColor := R + (G shl 8) + (B shl 16);
end;

{ TXRiverColorList }

{ 0x719F98 }
function TXRiverColorList.Sub_00719F98: TXRiverColor;
begin
  Result := TXRiverColor.Create;
  Sub_0089DD90(Result);
end;

{ 0x719FB8 }
procedure TXRiverColorList.Sub_00719FB8(Node: TOSWParserStruct);
var
  I, N: Integer;
  C: TXRiverColor;
begin
  if Node = nil then Exit;
  Clean;
  N := Node.Sub_008959B0;
  for I := 0 to N - 1 do
  begin
    C := Sub_00719F98;
    C.Sub_00719E94(Node.Sub_00895D5C(I));
  end;
end;

{ TXTileChallengeList }

{ 0x71A034 }
constructor TXTileChallengeList.Create;
begin
  inherited Create;
  FProject := nil;
end;

{ TXGlobalMapGenerator }

{ 0x71A0C8 }
constructor TXGlobalMapGenerator.Create;
begin
  inherited Create;
  FProject := nil;
  FTileCoverFileName := '';
  FHeightDataFileName := '';
  FSurfaceFileName := '';
  FDepthDataFileName := '';
  FTileSmoothListFileName := '';
  FTownTypesFileName := '';
  FFractionsFileName := '';
  FGlobalCoverFileName := '';
  FDecalPositionsFileName := '';
  FUnpreparedRiversFileName := '';
  FRiverMapFileName := '';
  FForestPatternsFileName := '';
  FForestMapFileName := '';
  FTileChallengeFileName := '';
  FForestTileChallengeFileName := '';
  FRiverKeyPointsFileName := '';
  FOutputDataFileName := '';
  FMinHeight := 0;
  FMaxHeight := 0;
  FMaxDepth := 0;
  FMapWidth := 512;
  FMapHeight := 512;
  FSharpFactor := 0;
  FSmoothPasses := 0;
  FTileSmoothPasses := 0;
  FTownFailCount := 0;
  FTownPlayerName := '';
  FTownPlayerRace := '';
  FForestPlayerName := '';
  FForestPlayerRace := '';
  FBridgePlayerName := '';
  FBridgePlayerRace := '';
  FTownRoadName := '';
  FVillageRoadName := '';
  FIsAddWater := False;
  FIsGenerateTerrain := True;
  FIsAddPatterns := True;
  FIsAddTowns := True;
  FIsAddRoads := True;
  FIsAddRivers := True;
  FIsResetHeightField := True;
  FIsAddForest := True;
  FNoIntersect := False;
  FUpdateTerrain := True;
  FLoadRivers := False;
  FGetRiverPoints := False;
  PLongWord(@FRoadFactor)^ := $7F7FC99E;             { 3.4e38 }
  FWaterBlocks := 1;
  FWaterOffset := 0;
  FWaterSmoothPasses := 0;
  FWaterSmoothFactor := 0;
  FWaterSmoothRadius := 0;
  PLongWord(@FRiverPointsDistance)^ := $7F7FC99E;
  FWaterCollisionTag := 0;
  FRiverMinPlateauRadius := 0;
  FRiverPlateauFactor := 0;
  FRiverDepthFactor := 0;
  FRiverSmRadiusFactor := 0;
  FRiverSmPassesFactor := 0;
  FTileChallengeFactor := 0;
  FFieldsRedColor := 0;
  FTownSmoothRadiusFactor := 0;
  FTownSmoothFactor := 0;
  FTownSmoothPasses := 0;
  FStraightRoadDistance := 0;
  PLongWord(@FMinBridgeDistance)^ := $7F7FC99E;
  FRoadFailCount := 0;
  FBridgeCollapseDist := 0;
  FMinBridgeAngle := 0;
  PLongWord(@FRiverDecalCurve)^ := $7F7FC99E;
  FRoadWaterFactor := 0;
  FRoadTerrainMaxAngle := 90;
  FRandKey := Random(MaxInt);
  SetLength(FHeightMap, FMapWidth + 1, FMapHeight + 1);
  SetLength(FTileMap, FMapWidth + 1, FMapHeight + 1);
  SetLength(FDepthMap, FMapWidth, FMapHeight);
  SetLength(FWaterMask, FMapWidth, FMapHeight);
  SetLength(FVectorMap, FMapWidth, FMapHeight);
  SetLength(FRoadMask, FMapWidth, FMapHeight);
  SetLength(FIndexMap, FMapWidth, FMapHeight);
  SetLength(FTownMask, FMapWidth, FMapHeight);
  SetLength(FForestMask, FMapWidth, FMapHeight);
  SetLength(FSurfaceMap, FMapWidth + 1, FMapHeight + 1);
  FTileMapSchemes := TXTileMapSchemesList.Create;
  FTileSmoothList := TXTileSmoothList.Create;
  FTownTypes := TXTownTypeCollection.Create;
  FFractions := TXFractionList.Create;
  FAllTowns := TXTownList.Create;
  FGlobalCover := TXGlobalTileList.Create;
  FForestPlayer := nil;
  FBridgePlayer := nil;
  FConnectedIndices := TIntegerList.Create;
  FUnconnectedIndices := TIntegerList.Create;
  FTownPositionsList := TAffineVectorList.Create;
  FRiverPositionsList := TAffineVectorList.Create;
  FTmpList := TPersistentObjectList.Create;
  FRiverColor := 0;
  FEndRiverColor := 0;
  FBgColor := 0;
  FUnrecognizedColor := 0;
  FRiverColors := TXRiverColorList.Create;
  FRiverKeyPoints := TXRiverKeyPointsList.Create;
  FBridgeInfoList := TXBridgeInfoList.Create;
  FLastBridgeIndex := -1;
  FLastDecalIndex := -1;
  FWaterMinY := 0;
  FWaterMaxY := 0;
  FRiverDecalFirstInd := -1;
  FRiverDecalLastInd := -1;
  FForestPatterns := TXColorPatternsList.Create;
  FTileChallengeList := TXTileChallengeList.Create;
  FForestTileChallengeList := TXTileChallengeList.Create;
  FBitMap := TBitmap.Create;
end;

{ 0x71A64C }
procedure TXGlobalMapGenerator.SetProject(AProject: TObject);
var
  P: TXProject;
begin
  FProject := AProject;
  FTileSmoothList.FProject := AProject;
  FTownTypes.Project := AProject;
  FFractions.Project := AProject;
  FGlobalCover.Project := AProject;
  FTileChallengeList.FProject := AProject;
  FForestTileChallengeList.FProject := AProject;
  P := TXProject(FProject);
  P.FDecalSetManager.FGlobalMapGen := Self;
  FTownTrackNodes := P.FMap.FWorld.FTrackNodes.Sub_007E5FA8;
end;

{ 0x71A6AC }
function TXGlobalMapGenerator.GetTerrain: TObject;
begin
  if FProject <> nil then
  begin
    Result := TXProject(FProject).GetTerrain;
    Exit;
  end;
  Result := nil;
end;

{ 0x71A6C0 }
function TXGlobalMapGenerator.GetDecalSetManager: TObject;
begin
  Result := TXProject(FProject).FDecalSetManager;
end;

{ 0x71A6CC }
procedure TXGlobalMapGenerator.Sub_0071A6CC(const AFileName: AnsiString);
var
  L: TStream;
begin
  if not Sub_004C3618(AFileName) then Exit;
  L := nil;
  try
    L := Sub_004C32FC(AFileName, fmShareDenyWrite, False);
    Sub_0071A72C(L);
  finally
    L.Free;
  end;
end;

{ 0x71A72C }
procedure TXGlobalMapGenerator.Sub_0071A72C(Stream: TStream);
var
  Doc: TOSWParserEx;
  V: TOSWParserStruct;
  R, G, B: Integer;
begin
  if Stream = nil then Exit;
  Doc := TOSWParserEx.Create;
  Doc.Sub_0089917C(Stream);
  if Doc.Sub_0089909C > 0 then
  begin
    V := Doc.Sub_008990A4(0);
    FTileCoverFileName := V.Sub_00896BAC('TileCoverFileName', '');
    FHeightDataFileName := V.Sub_00896BAC('HeightDataFileName', '');
    FSurfaceFileName := V.Sub_00896BAC('SurfaceFileName', '');
    FDepthDataFileName := V.Sub_00896BAC('DepthDataFileName', '');
    FTileSmoothListFileName := V.Sub_00896BAC('TileSmoothListFileName', '');
    FTownTypesFileName := V.Sub_00896BAC('TownTypesFileName', '');
    FFractionsFileName := V.Sub_00896BAC('FractionsFileName', '');
    FGlobalCoverFileName := V.Sub_00896BAC('GlobalCoverFileName', '');
    FDecalPositionsFileName := V.Sub_00896BAC('DecalPositionsFileName', '');
    FUnpreparedRiversFileName := V.Sub_00896BAC('UnpreparedRiversFileName', '');
    FRiverMapFileName := V.Sub_00896BAC('RiverMapFileName', '');
    FForestPatternsFileName := V.Sub_00896BAC('ForestPatternsFileName', '');
    FForestMapFileName := V.Sub_00896BAC('ForestMapFileName', '');
    FTileChallengeFileName := V.Sub_00896BAC('TileChallengeFileName', '');
    FForestTileChallengeFileName := V.Sub_00896BAC('ForestTileChallengeFileName', '');
    FRiverKeyPointsFileName := V.Sub_00896BAC('RiverKeyPointsFileName', '');
    FOutputDataFileName := V.Sub_00896BAC('OutputDataFileName', '');
    FMinHeight := V.Sub_00896B1C('MinHeight', 0);
    FMaxHeight := V.Sub_00896B1C('MaxHeight', 0);
    FMaxDepth := V.Sub_00896B1C('MaxDepth', 0);
    FMapWidth := V.Sub_00896A8C('MapWidth', 0);
    FMapHeight := V.Sub_00896A8C('MapHeight', 0);
    FSharpFactor := V.Sub_00896B1C('SharpFactor', FSharpFactor);
    FSmoothPasses := V.Sub_00896A8C('SmoothPasses', FSmoothPasses);
    FTileSmoothPasses := V.Sub_00896A8C('TileSmoothPasses', FTileSmoothPasses);
    FTownFailCount := V.Sub_00896A8C('TownFailCount', FTownFailCount);
    FTownPlayerName := V.Sub_00896BAC('TownPlayerName', FTownPlayerName);
    FTownPlayerRace := V.Sub_00896BAC('TownPlayerRace', FTownPlayerRace);
    FForestPlayerName := V.Sub_00896BAC('ForestPlayerName', FForestPlayerName);
    FForestPlayerRace := V.Sub_00896BAC('ForestPlayerRace', FForestPlayerRace);
    FBridgePlayerName := V.Sub_00896BAC('BridgePlayerName', FBridgePlayerName);
    FBridgePlayerRace := V.Sub_00896BAC('BridgePlayerRace', FBridgePlayerRace);
    FTownRoadName := V.Sub_00896BAC('TownRoadName', FTownRoadName);
    FVillageRoadName := V.Sub_00896BAC('VillageRoadName', FVillageRoadName);
    FIsAddWater := V.Sub_008967B4('IsAddWater', FIsAddWater);
    FIsGenerateTerrain := V.Sub_008967B4('IsGenerateTerrain', FIsGenerateTerrain);
    FIsAddPatterns := V.Sub_008967B4('IsAddPatterns', FIsAddPatterns);
    FIsAddTowns := V.Sub_008967B4('IsAddTowns', FIsAddTowns);
    FIsAddRoads := V.Sub_008967B4('IsAddRoads', FIsAddRoads);
    FIsAddRivers := V.Sub_008967B4('IsAddRivers', FIsAddRivers);
    FIsResetHeightField := V.Sub_008967B4('IsResetHeightField', FIsResetHeightField);
    FIsAddForest := V.Sub_008967B4('IsAddForest', FIsAddForest);
    FNoIntersect := V.Sub_008967B4('NoIntersect', FNoIntersect);
    FUpdateTerrain := V.Sub_008967B4('UpdateTerrain', FUpdateTerrain);
    FLoadRivers := V.Sub_008967B4('LoadRivers', FLoadRivers);
    FGetRiverPoints := V.Sub_008967B4('GetRiverPoints', FGetRiverPoints);
    FRoadFactor := V.Sub_00896B1C('RoadFactor', FRoadFactor);
    FWaterBlocks := V.Sub_00896A8C('WaterBlocks', FWaterBlocks);
    FWaterOffset := V.Sub_00896B1C('WaterOffset', FWaterOffset);
    FWaterSmoothPasses := V.Sub_00896A8C('WaterSmoothPasses', FWaterSmoothPasses);
    FWaterSmoothFactor := V.Sub_00896B1C('WaterSmoothFactor', FWaterSmoothFactor);
    FWaterSmoothRadius := V.Sub_00896B1C('WaterSmoothRadius', FWaterSmoothRadius);
    FRiverPointsDistance := V.Sub_00896B1C('RiverPointsDistance', FRiverPointsDistance);
    FWaterCollisionTag := V.Sub_00896A8C('WaterCollisionTag', FWaterCollisionTag);
    FRiverMinPlateauRadius := V.Sub_00896B1C('RiverMinPlateauRadius', FRiverMinPlateauRadius);
    FRiverPlateauFactor := V.Sub_00896B1C('RiverPlateauFactor', FRiverPlateauFactor);
    FRiverDepthFactor := V.Sub_00896B1C('RiverDepthFactor', FRiverDepthFactor);
    FRiverSmRadiusFactor := V.Sub_00896B1C('RiverSmRadiusFactor', FRiverSmRadiusFactor);
    FRiverSmPassesFactor := V.Sub_00896B1C('RiverSmPassesFactor', FRiverSmPassesFactor);
    FTileChallengeFactor := V.Sub_00896B1C('TileChallengeFactor', FTileChallengeFactor);
    FFieldsRedColor := V.Sub_00896A8C('FieldsRedColor', FFieldsRedColor);
    FTownSmoothRadiusFactor := V.Sub_00896B1C('TownSmoothRadiusFactor', FTownSmoothRadiusFactor);
    FTownSmoothFactor := V.Sub_00896B1C('TownSmoothFactor', FTownSmoothFactor);
    FTownSmoothPasses := V.Sub_00896A8C('TownSmoothPasses', FTownSmoothPasses);
    FStraightRoadDistance := V.Sub_00896B1C('StraightRoadDistance', FStraightRoadDistance);
    FMinBridgeDistance := V.Sub_00896B1C('MinBridgeDistance', FMinBridgeDistance);
    FRoadFailCount := V.Sub_00896A8C('RoadFailCount', FRoadFailCount);
    FBridgeCollapseDist := V.Sub_00896B1C('BridgeCollapseDist', FBridgeCollapseDist);
    FMinBridgeAngle := V.Sub_00896B1C('MinBridgeAngle', FMinBridgeAngle);
    FRiverDecalCurve := V.Sub_00896B1C('RiverDecalCurve', FRiverDecalCurve);
    FRoadWaterFactor := V.Sub_00896B1C('RoadWaterFactor', FRoadWaterFactor);
    FRoadTerrainMaxAngle := V.Sub_00896B1C('RoadTerrainMaxAngle', FRoadTerrainMaxAngle);
    R := V.Sub_00896A8C('RiverColor.Red', 0);
    G := V.Sub_00896A8C('RiverColor.Green', 0);
    B := V.Sub_00896A8C('RiverColor.Blue', 0);
    FRiverColor := R + (G shl 8) + (B shl 16);
    R := V.Sub_00896A8C('EndRiverColor.Red', 0);
    G := V.Sub_00896A8C('EndRiverColor.Green', 0);
    B := V.Sub_00896A8C('EndRiverColor.Blue', 0);
    FEndRiverColor := R + (G shl 8) + (B shl 16);
    R := V.Sub_00896A8C('BgColor.Red', 0);
    G := V.Sub_00896A8C('BgColor.Green', 0);
    B := V.Sub_00896A8C('BgColor.Blue', 0);
    FBgColor := R + (G shl 8) + (B shl 16);
    R := V.Sub_00896A8C('UnrecognizedColor.Red', 0);
    G := V.Sub_00896A8C('UnrecognizedColor.Green', 0);
    B := V.Sub_00896A8C('UnrecognizedColor.Blue', 0);
    FUnrecognizedColor := R + (G shl 8) + (B shl 16);
    FRiverColors.Clean;
    V := V.Sub_008959F8('RiverColors');
    if V <> nil then
      FRiverColors.Sub_00719FB8(V);
  end;
  Doc.Free;
end;

{ 0x71B8DC }
function TXGlobalMapGenerator.Sub_0071B8DC(X, Y: Integer): Integer;
begin
  if Sub_004A6B30(X, 0, FMapWidth - 1) and Sub_004A6B30(Y, 0, FMapHeight - 1) then
    Result := FIndexMap[X][Y]
  else
    Result := -1;
end;

{ 0x71B988 / 0x71B958: the unit's init counter only }

end.
