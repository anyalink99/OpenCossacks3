unit XGlobalMap;

{ Source revision of GB0071A0C8 (game-template-bodies-117-20261123): TXGlobalMapGenerator.Create in the real unit
  XGlobalMap, with the unit's classes in their native order.

  The unit declares eighteen classes before the generator: nine item classes, each followed by its persistent object
  list. The game image links six of them (TXTileMapSchemesList VMT 0x7183E0, TXRiverColor 0x7184C8, TXRiverColorList
  0x718524, TXColorPatternsList 0x718604, TXTileChallengeList 0x7186E4, TXBridgeInfoList 0x7187E8); the linker of the
  game drops the other twelve, which no game routine uses. All eighteen, their order, parents, instance sizes and
  managed fields are evidenced by the RTTI and VMTs of the same unit in the Cossacks 3 editor (GOG editor.exe,
  SHA-256 6501a96b...2228, another build than the game; VMTs 0x87232C..0x872DE0 before TXGlobalMapGenerator
  0x873148) and in Real Warfare's editor.exe (sibling product of the same engine; VMTs 0x7CF6F4..0x7D01A8 before
  TXGlobalMapGenerator 0x7D0510), and their fields by the editors' item constructors and XML loaders (keys TileName,
  Freq, AngleStart, AngleEnd, MinHeight, MaxHeight, BaseTiles, AngleTiles, RGBStart, RGBEnd, HeightTileZones,
  MinWidth, MaxWidth, Color.Red/Green/Blue, Green, PatternLayers, BorderPatterns, OldTile, NewTile). With one
  anonymous number per class declaration, the classes are `.1`..`.18`, the generator `.19` and its dynamic-array
  fields `.20`..`.37` (inner level first, 0x71887C..0x718AE0), as in the game image (and in both editors').

  TXGlobalMapGenerator (VMT 0x718B50, size 0x1B4, parent TObject): field names from its 107 published properties
  (PropInfo field accessors); the ten grid fields at 0x110..0x12C, 0x1AC and 0x1B0 have no property (their names
  are descriptive only: they do not reach the image). The element of the grid at 0x120 is TAffineVector (the editor's
  generator fills it with the null vector); 0x114 is XTileSmooth.TXTileMap. Objects of units not declared here are
  typed as their nearest declarable ancestor (owner decision B2, 2026-12-02): the players (XPlayer.TXPlayer) as
  TObject. Default alignment 8: RandKey (Int64) sits at 0x108, after the pad 0x104..0x107. Published properties
  and methods other than the constructor are outside this description (accessors 0x71A64C SetProject, 0x71A6AC
  GetTerrain, 0x71A6C0 GetDecalSetManager are installed elsewhere). }

interface

uses Classes, Graphics, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, XPatternFreqs, XTileSmooth, XTown,
  XGlobalCover, XTrackNode;

type
  { editor 0x7CF6F4, size 0x10 (dropped by the game's linker) }
  TXBaseTileItem = class(TObject)
  private
    FTileName: String;                        { 04 }
    FTileIndex: Integer;                      { 08, -1 after Create }
    FFreq: Single;                            { 0C }
  end;

  TXBaseTilesList = class(TPersistentObjectList);

  { editor 0x7CF83C, size 0x18 (dropped by the game's linker) }
  TXAngleTileItem = class(TObject)
  private
    FAngleStart: Single;                      { 04 }
    FAngleEnd: Single;                        { 08 }
    FTileName: String;                        { 0C }
    FTileIndex: Integer;                      { 10, -1 after Create }
    FFreq: Single;                            { 14 }
  end;

  TXAngleTilesList = class(TPersistentObjectList);

  { editor 0x7CF98C, size 0x14 (dropped by the game's linker) }
  TXHeightZoneItem = class(TObject)
  private
    FMinHeight: Single;                       { 04 }
    FMaxHeight: Single;                       { 08 }
    FBaseTiles: TXBaseTilesList;              { 0C }
    FAngleTiles: TXAngleTilesList;            { 10 }
  end;

  TXHeightZoneTilesList = class(TPersistentObjectList);

  { editor 0x7CFAD4, size 0x20 (dropped by the game's linker): RGBStart and RGBEnd as three Integers each }
  TXTileMapScheme = class(TObject)
  private
    FStartRed: Integer;                       { 04 }
    FStartGreen: Integer;                     { 08 }
    FStartBlue: Integer;                      { 0C }
    FEndRed: Integer;                         { 10, 255 after Create }
    FEndGreen: Integer;                       { 14, 255 after Create }
    FEndBlue: Integer;                        { 18, 255 after Create }
    FHeightTileZones: TXHeightZoneTilesList;  { 1C }
  end;

  { game VMT 0x7183E0 }
  TXTileMapSchemesList = class(TPersistentObjectList);

  { game VMT 0x7184C8, size 0x10: MinWidth, MaxWidth, Color = Red + Green * 256 + Blue * 65536 }
  TXRiverColor = class(TObject)
  private
    FMinWidth: Integer;                       { 04 }
    FMaxWidth: Integer;                       { 08 }
    FColor: Integer;                          { 0C }
  end;

  { game VMT 0x718524 }
  TXRiverColorList = class(TPersistentObjectList);

  { editor 0x7CFD54, size 0x08 (dropped by the game's linker) }
  TXPatternLayer = class(TObject)
  private
    FFreqs: TXPatternFreqs;                   { 04 }
  end;

  TXPatternLayersList = class(TPersistentObjectList);

  { editor 0x7CFE90, size 0x10 (dropped by the game's linker) }
  TXColorPatternsItem = class(TObject)
  private
    FGreen: Integer;                          { 04 }
    FPatternLayers: TXPatternLayersList;      { 08 }
    FBorderPatterns: TXPatternFreqs;          { 0C }
  end;

  { game VMT 0x718604 }
  TXColorPatternsList = class(TPersistentObjectList);

  { editor 0x7CFFD0, size 0x1C (dropped by the game's linker): the old and the new tile, each a name, a dword and an
    index (-1 after Create) }
  TXTileChallenge = class(TObject)
  private
    FOldTile: String;                         { 04 }
    FOldTileData: Integer;                    { 08 }
    FOldTileIndex: Integer;                   { 0C }
    FNewTile: String;                         { 10 }
    FNewTileData: Integer;                    { 14 }
    FNewTileIndex: Integer;                   { 18 }
  end;

  { game VMT 0x7186E4, size 0x20; its constructor 0x71A034 is the dep_<VA> boundary dep_0071A034 }
  TXTileChallengeList = class(TPersistentObjectList)
  private
    FProject: TObject;
  public
    constructor dep_0071A034;                 { Create }
  published
    property Project: TObject read FProject write FProject;
  end;

  { editor 0x7D014C, size 0x2C (dropped by the game's linker) }
  TXBridgeInfo = class(TObject)
  private
    FPosition: TAffineVector;                 { 04 }
    FDirection: TAffineVector;                { 10 }
    FDecalIndex: Integer;                     { 1C }
    FUsed: Boolean;                           { 20 }
    FFirstIndex: Integer;                     { 24, -1 after Create }
    FLastIndex: Integer;                      { 28, -1 after Create }
  end;

  { game VMT 0x7187E8 }
  TXBridgeInfoList = class(TPersistentObjectList);

  { game VMT 0x718B50, size 0x1B4 }
  TXGlobalMapGenerator = class(TObject)
  private
    FProject: TObject;                        { 04 }
    FTileCoverFileName: String;               { 08 }
    FHeightDataFileName: String;              { 0C }
    FSurfaceFileName: String;                 { 10 }
    FDepthDataFileName: String;               { 14 }
    FTileSmoothListFileName: String;          { 18 }
    FTownTypesFileName: String;               { 1C }
    FFractionsFileName: String;               { 20 }
    FGlobalCoverFileName: String;             { 24 }
    FDecalPositionsFileName: String;          { 28 }
    FUnpreparedRiversFileName: String;        { 2C }
    FRiverMapFileName: String;                { 30 }
    FForestPatternsFileName: String;          { 34 }
    FForestMapFileName: String;               { 38 }
    FTileChallengeFileName: String;           { 3C }
    FForestTileChallengeFileName: String;     { 40 }
    FRiverKeyPointsFileName: String;          { 44 }
    FOutputDataFileName: String;              { 48 }
    FMinHeight: Single;                       { 4C }
    FMaxHeight: Single;                       { 50 }
    FMaxDepth: Single;                        { 54 }
    FMapWidth: Integer;                       { 58 }
    FMapHeight: Integer;                      { 5C }
    FSharpFactor: Single;                     { 60 }
    FSmoothPasses: Integer;                   { 64 }
    FTileSmoothPasses: Integer;               { 68 }
    FTownFailCount: Integer;                  { 6C }
    FTownPlayerName: String;                  { 70 }
    FTownPlayerRace: String;                  { 74 }
    FForestPlayerName: String;                { 78 }
    FForestPlayerRace: String;                { 7C }
    FBridgePlayerName: String;                { 80 }
    FBridgePlayerRace: String;                { 84 }
    FTownRoadName: String;                    { 88 }
    FVillageRoadName: String;                 { 8C }
    FIsAddWater: Boolean;                     { 90 }
    FIsGenerateTerrain: Boolean;              { 91 }
    FIsAddPatterns: Boolean;                  { 92 }
    FIsAddTowns: Boolean;                     { 93 }
    FIsAddRoads: Boolean;                     { 94 }
    FIsAddRivers: Boolean;                    { 95 }
    FIsResetHeightField: Boolean;             { 96 }
    FIsAddForest: Boolean;                    { 97 }
    FNoIntersect: Boolean;                    { 98 }
    FUpdateTerrain: Boolean;                  { 99 }
    FLoadRivers: Boolean;                     { 9A }
    FGetRiverPoints: Boolean;                 { 9B }
    FRoadFactor: Single;                      { 9C }
    FWaterBlocks: Integer;                    { A0 }
    FWaterOffset: Single;                     { A4 }
    FWaterSmoothPasses: Integer;              { A8 }
    FWaterSmoothFactor: Single;               { AC }
    FWaterSmoothRadius: Single;               { B0 }
    FRiverPointsDistance: Single;             { B4 }
    FWaterCollisionTag: Integer;              { B8 }
    FRiverMinPlateauRadius: Single;           { BC }
    FRiverPlateauFactor: Single;              { C0 }
    FRiverDepthFactor: Single;                { C4 }
    FRiverSmRadiusFactor: Single;             { C8 }
    FRiverSmPassesFactor: Single;             { CC }
    FTileChallengeFactor: Single;             { D0 }
    FFieldsRedColor: Integer;                 { D4 }
    FTownSmoothRadiusFactor: Single;          { D8 }
    FTownSmoothFactor: Single;                { DC }
    FTownSmoothPasses: Integer;               { E0 }
    FStraightRoadDistance: Single;            { E4 }
    FMinBridgeDistance: Single;               { E8 }
    FRoadFailCount: Integer;                  { EC }
    FBridgeCollapseDist: Single;              { F0 }
    FMinBridgeAngle: Single;                  { F4 }
    FRiverDecalCurve: Single;                 { F8 }
    FRoadWaterFactor: Single;                 { FC }
    FRoadTerrainMaxAngle: Single;             { 100 }
    FRandKey: Int64;                          { 108 }
    FHeightMap: array of array of Single;     { 110: .20/.21 }
    FTileMap: TXTileMap;                      { 114 }
    FDepthMap: array of array of Single;      { 118: .22/.23 }
    FWaterMask: array of array of Boolean;    { 11C: .24/.25 }
    FVectorMap: array of array of TAffineVector;  { 120: .26/.27 }
    FRoadMask: array of array of Boolean;     { 124: .28/.29 }
    FIndexMap: array of array of Integer;     { 128: .30/.31 }
    FTownMask: array of array of Boolean;     { 12C: .32/.33 }
    FTileMapSchemes: TXTileMapSchemesList;    { 130 }
    FTileSmoothList: TXTileSmoothList;        { 134 }
    FTownTypes: TXTownTypeCollection;         { 138 }
    FFractions: TXFractionList;               { 13C }
    FAllTowns: TXTownList;                    { 140 }
    FGlobalCover: TXGlobalTileList;           { 144 }
    FTownTrackNodes: TXTrackNodeList;         { 148 }
    FForestPlayer: TObject;                   { 14C }
    FBridgePlayer: TObject;                   { 150 }
    FConnectedIndices: TIntegerList;          { 154 }
    FUnconnectedIndices: TIntegerList;        { 158 }
    FTownPositionsList: TAffineVectorList;    { 15C }
    FRiverPositionsList: TAffineVectorList;   { 160 }
    FTmpList: TPersistentObjectList;          { 164 }
    FRiverColor: Integer;                     { 168 }
    FEndRiverColor: Integer;                  { 16C }
    FBgColor: Integer;                        { 170 }
    FUnrecognizedColor: Integer;              { 174 }
    FRiverColors: TXRiverColorList;           { 178 }
    FRiverKeyPoints: TXRiverKeyPointsList;    { 17C }
    FBridgeInfoList: TXBridgeInfoList;        { 180 }
    FLastBridgeIndex: Integer;                { 184 }
    FLastDecalIndex: Integer;                 { 188 }
    FWaterMinY: Single;                       { 18C }
    FWaterMaxY: Single;                       { 190 }
    FRiverDecalFirstInd: Integer;             { 194 }
    FRiverDecalLastInd: Integer;              { 198 }
    FForestPatterns: TXColorPatternsList;     { 19C }
    FTileChallengeList: TXTileChallengeList;  { 1A0 }
    FForestTileChallengeList: TXTileChallengeList;  { 1A4 }
    FBitMap: TBitmap;                         { 1A8 }
    FForestMask: array of array of Boolean;   { 1AC: .34/.35 }
    FSurfaceMap: array of array of Single;    { 1B0: .36/.37 }
  public
    constructor Create;
  end;

implementation

constructor TXTileChallengeList.dep_0071A034; begin end;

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
  FRoadFactor := 3.4e38;
  FWaterBlocks := 1;
  FWaterOffset := 0;
  FWaterSmoothPasses := 0;
  FWaterSmoothFactor := 0;
  FWaterSmoothRadius := 0;
  FRiverPointsDistance := 3.4e38;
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
  FMinBridgeDistance := 3.4e38;
  FRoadFailCount := 0;
  FBridgeCollapseDist := 0;
  FMinBridgeAngle := 0;
  FRiverDecalCurve := 3.4e38;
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
  FTileMapSchemes := TXTileMapSchemesList.dep_0089DD0C;
  FTileSmoothList := TXTileSmoothList.dep_0072D91C;
  FTownTypes := TXTownTypeCollection.dep_0071BF28;
  FFractions := TXFractionList.dep_0089DD0C;
  FAllTowns := TXTownList.dep_0089DD0C;
  FGlobalCover := TXGlobalTileList.dep_0072D588;
  FForestPlayer := nil;
  FBridgePlayer := nil;
  FConnectedIndices := TIntegerList.dep_004AA4E4;
  FUnconnectedIndices := TIntegerList.dep_004AA4E4;
  FTownPositionsList := TAffineVectorList.dep_004A9B84;
  FRiverPositionsList := TAffineVectorList.dep_004A9B84;
  FTmpList := TPersistentObjectList.dep_0089DD0C;
  FRiverColor := 0;
  FEndRiverColor := 0;
  FBgColor := 0;
  FUnrecognizedColor := 0;
  FRiverColors := TXRiverColorList.dep_0089DD0C;
  FRiverKeyPoints := TXRiverKeyPointsList.dep_007E49BC;
  FBridgeInfoList := TXBridgeInfoList.dep_0089DD0C;
  FLastBridgeIndex := -1;
  FLastDecalIndex := -1;
  FWaterMinY := 0;
  FWaterMaxY := 0;
  FRiverDecalFirstInd := -1;
  FRiverDecalLastInd := -1;
  FForestPatterns := TXColorPatternsList.dep_0089DD0C;
  FTileChallengeList := TXTileChallengeList.dep_0071A034;
  FForestTileChallengeList := TXTileChallengeList.dep_0071A034;
  FBitMap := TBitmap.Create;
end;

end.
