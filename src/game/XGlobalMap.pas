unit XGlobalMap;

interface

uses Math, Classes, Graphics, XTile, XDecal, XPattern, XPatternFreqs, XPlayer, OSWGeometry, OSWVectorLists, OSWPersistentClasses, OSWSerializer, XTerrain, XTileSmooth, XGlobalCover, XTown, XTrackNode, XDecalSet;

type

  TXBaseTileItem = class(TObject) // @size $10
  public
    FTileName: AnsiString; // @offset $04
    FTileIndex: Integer; // @offset $08
    Freq: Single; // @offset $0C
    constructor Create; // @unbound
    destructor Destroy; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property TileName: AnsiString read FTileName write FTileName;
    property TileIndex: Integer read FTileIndex write FTileIndex;
    property Frequency: Single read Freq write Freq;
  end;

  TXBaseTilesList = class(TPersistentObjectList) // @size $1C
  public
    destructor Destroy; override; // @unbound
    function GetBaseTileItem(Index: Integer): TXBaseTileItem; // @unbound
    function AddBaseTileItem: TXBaseTileItem; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXAngleTileItem = class(TObject) // @size $18
  public
    FAngleStart: Single; // @offset $04
    FAngleEnd: Single; // @offset $08
    FTileName: AnsiString; // @offset $0C
    FTileIndex: Integer; // @offset $10
    Freq: Single; // @offset $14
    constructor Create; // @unbound
    destructor Destroy; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property AngleStart: Single read FAngleStart write FAngleStart;
    property AngleEnd: Single read FAngleEnd write FAngleEnd;
    property Frequency: Single read Freq write Freq;
    property TileName: AnsiString read FTileName write FTileName;
    property TileIndex: Integer read FTileIndex write FTileIndex;
  end;

  TXAngleTilesList = class(TPersistentObjectList) // @size $1C
  public
    destructor Destroy; override; // @unbound
    function GetAngleTileItem(Index: Integer): TXAngleTileItem; // @unbound
    function AddAngleTileItem: TXAngleTileItem; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXHeightZoneItem = class(TObject) // @size $14
  public
    FMinHeight: Single; // @offset $04
    FMaxHeight: Single; // @offset $08
    FBaseTiles: TXBaseTilesList; // @offset $0C
    FAngleTiles: TXAngleTilesList; // @offset $10
    constructor Create; // @unbound
    destructor Destroy; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property BaseTiles: TXBaseTilesList read FBaseTiles write FBaseTiles;
    property AngleTiles: TXAngleTilesList read FAngleTiles write FAngleTiles;
  end;

  TXHeightZoneTilesList = class(TPersistentObjectList) // @size $1C
  public
    destructor Destroy; override; // @unbound
    function GetHeightZoneItem(Index: Integer): TXHeightZoneItem; // @unbound
    function AddHeightZoneItem: TXHeightZoneItem; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXTileMapScheme = class(TObject) // @size $20
  public
    StartRed: Integer; // @offset $04
    StartGreen: Integer; // @offset $08
    StartBlue: Integer; // @offset $0C
    EndRed: Integer; // @offset $10
    EndGreen: Integer; // @offset $14
    EndBlue: Integer; // @offset $18
    HeightTileZones: TXHeightZoneTilesList; // @offset $1C
    constructor Create; // @unbound
    destructor Destroy; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property RedStart: Integer read StartRed write StartRed;
    property GreenStart: Integer read StartGreen write StartGreen;
    property BlueStart: Integer read StartBlue write StartBlue;
    property RedEnd: Integer read EndRed write EndRed;
    property GreenEnd: Integer read EndGreen write EndGreen;
    property BlueEnd: Integer read EndBlue write EndBlue;
    property HeightZoneTiles: TXHeightZoneTilesList read HeightTileZones write HeightTileZones;
  end;

  TXTileMapSchemesList = class(TPersistentObjectList) // @size $1C
  public
    function GetTileMapSchemesItem(Index: Integer): TXTileMapScheme; // @unbound
    function AddTileMapSchemesItem: TXTileMapScheme; // @unbound
    function GetSchemeIndexByRGB(const RGB: TAffineVector): Integer; // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @unbound
    procedure LoadFromStream(Stream: TStream); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    destructor Destroy; override; // @addr $719E20
  end;

  TXRiverColor = class(TObject) // @size $10
  public
    destructor Destroy; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $719E94
    constructor Create; // @addr $719E4C
  public
    FMinWidth: Integer; // @offset $04
    FMaxWidth: Integer; // @offset $08
    FColor: Integer; // @offset $0C
  published
    property MinWidth: Integer read FMinWidth write FMinWidth;
    property MaxWidth: Integer read FMaxWidth write FMaxWidth;
    property Color: Integer read FColor write FColor;
  end;

  TXRiverColorList = class(TPersistentObjectList) // @size $1C
  public
    function GetRiverColor(Index: Integer): TXRiverColor; // @unbound
    function GetRiverColorByWidth(Width: Integer): TXRiverColor; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $719FB8
    function AddRiverColor: TXRiverColor; // @addr $719F98
    destructor Destroy; override; // @addr $719F6C
  end;

  TXPatternLayer = class(TObject) // @size $08
  public
    Patterns: TXPatternFreqs; // @offset $04
    constructor Create; // @unbound
    destructor Destroy; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    function GetRandomPatternFreq: TXPatternFreq; // @unbound
  published
    property PatternFreqs: TXPatternFreqs read Patterns write Patterns;
  end;

  TXPatternLayersList = class(TPersistentObjectList) // @size $1C
  public
    destructor Destroy; override; // @unbound
    function GetPatternLayer(Index: Integer): TXPatternLayer; // @unbound
    function AddPatternLayer: TXPatternLayer; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXColorPatternsItem = class(TObject) // @size $10
  public
    FGreen: Integer; // @offset $04
    FPatternLayers: TXPatternLayersList; // @offset $08
    FBorderPatterns: TXPatternFreqs; // @offset $0C
    constructor Create; // @unbound
    destructor Destroy; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property Green: Integer read FGreen write FGreen;
    property PatternLayers: TXPatternLayersList read FPatternLayers write FPatternLayers;
    property BorderPatterns: TXPatternFreqs read FBorderPatterns write FBorderPatterns;
  end;

  TXColorPatternsList = class(TPersistentObjectList) // @size $1C
  public
    function GetColorPatternsItem(Index: Integer): TXColorPatternsItem; // @unbound
    function AddColorPatternsItem: TXColorPatternsItem; // @unbound
    function GetColorPatternsItemByColor(Color: Integer): TXColorPatternsItem; // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @unbound
    procedure LoadFromStream(Stream: TStream); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    destructor Destroy; override; // @addr $71A008
  end;

  TXTileChallenge = class(TObject) // @size $1C
  public
    FOldTileName: AnsiString; // @offset $04
    OldTileBlock: TXTileBlock; // @offset $08
    FOldTileIndex: Integer; // @offset $0C
    FNewTileName: AnsiString; // @offset $10
    NewTileBlock: TXTileBlock; // @offset $14
    FNewTileIndex: Integer; // @offset $18
    constructor Create; // @unbound
    destructor Destroy; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property OldTileName: AnsiString read FOldTileName write FOldTileName;
    property OldTile: TXTileBlock read OldTileBlock write OldTileBlock;
    property OldTileIndex: Integer read FOldTileIndex write FOldTileIndex;
    property NewTileName: AnsiString read FNewTileName write FNewTileName;
    property NewTile: TXTileBlock read NewTileBlock write NewTileBlock;
    property NewTileIndex: Integer read FNewTileIndex write FNewTileIndex;
  end;

  TXTileChallengeList = class(TPersistentObjectList) // @size $20
  public
    procedure LoadFromFile(const FileName: AnsiString); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure LoadFromStream(Stream: TStream); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure AfterLoad; // @unbound
    function GetTileChallenge(Index: Integer): TXTileChallenge; // @unbound
    function AddTileChallenge: TXTileChallenge; // @unbound
    function GetNewTileIndByOldTileInd(OldTileInd: Integer): Integer; // @unbound
    destructor Destroy; override; // @addr $71A070
    constructor Create; override; // @addr $71A034
  public
    FProject: TObject; // @offset $1C
  published
    property Project: TObject read FProject write FProject;
  end;

  TXBridgeInfo = class(TObject) // @size $2C
  public
    Position: TAffineVector; // @offset $04
    Direction: TAffineVector; // @offset $10
    Decal: TXDecal; // @offset $1C
    PlaceDecals: Boolean; // @offset $20
    FRiverSubsetIndex: Integer; // @offset $24
    BridgePatternIndex: Integer; // @offset $28
    constructor Create; // @unbound
    destructor Destroy; // @unbound
  published
    property RiverDecal: TXDecal read Decal write Decal;
    property NeedDecal: Boolean read PlaceDecals write PlaceDecals;
    property RiverSubsetIndex: Integer read FRiverSubsetIndex write FRiverSubsetIndex;
    property BridgeIndex: Integer read BridgePatternIndex write BridgePatternIndex;
  end;

  TXBridgeInfoList = class(TPersistentObjectList) // @size $1C
  public
    function GetBridgeInfo(Index: Integer): TXBridgeInfo; // @unbound
    function AddBridgeInfo: TXBridgeInfo; // @unbound
    function IsDecalInList(Decal: TXDecal): Boolean; // @unbound
    destructor Destroy; override; // @addr $71A09C
  end;

  TXGlobalMapGenerator = class(TObject) // @size $1B4
  public
    constructor Create; // @addr $71A0C8
    destructor Destroy; // @unbound
    procedure SetProject(Value: TObject); // @addr $71A64C
    function GetTerrain: TXTerrain; // @addr $71A6AC
    function GetDecalSetManager: TXDecalSetManager; // @addr $71A6C0
    procedure LoadFromFile(const FileName: AnsiString); // @addr $71A6CC
    procedure LoadFromStream(Stream: TStream); // @addr $71A72C
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    function GetRiverMapValue(X, Y: Integer): Integer; // @addr $71B8DC
    procedure SetRiverMapValue(X, Y, Value: Integer); // @unbound
    function GetHeightData(X, Y: Integer): Single; // @unbound
    function GetWaterMapValue(X, Y: Integer): Boolean; // @unbound
    function GetAngleMapValue(X, Y: Integer): Single; // @unbound
    function GetPatternMapValue(X, Y: Integer): Boolean; // @unbound
    procedure SetPatternMapValue(X, Y: Integer; Value: Boolean); // @unbound
    procedure FindTileIndicesByNames; // @unbound
    procedure FindPatternsByNames; // @unbound
    procedure Initialize; // @unbound
    procedure InitializePlayers; // @unbound
    procedure Prepare; // @unbound
    procedure LoadData; // @unbound
    procedure ChallengeTiles; // @unbound
    function GetPointSize(X, Y: Integer; Image: TBitmap; var Distance: Single; var Branch: Boolean): Integer; // @unbound
    procedure PutRoadPatternMap; // @unbound
    procedure UnPrepare; // @unbound
    function LoadBMPFromFile(const FileName: AnsiString): Boolean; // @unbound
    function GetPixelFromBitmap(Image: TBitmap; X, Y: Single): Single; // @unbound
    procedure LoadHeightMapFromImage; // @unbound
    procedure SaveHeightMapToImage(const FileName: AnsiString); // @unbound
    procedure LoadDepthMapFromImage; // @unbound
    procedure LoadColorMapFromImage; // @unbound
    procedure CalcAngleMap; // @unbound
    procedure SmoothHeightMap; // @unbound
    procedure SmoothTiles; // @unbound
    procedure GenerateTileMap(var Tiles: TXTileMap; BlockSize: Integer); // @unbound
    procedure GenerateAngleTiles; // @unbound
    procedure CopyHeightDataToTerrain; // @unbound
    procedure CopyTerrainToHeightData; // @unbound
    procedure CopyTileDataToTerrain; // @unbound
    procedure GetTileDataFromTerrain; // @unbound
    procedure SmoothOffsetMap(X, Y, Radius: Integer); // @unbound
    procedure SmoothFinalHeightMap(X, Y, Radius: Integer); // @unbound
    procedure ImplementOffsetMap; // @unbound
    procedure FillPatternMap(X, Y: Integer; Pattern: TXPattern; Angle: Single); // @unbound
    procedure FillForestMap(X, Y: Integer; Pattern: TXPattern; Angle: Single); // @unbound
    function CheckNoIntersect(X, Y: Integer; Pattern: TXPattern; Angle: Single): Boolean; // @unbound
    function GetIntersectPercent(X, Y: Integer; Pattern: TXPattern; Angle: Single): Single; // @unbound
    function TryPatternStand(Player: TXPlayer; Pattern: TXPattern; Decal: TXDecal; X, Y, Angle: Single): Boolean; // @unbound
    function TryForestPatternStand(Player: TXPlayer; Pattern: TXPattern; Decal: TXDecal; X, Y, Angle, MaxOverlap: Single): Boolean; // @unbound
    procedure ResetHeightData; // @unbound
    procedure RaycastTrackNodes; // @unbound
    procedure AddWater; // @unbound
    procedure GenerateRivers; // @unbound
    procedure PrepareRiversTexture; // @unbound
    procedure AddBridges; // @unbound
    procedure ClearBridgesCollision; // @unbound
    procedure AddWaterCollision; // @unbound
    procedure RecalculateWaterMap; // @unbound
    function IsSinglePixel(X, Y: Integer; Image: TBitmap): Boolean; // @unbound
    function GetRiverPixelCount(X, Y: Integer): Integer; // @unbound
    function EmptyPointsCount(X, Y: Integer; Image: TBitmap): Integer; // @unbound
    function CheckedPointsCount(X, Y: Integer; Image: TBitmap): Integer; // @unbound
    procedure FindRiverKeyPoints; // @unbound
    function IsRiverPixel(X, Y: Integer): Boolean; // @unbound
    function IsRiverStart(X, Y: Integer): Boolean; // @unbound
    function IsRiverDelta(X, Y: Integer): Boolean; // @unbound
    function IsPixelInCorner(X, Y: Integer): Boolean; // @unbound
    function IsDeadlockPixel(X, Y: Integer): Boolean; // @unbound
    procedure TipRiverKeyPoints; // @unbound
    procedure SmoothPoint(X, Y: Integer; Factor, Radius: Single); // @unbound
    procedure SmoothWaterLine; // @unbound
    function GetRiverWidthByColor(Color: Integer): Integer; // @unbound
    function CheckWater(First, Last: TAffineVector): Boolean; // @unbound
    function FindUnrecognizedRivers(Image: TBitmap; var StartX, StartY: Integer): Boolean; // @unbound
    procedure AddGlobalCover; // @unbound
    procedure AddForest; // @unbound
    function PutTown(Town, Parent: TXTown; Player: TXPlayer; CheckOverlap: Boolean): Boolean; // @unbound
    procedure AddTowns; // @unbound
    procedure AddVillages; // @unbound
    procedure PutMainRoads; // @unbound
    procedure PutAdditionalRoads; // @unbound
    procedure AddVillageRoads; // @unbound
    procedure AddRoads; // @unbound
    procedure GenerateMap; // @unbound
    procedure BuildTownConnections; // @unbound
    procedure CreateTownTrackNodes; // @unbound
    procedure FindSingleTowns; // @unbound
    procedure SaveAngleMapToBMP(FileName: AnsiString); // @unbound
    procedure DeleteBridgesAndDecals(FirstBridge, FirstDecal: Integer); // @unbound
    procedure PutRiverPatternMap; // @unbound
    procedure SaveDataToOutputFile; // @unbound
    procedure SaveDataToOutputStream(Stream: TStream); // @unbound
    function Random: Single; overload; // @unbound
    function Random(Count: Integer): Integer; overload; // @unbound @identity RandomIndex
  public
    FProject: TObject; // @offset $04
    FTileCoverFileName: AnsiString; // @offset $08
    FHeightDataFileName: AnsiString; // @offset $0C
    FSurfaceFileName: AnsiString; // @offset $10
    FDepthDataFileName: AnsiString; // @offset $14
    FTileSmoothListFileName: AnsiString; // @offset $18
    FTownTypesFileName: AnsiString; // @offset $1C
    FFractionsFileName: AnsiString; // @offset $20
    FGlobalCoverFileName: AnsiString; // @offset $24
    FDecalPositionsFileName: AnsiString; // @offset $28
    FUnpreparedRiversFileName: AnsiString; // @offset $2C
    FRiverMapFileName: AnsiString; // @offset $30
    FForestPatternsFileName: AnsiString; // @offset $34
    FForestMapFileName: AnsiString; // @offset $38
    FTileChallengeFileName: AnsiString; // @offset $3C
    FForestTileChallengeFileName: AnsiString; // @offset $40
    FRiverKeyPointsFileName: AnsiString; // @offset $44
    FOutputDataFileName: AnsiString; // @offset $48
    FMinHeight: Single; // @offset $4C
    FMaxHeight: Single; // @offset $50
    FMaxDepth: Single; // @offset $54
    FMapWidth: Integer; // @offset $58
    FMapHeight: Integer; // @offset $5C
    FSharpFactor: Single; // @offset $60
    FSmoothPasses: Integer; // @offset $64
    FTileSmoothPasses: Integer; // @offset $68
    FTownFailCount: Integer; // @offset $6C
    FTownPlayerName: AnsiString; // @offset $70
    FTownPlayerRace: AnsiString; // @offset $74
    FForestPlayerName: AnsiString; // @offset $78
    FForestPlayerRace: AnsiString; // @offset $7C
    FBridgePlayerName: AnsiString; // @offset $80
    FBridgePlayerRace: AnsiString; // @offset $84
    FTownRoadName: AnsiString; // @offset $88
    FVillageRoadName: AnsiString; // @offset $8C
    FIsAddWater: Boolean; // @offset $90
    FIsGenerateTerrain: Boolean; // @offset $91
    FIsAddPatterns: Boolean; // @offset $92
    FIsAddTowns: Boolean; // @offset $93
    FIsAddRoads: Boolean; // @offset $94
    FIsAddRivers: Boolean; // @offset $95
    FIsResetHeightField: Boolean; // @offset $96
    FIsAddForest: Boolean; // @offset $97
    FNoIntersect: Boolean; // @offset $98
    FUpdateTerrain: Boolean; // @offset $99
    FLoadRivers: Boolean; // @offset $9A
    FGetRiverPoints: Boolean; // @offset $9B
    FRoadFactor: Single; // @offset $9C
    FWaterBlocks: Integer; // @offset $A0
    FWaterOffset: Single; // @offset $A4
    FWaterSmoothPasses: Integer; // @offset $A8
    FWaterSmoothFactor: Single; // @offset $AC
    FWaterSmoothRadius: Single; // @offset $B0
    FRiverPointsDistance: Single; // @offset $B4
    FWaterCollisionTag: Integer; // @offset $B8
    FRiverMinPlateauRadius: Single; // @offset $BC
    FRiverPlateauFactor: Single; // @offset $C0
    FRiverDepthFactor: Single; // @offset $C4
    FRiverSmRadiusFactor: Single; // @offset $C8
    FRiverSmPassesFactor: Single; // @offset $CC
    FTileChallengeFactor: Single; // @offset $D0
    FFieldsRedColor: Integer; // @offset $D4
    FTownSmoothRadiusFactor: Single; // @offset $D8
    FTownSmoothFactor: Single; // @offset $DC
    FTownSmoothPasses: Integer; // @offset $E0
    FStraightRoadDistance: Single; // @offset $E4
    FMinBridgeDistance: Single; // @offset $E8
    FRoadFailCount: Integer; // @offset $EC
    FBridgeCollapseDist: Single; // @offset $F0
    FMinBridgeAngle: Single; // @offset $F4
    FRiverDecalCurve: Single; // @offset $F8
    FRoadWaterFactor: Single; // @offset $FC
    FRoadTerrainMaxAngle: Single; // @offset $100
    Seed: Int64; // @offset $108
    HeightMap: array of array of Single; // @offset $110
    SurfaceMap: TXTileMap; // @offset $114
    AngleMap: array of array of Single; // @offset $118
    WaterMap: array of array of Boolean; // @offset $11C
    ColorMap: array of array of TAffineVector; // @offset $120
    ForestMap: array of array of Boolean; // @offset $124
    RiverMap: array of array of Integer; // @offset $128
    PatternMap: array of array of Boolean; // @offset $12C
    TileSchemes: TXTileMapSchemesList; // @offset $130
    TileSmoothing: TXTileSmoothList; // @offset $134
    FTownTypes: TXTownTypeCollection; // @offset $138
    FFractions: TXFractionList; // @offset $13C
    Towns: TXTownList; // @offset $140
    FGlobalCover: TXGlobalTileList; // @offset $144
    TrackNodes: TXTrackNodeList; // @offset $148
    FForestPlayer: TXPlayer; // @offset $14C
    FBridgePlayer: TXPlayer; // @offset $150
    TownIndices: TIntegerList; // @offset $154
    ForestIndices: TIntegerList; // @offset $158
    RiverPoints: TAffineVectorList; // @offset $15C
    RoadPoints: TAffineVectorList; // @offset $160
    DecalPositions: TPersistentObjectList; // @offset $164
    FRiverColor: Integer; // @offset $168
    FEndRiverColor: Integer; // @offset $16C
    FBgColor: Integer; // @offset $170
    FUnrecognizedColor: Integer; // @offset $174
    FRiverColors: TXRiverColorList; // @offset $178
    FRiverKeyPoints: TXRiverKeyPointsList; // @offset $17C
    Bridges: TXBridgeInfoList; // @offset $180
    FirstRiver: Integer; // @offset $184
    LastRiver: Integer; // @offset $188
    FWaterMinY: Single; // @offset $18C
    FWaterMaxY: Single; // @offset $190
    LastBridge: Integer; // @offset $194
    LastRoad: Integer; // @offset $198
    ColorPatterns: TXColorPatternsList; // @offset $19C
    TileChallenges: TXTileChallengeList; // @offset $1A0
    ForestChallenges: TXTileChallengeList; // @offset $1A4
    FBitMap: TBitmap; // @offset $1A8
    RiverMask: array of array of Boolean; // @offset $1AC
    OffsetMap: array of array of Single; // @offset $1B0
  published
    property Terrain: TXTerrain read GetTerrain;
    property Project: TObject read FProject write SetProject;
    property TileCoverFileName: AnsiString read FTileCoverFileName write FTileCoverFileName;
    property HeightDataFileName: AnsiString read FHeightDataFileName write FHeightDataFileName;
    property SurfaceFileName: AnsiString read FSurfaceFileName write FSurfaceFileName;
    property DepthDataFileName: AnsiString read FDepthDataFileName write FDepthDataFileName;
    property TileSmoothListFileName: AnsiString read FTileSmoothListFileName write FTileSmoothListFileName;
    property TownTypesFileName: AnsiString read FTownTypesFileName write FTownTypesFileName;
    property FractionsFileName: AnsiString read FFractionsFileName write FFractionsFileName;
    property GlobalCoverFileName: AnsiString read FGlobalCoverFileName write FGlobalCoverFileName;
    property DecalPositionsFileName: AnsiString read FDecalPositionsFileName write FDecalPositionsFileName;
    property UnpreparedRiversFileName: AnsiString read FUnpreparedRiversFileName write FUnpreparedRiversFileName;
    property RiverMapFileName: AnsiString read FRiverMapFileName write FRiverMapFileName;
    property ForestPatternsFileName: AnsiString read FForestPatternsFileName write FForestPatternsFileName;
    property ForestMapFileName: AnsiString read FForestMapFileName write FForestMapFileName;
    property TileChallengeFileName: AnsiString read FTileChallengeFileName write FTileChallengeFileName;
    property ForestTileChallengeFileName: AnsiString read FForestTileChallengeFileName write FForestTileChallengeFileName;
    property RiverKeyPointsFileName: AnsiString read FRiverKeyPointsFileName write FRiverKeyPointsFileName;
    property OutputDataFileName: AnsiString read FOutputDataFileName write FOutputDataFileName;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property MaxDepth: Single read FMaxDepth write FMaxDepth;
    property MapWidth: Integer read FMapWidth write FMapWidth;
    property MapHeight: Integer read FMapHeight write FMapHeight;
    property SharpFactor: Single read FSharpFactor write FSharpFactor;
    property SmoothPasses: Integer read FSmoothPasses write FSmoothPasses;
    property TileSmoothPasses: Integer read FTileSmoothPasses write FTileSmoothPasses;
    property TownFailCount: Integer read FTownFailCount write FTownFailCount;
    property TownPlayerName: AnsiString read FTownPlayerName write FTownPlayerName;
    property TownPlayerRace: AnsiString read FTownPlayerRace write FTownPlayerRace;
    property ForestPlayerName: AnsiString read FForestPlayerName write FForestPlayerName;
    property ForestPlayerRace: AnsiString read FForestPlayerRace write FForestPlayerRace;
    property BridgePlayerName: AnsiString read FBridgePlayerName write FBridgePlayerName;
    property BridgePlayerRace: AnsiString read FBridgePlayerRace write FBridgePlayerRace;
    property TownRoadName: AnsiString read FTownRoadName write FTownRoadName;
    property VillageRoadName: AnsiString read FVillageRoadName write FVillageRoadName;
    property IsAddWater: Boolean read FIsAddWater write FIsAddWater;
    property IsGenerateTerrain: Boolean read FIsGenerateTerrain write FIsGenerateTerrain;
    property IsAddPatterns: Boolean read FIsAddPatterns write FIsAddPatterns;
    property IsAddTowns: Boolean read FIsAddTowns write FIsAddTowns;
    property IsAddRoads: Boolean read FIsAddRoads write FIsAddRoads;
    property IsAddRivers: Boolean read FIsAddRivers write FIsAddRivers;
    property IsResetHeightField: Boolean read FIsResetHeightField write FIsResetHeightField;
    property IsAddForest: Boolean read FIsAddForest write FIsAddForest;
    property NoIntersect: Boolean read FNoIntersect write FNoIntersect;
    property UpdateTerrain: Boolean read FUpdateTerrain write FUpdateTerrain;
    property LoadRivers: Boolean read FLoadRivers write FLoadRivers;
    property GetRiverPoints: Boolean read FGetRiverPoints write FGetRiverPoints;
    property RoadFactor: Single read FRoadFactor write FRoadFactor;
    property WaterBlocks: Integer read FWaterBlocks write FWaterBlocks;
    property WaterOffset: Single read FWaterOffset write FWaterOffset;
    property WaterSmoothPasses: Integer read FWaterSmoothPasses write FWaterSmoothPasses;
    property WaterSmoothFactor: Single read FWaterSmoothFactor write FWaterSmoothFactor;
    property WaterSmoothRadius: Single read FWaterSmoothRadius write FWaterSmoothRadius;
    property RiverPointsDistance: Single read FRiverPointsDistance write FRiverPointsDistance;
    property WaterCollisionTag: Integer read FWaterCollisionTag write FWaterCollisionTag;
    property RiverMinPlateauRadius: Single read FRiverMinPlateauRadius write FRiverMinPlateauRadius;
    property RiverPlateauFactor: Single read FRiverPlateauFactor write FRiverPlateauFactor;
    property RiverDepthFactor: Single read FRiverDepthFactor write FRiverDepthFactor;
    property RiverSmRadiusFactor: Single read FRiverSmRadiusFactor write FRiverSmRadiusFactor;
    property RiverSmPassesFactor: Single read FRiverSmPassesFactor write FRiverSmPassesFactor;
    property TileChallengeFactor: Single read FTileChallengeFactor write FTileChallengeFactor;
    property FieldsRedColor: Integer read FFieldsRedColor write FFieldsRedColor;
    property TownSmoothRadiusFactor: Single read FTownSmoothRadiusFactor write FTownSmoothRadiusFactor;
    property TownSmoothFactor: Single read FTownSmoothFactor write FTownSmoothFactor;
    property TownSmoothPasses: Integer read FTownSmoothPasses write FTownSmoothPasses;
    property StraightRoadDistance: Single read FStraightRoadDistance write FStraightRoadDistance;
    property MinBridgeDistance: Single read FMinBridgeDistance write FMinBridgeDistance;
    property RoadFailCount: Integer read FRoadFailCount write FRoadFailCount;
    property BridgeCollapseDist: Single read FBridgeCollapseDist write FBridgeCollapseDist;
    property MinBridgeAngle: Single read FMinBridgeAngle write FMinBridgeAngle;
    property RiverDecalCurve: Single read FRiverDecalCurve write FRiverDecalCurve;
    property RoadWaterFactor: Single read FRoadWaterFactor write FRoadWaterFactor;
    property RoadTerrainMaxAngle: Single read FRoadTerrainMaxAngle write FRoadTerrainMaxAngle;
    property RandKey: Int64 read Seed write Seed;
    property TileMapSchemes: TXTileMapSchemesList read TileSchemes write TileSchemes;
    property TileSmoothList: TXTileSmoothList read TileSmoothing write TileSmoothing;
    property TownTypes: TXTownTypeCollection read FTownTypes write FTownTypes;
    property Fractions: TXFractionList read FFractions write FFractions;
    property AllTowns: TXTownList read Towns write Towns;
    property GlobalCover: TXGlobalTileList read FGlobalCover write FGlobalCover;
    property TownTrackNodes: TXTrackNodeList read TrackNodes write TrackNodes;
    property ForestPlayer: TXPlayer read FForestPlayer write FForestPlayer;
    property BridgePlayer: TXPlayer read FBridgePlayer write FBridgePlayer;
    property ConnectedIndices: TIntegerList read TownIndices write TownIndices;
    property UnconnectedIndices: TIntegerList read ForestIndices write ForestIndices;
    property TownPositionsList: TAffineVectorList read RiverPoints write RiverPoints;
    property RiverPositionsList: TAffineVectorList read RoadPoints write RoadPoints;
    property TmpList: TPersistentObjectList read DecalPositions write DecalPositions;
    property DecalSetManager: TXDecalSetManager read GetDecalSetManager;
    property RiverColor: Integer read FRiverColor write FRiverColor;
    property EndRiverColor: Integer read FEndRiverColor write FEndRiverColor;
    property BgColor: Integer read FBgColor write FBgColor;
    property UnrecognizedColor: Integer read FUnrecognizedColor write FUnrecognizedColor;
    property RiverColors: TXRiverColorList read FRiverColors write FRiverColors;
    property RiverKeyPoints: TXRiverKeyPointsList read FRiverKeyPoints write FRiverKeyPoints;
    property BridgeInfoList: TXBridgeInfoList read Bridges write Bridges;
    property LastBridgeIndex: Integer read FirstRiver write FirstRiver;
    property LastDecalIndex: Integer read LastRiver write LastRiver;
    property WaterMinY: Single read FWaterMinY write FWaterMinY;
    property WaterMaxY: Single read FWaterMaxY write FWaterMaxY;
    property RiverDecalFirstInd: Integer read LastBridge write LastBridge;
    property RiverDecalLastInd: Integer read LastRoad write LastRoad;
    property ForestPatterns: TXColorPatternsList read ColorPatterns write ColorPatterns;
    property TileChallengeList: TXTileChallengeList read TileChallenges write TileChallenges;
    property ForestTileChallengeList: TXTileChallengeList read ForestChallenges write ForestChallenges;
    property BitMap: TBitmap read FBitMap write FBitMap;
  end;

implementation

uses {$IFDEF FPC}GraphType, IntfGraphics,{$ENDIF} XGameObject, OSWGeometryBB, XProject, XMath, XTerrainBorders, XWaterField, debug, SysUtils, OSWApplicationFileIO, XSeasonType, Forms{$IFNDEF LINUX}, JPEG{$ENDIF};

{$IFDEF FPC}
type
  TGlobalFastBitmap = record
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
    ForWrite: Boolean;
  end;

function IsFastDirectRawImage(const RI: TRawImage): Boolean; inline;
begin
  Result := (RI.Data <> nil) and
            (RI.Description.BitsPerPixel in [24, 32]) and
            (RI.Description.ByteOrder = riboLSBFirst) and
            (RI.Description.RedPrec = 8) and
            (RI.Description.GreenPrec = 8) and
            (RI.Description.BluePrec = 8) and
            ((RI.Description.RedShift and 7) = 0) and
            ((RI.Description.GreenShift and 7) = 0) and
            ((RI.Description.BlueShift and 7) = 0);
end;

procedure EnsureBitmapFastRaw24(Bitmap: TBitmap);
var
  RI, NewRI: TRawImage;
  IntfImg: TLazIntfImage;
  W, H, X, Y, C: Integer;
  P: PByte;
begin
  if Bitmap = nil then Exit;
  W := Bitmap.Width;
  H := Bitmap.Height;
  if (W <= 0) or (H <= 0) then Exit;
  RI := Bitmap.RawImage;
  if IsFastDirectRawImage(RI) then Exit;
  IntfImg := Bitmap.CreateIntfImage;
  try
    NewRI.Init;
    NewRI.Description.Init_BPP24_B8G8R8_BIO_TTB(W, H);
    NewRI.CreateData(False);
    for Y := 0 to H - 1 do
    begin
      P := NewRI.Data;
      Inc(P, PtrUInt(Y) * PtrUInt(NewRI.Description.BytesPerLine));
      for X := 0 to W - 1 do
      begin
        C := IntfImg.TColors[X, Y];
        PByteArray(P)^[0] := Byte((C shr 16) and $FF);
        PByteArray(P)^[1] := Byte((C shr 8) and $FF);
        PByteArray(P)^[2] := Byte(C and $FF);
        Inc(P, 3);
      end;
    end;
    Bitmap.LoadFromRawImage(NewRI, True);
  finally
    IntfImg.Free;
  end;
end;

procedure GlobalFastBitmapInit(var View: TGlobalFastBitmap; Bitmap: TBitmap; ForWrite: Boolean);
var
  RI: TRawImage;
begin
  FillChar(View, SizeOf(View), 0);
  View.Bitmap := Bitmap;
  View.ForWrite := ForWrite;
  if Bitmap = nil then Exit;
  View.Width := Bitmap.Width;
  View.Height := Bitmap.Height;
  if (View.Width <= 0) or (View.Height <= 0) then Exit;
  if ForWrite then Bitmap.BeginUpdate(False);
  RI := Bitmap.RawImage;
  if IsFastDirectRawImage(RI) then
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
  begin
    if ForWrite then Bitmap.EndUpdate(False);
    View.ForWrite := ForWrite;
    View.IntfImg := Bitmap.CreateIntfImage;
  end;
end;

function GlobalFastBitmapGetPixel(const View: TGlobalFastBitmap; X, Y: Integer): Integer; inline;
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

procedure GlobalFastBitmapSetPixel(const View: TGlobalFastBitmap; X, Y, Color: Integer); inline;
var
  Row: Integer;
  P: PByte;
begin
  if (X < 0) or (X >= View.Width) or (Y < 0) or (Y >= View.Height) then Exit;
  if View.FastDirect then
  begin
    if View.BottomUp then Row := View.Height - 1 - Y else Row := Y;
    P := View.Data;
    Inc(P, PtrUInt(Row) * View.BytesPerLine + PtrUInt(X) * PtrUInt(View.BytesPerPixel));
    PByteArray(P)^[View.ROff] := Byte(Color and $FF);
    PByteArray(P)^[View.GOff] := Byte((Color shr 8) and $FF);
    PByteArray(P)^[View.BOff] := Byte((Color shr 16) and $FF);
  end
  else if View.IntfImg <> nil then
    View.IntfImg.TColors[X, Y] := Color;
end;

procedure GlobalFastBitmapDone(var View: TGlobalFastBitmap);
begin
  if View.FastDirect then
  begin
    if View.ForWrite and (View.Bitmap <> nil) then
      View.Bitmap.EndUpdate(False);
  end
  else if View.IntfImg <> nil then
  begin
    if View.ForWrite and (View.Bitmap <> nil) then
      View.Bitmap.LoadFromIntfImage(View.IntfImg);
    View.IntfImg.Free;
    View.IntfImg := nil;
  end;
  View.Data := nil;
  View.FastDirect := False;
end;

function GlobalFastGetPixel(Bitmap: TBitmap; X, Y: Integer): Integer; inline;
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
  if IsFastDirectRawImage(RI) then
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

procedure GlobalFastSetPixel(Bitmap: TBitmap; X, Y, Color: Integer); inline;
var
  RI: TRawImage;
  W, H, Row, BPP: Integer;
  P: PByte;
begin
  if Bitmap = nil then Exit;
  W := Bitmap.Width;
  H := Bitmap.Height;
  if (X < 0) or (X >= W) or (Y < 0) or (Y >= H) then Exit;
  RI := Bitmap.RawImage;
  if IsFastDirectRawImage(RI) then
  begin
    if RI.Description.LineOrder = riloBottomToTop then Row := H - 1 - Y else Row := Y;
    BPP := RI.Description.BitsPerPixel shr 3;
    P := RI.Data;
    Inc(P, PtrUInt(Row) * PtrUInt(RI.Description.BytesPerLine) + PtrUInt(X) * PtrUInt(BPP));
    PByteArray(P)^[RI.Description.RedShift shr 3] := Byte(Color and $FF);
    PByteArray(P)^[RI.Description.GreenShift shr 3] := Byte((Color shr 8) and $FF);
    PByteArray(P)^[RI.Description.BlueShift shr 3] := Byte((Color shr 16) and $FF);
  end
  else
    Bitmap.Canvas.Pixels[X, Y] := Color;
end;
{$ENDIF}

constructor TXBaseTileItem.Create;
begin
  inherited Create;
  TileName := '';
  TileIndex := -1;
  Freq := 0;
end;

destructor TXBaseTileItem.Destroy;
begin
  inherited Destroy;
end;

procedure TXBaseTileItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Freq := Node.ReadAsSingle('Freq', 0);
    TileName := Node.ReadAsString('TileName', '');
  end;
end;

procedure TXBaseTileItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsSingle('Freq', Freq);
    Node.WriteAsString('TileName', TileName);
  end;
end;

destructor TXBaseTilesList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXBaseTilesList.GetBaseTileItem(Index: Integer): TXBaseTileItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXBaseTileItem(Get(Index))
  else Result := nil;
end;

function TXBaseTilesList.AddBaseTileItem: TXBaseTileItem;
begin
  Result := TXBaseTileItem.Create;
  Add(Result);
end;

procedure TXBaseTilesList.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXBaseTileItem;
  I: Integer;
begin
  if not Assigned(Node) then Exit;
  Clean;
  with Node do
    for I := 0 to GetCount - 1 do
    begin
      Item := AddBaseTileItem;
      Item.LoadFromStruct(GetChildByIndex(I));
    end;
end;

procedure TXBaseTilesList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if not Assigned(Node) then Exit;
  with Node do
    for I := 0 to GetCount - 1 do
    begin
      Child := AddChild('*');
      GetBaseTileItem(I).SaveToStruct(Child);
    end;
end;

constructor TXAngleTileItem.Create;
begin
  inherited Create;
  AngleStart := 0;
  AngleEnd := 0;
  Freq := 0;
  TileName := '';
  TileIndex := -1;
end;

destructor TXAngleTileItem.Destroy;
begin
  inherited Destroy;
end;

procedure TXAngleTileItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    AngleStart := Node.ReadAsSingle('AngleStart', 0);
    AngleEnd := Node.ReadAsSingle('AngleEnd', 0);
    TileName := Node.ReadAsString('TileName', '');
    Freq := Node.ReadAsSingle('Freq', 0);
  end;
end;

procedure TXAngleTileItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if not Assigned(Node) then Exit;
  Node.WriteAsSingle('AngleStart', AngleStart);
  Node.WriteAsSingle('AngleEnd', AngleEnd);
  Node.WriteAsString('TileName', TileName);
  Node.WriteAsSingle('Freq', Freq);
end;

destructor TXAngleTilesList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXAngleTilesList.GetAngleTileItem(Index: Integer): TXAngleTileItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXAngleTileItem(Get(Index))
  else Result := nil;
end;

function TXAngleTilesList.AddAngleTileItem: TXAngleTileItem;
begin
  Result := TXAngleTileItem.Create;
  Add(Result);
end;

procedure TXAngleTilesList.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXAngleTileItem;
  I: Integer;
begin
  if not Assigned(Node) then Exit;
  Clean;
  with Node do
    for I := 0 to GetCount - 1 do
    begin
      Item := AddAngleTileItem;
      Item.LoadFromStruct(GetChildByIndex(I));
    end;
end;

procedure TXAngleTilesList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Assigned(Node) then
  begin
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetAngleTileItem(I).SaveToStruct(Child);
    end;
  end;
end;

constructor TXHeightZoneItem.Create;
begin
  inherited Create;
  BaseTiles := TXBaseTilesList.Create;
  AngleTiles := TXAngleTilesList.Create;
  MinHeight := 0;
  MaxHeight := 0;
end;

destructor TXHeightZoneItem.Destroy;
begin
  BaseTiles.Destroy;
  AngleTiles.Destroy;
  inherited Destroy;
end;

procedure TXHeightZoneItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    MinHeight := Node.ReadAsSingle('MinHeight', MinHeight);
    MaxHeight := Node.ReadAsSingle('MaxHeight', MaxHeight);
    BaseTiles.LoadFromStruct(Node.GetChild('BaseTiles'));
    AngleTiles.LoadFromStruct(Node.GetChild('AngleTiles'));
  end;
end;

procedure TXHeightZoneItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsSingle('MinHeight', MinHeight);
    Node.WriteAsSingle('MaxHeight', MaxHeight);
    BaseTiles.SaveToStruct(Node.AddChild('BaseTiles'));
    AngleTiles.SaveToStruct(Node.AddChild('AngleTiles'));
  end;
end;

destructor TXHeightZoneTilesList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXHeightZoneTilesList.GetHeightZoneItem(Index: Integer): TXHeightZoneItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXHeightZoneItem(Get(Index))
  else Result := nil;
end;

function TXHeightZoneTilesList.AddHeightZoneItem: TXHeightZoneItem;
begin
  Result := TXHeightZoneItem.Create;
  Add(Result);
end;

procedure TXHeightZoneTilesList.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXHeightZoneItem;
  I: Integer;
begin
  if not Assigned(Node) then Exit;
  Clean;
  with Node do
    for I := 0 to GetCount - 1 do
    begin
      Item := AddHeightZoneItem;
      Item.LoadFromStruct(GetChildByIndex(I));
    end;
end;

procedure TXHeightZoneTilesList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if not Assigned(Node) then Exit;
  with Node do
    for I := 0 to GetCount - 1 do
    begin
      Child := AddChild('*');
      GetHeightZoneItem(I).SaveToStruct(Child);
    end;
end;

constructor TXTileMapScheme.Create;
begin
  inherited Create;
  HeightTileZones := TXHeightZoneTilesList.Create;
  StartRed := 0;
  StartGreen := 0;
  StartBlue := 0;
  EndRed := 255;
  EndGreen := 255;
  EndBlue := 255;
end;

destructor TXTileMapScheme.Destroy;
begin
  HeightTileZones.Free;
  inherited Destroy;
end;

procedure TXTileMapScheme.LoadFromStruct(Node: TOSWParserStruct);
var
  Text: AnsiString;
begin
  if Assigned(Node) then
  begin
    Text := Node.ReadAsString('RGBStart', '');
    StartRed := StrToInt(Copy(Text, 1, Pos('.', Text) - 1));
    Delete(Text, 1, Pos('.', Text));
    StartGreen := StrToInt(Copy(Text, 1, Pos('.', Text) - 1));
    Delete(Text, 1, Pos('.', Text));
    StartBlue := StrToInt(Text);
    Text := Node.ReadAsString('RGBEnd', '');
    EndRed := StrToInt(Copy(Text, 1, Pos('.', Text) - 1));
    Delete(Text, 1, Pos('.', Text));
    EndGreen := StrToInt(Copy(Text, 1, Pos('.', Text) - 1));
    Delete(Text, 1, Pos('.', Text));
    EndBlue := StrToInt(Text);
    HeightTileZones.LoadFromStruct(Node.GetChild('HeightTileZones'));
  end;
end;

procedure TXTileMapScheme.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('RGBStart', IntToStr(StartRed) + '.' + IntToStr(StartGreen) + '.' + IntToStr(StartBlue));
    Node.WriteAsString('RGBEnd', IntToStr(EndRed) + '.' + IntToStr(EndGreen) + '.' + IntToStr(EndBlue));
    HeightTileZones.SaveToStruct(Node.AddChild('HeightTileZones'));
  end;
end;

{ @routine $719E20 TXTileMapSchemesList_Destroy }
destructor TXTileMapSchemesList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $719E20 }

function TXTileMapSchemesList.GetTileMapSchemesItem(Index: Integer): TXTileMapScheme;
begin
  if (Index > -1) and (Index < Count) then Result := TXTileMapScheme(Get(Index))
  else Result := nil;
end;

function TXTileMapSchemesList.AddTileMapSchemesItem: TXTileMapScheme;
begin
  Result := TXTileMapScheme.Create;
  Add(Result);
end;

function TXTileMapSchemesList.GetSchemeIndexByRGB(const RGB: TAffineVector): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if (RGB[0] >= GetTileMapSchemesItem(I).StartRed) and (RGB[0] <= GetTileMapSchemesItem(I).EndRed) and
       (RGB[1] >= GetTileMapSchemesItem(I).StartGreen) and (RGB[1] <= GetTileMapSchemesItem(I).EndGreen) and
       (RGB[2] >= GetTileMapSchemesItem(I).StartBlue) and (RGB[2] <= GetTileMapSchemesItem(I).EndBlue) then
    begin
      Result := I;
      Exit;
    end;
end;

procedure TXTileMapSchemesList.LoadFromFile(const FileName: AnsiString);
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

procedure TXTileMapSchemesList.LoadFromStream(Stream: TStream);
var
  Node: TOSWParserStruct;
  Parser: TOSWParserEx;
  I: Integer;
  Item: TXTileMapScheme;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Clean;
  for I := 0 to Parser.GetCount - 1 do
  begin
    Node := Parser.GetSection(I);
    Item := AddTileMapSchemesItem;
    Item.LoadFromStruct(Node);
  end;
  Parser.Free;
end;

procedure TXTileMapSchemesList.SaveToFile(const FileName: AnsiString);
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

procedure TXTileMapSchemesList.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
  Node: TOSWParserStruct;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
  begin
    Node := Parser.AddSection(nil, '', '', '');
    GetTileMapSchemesItem(I).SaveToStruct(Node);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $719E4C TXRiverColor_Create }
constructor TXRiverColor.Create;
begin
  inherited Create;
  MinWidth := -1;
  MaxWidth := -1;
  Color := 0;
end;
{ @end $719E4C }

destructor TXRiverColor.Destroy;
begin
  inherited Destroy;
end;

{ @routine $719E94 TXRiverColor_LoadFromStruct }
procedure TXRiverColor.LoadFromStruct(Node: TOSWParserStruct);
var
  Red, Green, Blue: Integer;
begin
  if not Assigned(Node) then Exit;
  MinWidth := Node.ReadAsInteger('MinWidth', MinWidth);
  MaxWidth := Node.ReadAsInteger('MaxWidth', MaxWidth);
  Red := Node.ReadAsInteger('Color.Red', 0);
  Green := Node.ReadAsInteger('Color.Green', 0);
  Blue := Node.ReadAsInteger('Color.Blue', 0);
  Color := Red + Green * 256 + Blue * 65536;
end;
{ @end $719E94 }

procedure TXRiverColor.SaveToStruct(Node: TOSWParserStruct);
var
  Red, Green, Blue: Integer;
begin
  if not Assigned(Node) then Exit;
  with Node do
  begin
    WriteAsInteger('MinWidth', MinWidth);
    WriteAsInteger('MaxWidth', MaxWidth);
    Red := Color mod 256;
    Green := (Color mod 65536) div 256;
    Blue := Color div 65536;
    WriteAsInteger('Color.Red', Red);
    WriteAsInteger('Color.Green', Green);
    WriteAsInteger('Color.Blue', Blue);
  end;
end;

{ @routine $719F6C TXRiverColorList_Destroy }
destructor TXRiverColorList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $719F6C }

function TXRiverColorList.GetRiverColor(Index: Integer): TXRiverColor;
begin
  if (Index > -1) and (Index < Count) then Result := TXRiverColor(Get(Index))
  else Result := nil;
end;

{ @routine $719F98 TXRiverColorList_AddRiverColor }
function TXRiverColorList.AddRiverColor: TXRiverColor;
begin
  Result := TXRiverColor.Create;
  Add(Result);
end;
{ @end $719F98 }

function TXRiverColorList.GetRiverColorByWidth(Width: Integer): TXRiverColor;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if (GetRiverColor(I).MinWidth <= Width) and (GetRiverColor(I).MaxWidth >= Width) then
    begin
      Result := GetRiverColor(I);
      Exit;
    end;
end;

{ @routine $719FB8 TXRiverColorList_LoadFromStruct }
procedure TXRiverColorList.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXRiverColor;
  I: Integer;
begin
  if not Assigned(Node) then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddRiverColor;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;
{ @end $719FB8 }

procedure TXRiverColorList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Assigned(Node) then
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetRiverColor(I).SaveToStruct(Child);
    end;
end;

constructor TXPatternLayer.Create;
begin
  inherited Create;
  Patterns := TXPatternFreqs.Create;
end;

destructor TXPatternLayer.Destroy;
begin
  Patterns.Destroy;
  inherited Destroy;
end;

procedure TXPatternLayer.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then Patterns.LoadFromStruct(Node);
end;

procedure TXPatternLayer.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then Patterns.SaveToStruct(Node);
end;

function TXPatternLayer.GetRandomPatternFreq: TXPatternFreq;
var
  Selected, Total: Single;
  I, SelectedIdx: Integer;
begin
  if Patterns.Count = 0 then
  begin
    Result := nil;
    Exit;
  end;
  Total := 0;
  for I := 0 to Patterns.Count - 1 do
    Total := Total + Patterns.GetPatternFreq(I).Frequency;
  if Total = 0 then
  begin
    Result := Patterns.GetPatternFreq(0);
    Exit;
  end;
  Selected := Random * Total;
  Total := 0;
  SelectedIdx := Patterns.Count - 1;
  for I := 0 to Patterns.Count - 1 do
  begin
    Total := Total + Patterns.GetPatternFreq(I).Frequency;
    if Total > Selected then
    begin
      SelectedIdx := I;
      Break;
    end;
  end;
  Result := Patterns.GetPatternFreq(SelectedIdx);
end;

destructor TXPatternLayersList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXPatternLayersList.GetPatternLayer(Index: Integer): TXPatternLayer;
begin
  if (Index > -1) and (Index < Count) then Result := TXPatternLayer(Get(Index))
  else Result := nil;
end;

function TXPatternLayersList.AddPatternLayer: TXPatternLayer;
begin
  Result := TXPatternLayer.Create;
  Add(Result);
end;

procedure TXPatternLayersList.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXPatternLayer;
  I: Integer;
begin
  if not Assigned(Node) then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddPatternLayer;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;

procedure TXPatternLayersList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Assigned(Node) then
  begin
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetPatternLayer(I).SaveToStruct(Child);
    end;
  end;
end;

constructor TXColorPatternsItem.Create;
begin
  inherited Create;
  Green := 0;
  PatternLayers := TXPatternLayersList.Create;
  BorderPatterns := TXPatternFreqs.Create;
end;

destructor TXColorPatternsItem.Destroy;
begin
  PatternLayers.Destroy;
  BorderPatterns.Destroy;
  inherited Destroy;
end;

procedure TXColorPatternsItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Green := Node.ReadAsInteger('Green', Green);
    PatternLayers.LoadFromStruct(Node.GetChild('PatternLayers'));
    BorderPatterns.LoadFromStruct(Node.GetChild('BorderPatterns'));
  end;
end;

procedure TXColorPatternsItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsInteger('Green', Green);
    PatternLayers.SaveToStruct(Node.AddChild('PatternLayers'));
    PatternLayers.SaveToStruct(Node.AddChild('BorderPatterns'));
  end;
end;

{ @routine $71A008 TXColorPatternsList_Destroy }
destructor TXColorPatternsList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $71A008 }

function TXColorPatternsList.GetColorPatternsItem(Index: Integer): TXColorPatternsItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXColorPatternsItem(Get(Index))
  else Result := nil;
end;

function TXColorPatternsList.AddColorPatternsItem: TXColorPatternsItem;
begin
  Result := TXColorPatternsItem.Create;
  Add(Result);
end;

function TXColorPatternsList.GetColorPatternsItemByColor(Color: Integer): TXColorPatternsItem;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if GetColorPatternsItem(I).Green = Color then
    begin
      Result := GetColorPatternsItem(I);
      Exit;
    end;
  Result := nil;
end;

procedure TXColorPatternsList.LoadFromFile(const FileName: AnsiString);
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

procedure TXColorPatternsList.LoadFromStream(Stream: TStream);
var
  Parent, Node: TOSWParserStruct;
  Parser: TOSWParserEx;
  Item: TXColorPatternsItem;
  I: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Clean;
  Parent := Parser.GetSection(0);
  Parent := Parent.GetChild('ForestPatterns');
  for I := 0 to Parent.GetCount - 1 do
  begin
    Node := Parent.GetChildByIndex(I);
    Item := AddColorPatternsItem;
    Item.LoadFromStruct(Node);
  end;
  Parser.Free;
end;

procedure TXColorPatternsList.SaveToFile(const FileName: AnsiString);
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

procedure TXColorPatternsList.SaveToStream(Stream: TStream);
var
  I: Integer;
  Node, Parent: TOSWParserStruct;
begin
  if Stream = nil then Exit;
  with TOSWParserEx.Create do
  begin
    Parent := AddSection(nil, '', '', '').AddChild('ForestPatterns');
    for I := 0 to Count - 1 do
    begin
      Node := Parent.AddChild('*');
      GetColorPatternsItem(I).SaveToStruct(Node);
    end;
    SaveToStream(Stream);
    Free;
  end;
end;

constructor TXTileChallenge.Create;
begin
  inherited Create;
  OldTileName := '';
  OldTileBlock := nil;
  OldTileIndex := -1;
  NewTileName := '';
  NewTileBlock := nil;
  NewTileIndex := -1;
end;

destructor TXTileChallenge.Destroy;
begin
  inherited Destroy;
end;

procedure TXTileChallenge.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    OldTileName := Node.ReadAsString('OldTile', OldTileName);
    NewTileName := Node.ReadAsString('NewTile', NewTileName);
  end;
end;

procedure TXTileChallenge.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('OldTile', OldTileName);
    Node.WriteAsString('NewTile', NewTileName);
  end;
end;

{ @routine $71A034 TXTileChallengeList_Create }
constructor TXTileChallengeList.Create;
begin
  inherited Create;
  Project := nil;
end;
{ @end $71A034 }

{ @routine $71A070 TXTileChallengeList_Destroy }
destructor TXTileChallengeList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $71A070 }

function TXTileChallengeList.GetTileChallenge(Index: Integer): TXTileChallenge;
begin
  if (Index > -1) and (Index < Count) then Result := TXTileChallenge(Get(Index))
  else Result := nil;
end;

function TXTileChallengeList.AddTileChallenge: TXTileChallenge;
begin
  Result := TXTileChallenge.Create;
  Add(Result);
end;

function TXTileChallengeList.GetNewTileIndByOldTileInd(OldTileInd: Integer): Integer;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if GetTileChallenge(I).OldTileIndex = OldTileInd then
    begin
      Result := GetTileChallenge(I).NewTileIndex;
      Exit;
    end;
  Result := -1;
end;

procedure TXTileChallengeList.AfterLoad;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    with GetTileChallenge(I) do
    begin
      OldTileBlock := TXProject(Project).Resources.TileBlockLibrary.GetTileBlock(OldTileName);
      OldTileIndex := TXProject(Project).Map.SeasonSet.GetDefaultSeason.FindTileBlock(OldTileName);
      NewTileBlock := TXProject(Project).Resources.TileBlockLibrary.GetTileBlock(NewTileName);
      NewTileIndex := TXProject(Project).Map.SeasonSet.GetDefaultSeason.FindTileBlock(NewTileName);
    end;
end;

procedure TXTileChallengeList.LoadFromFile(const FileName: AnsiString);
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

procedure TXTileChallengeList.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Parent: TOSWParserStruct;
  Item: TXTileChallenge;
  I: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Parent := Parser.GetSection(0);
  if Parent <> nil then
  begin
    Parent := Parent.GetChild('TileChallengeList');
    if Parent <> nil then
    begin
      Clean;
      for I := 0 to Parent.GetCount - 1 do
      begin
        Item := AddTileChallenge;
        Item.LoadFromStruct(Parent.GetChildByIndex(I));
      end;
    end;
  end;
  AfterLoad;
  Parser.Free;
end;

procedure TXTileChallengeList.SaveToFile(const FileName: AnsiString);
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

procedure TXTileChallengeList.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Parent, Child: TOSWParserStruct;
  I: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Parent := Parser.AddSection(nil, '', '', '').AddChild('TileChallengeList');
  for I := 0 to Count - 1 do
  begin
    Child := Parent.AddChild('*');
    GetTileChallenge(I).SaveToStruct(Child);
  end;
  { The original frees this tree without writing it to Stream. }
  Parser.Free;
end;

constructor TXBridgeInfo.Create;
begin
  inherited Create;
  Position := NullVector;
  Direction := XVector;
  Decal := nil;
  PlaceDecals := False;
  RiverSubsetIndex := -1;
  BridgePatternIndex := -1;
end;

destructor TXBridgeInfo.Destroy;
begin
  inherited Destroy;
end;

{ @routine $71A09C TXBridgeInfoList_Destroy }
destructor TXBridgeInfoList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $71A09C }

function TXBridgeInfoList.GetBridgeInfo(Index: Integer): TXBridgeInfo;
begin
  if (Index > -1) and (Index < Count) then Result := TXBridgeInfo(Get(Index))
  else Result := nil;
end;

function TXBridgeInfoList.AddBridgeInfo: TXBridgeInfo;
begin
  Result := TXBridgeInfo.Create;
  Add(Result);
end;

function TXBridgeInfoList.IsDecalInList(Decal: TXDecal): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to Count - 1 do
    if GetBridgeInfo(I).Decal = Decal then
    begin
      Result := True;
      Exit;
    end;
end;

{ @routine $71A0C8 TXGlobalMapGenerator_Create }
constructor TXGlobalMapGenerator.Create;
begin
  inherited Create;
  FProject := nil;
  TileCoverFileName := '';
  HeightDataFileName := '';
  SurfaceFileName := '';
  DepthDataFileName := '';
  TileSmoothListFileName := '';
  TownTypesFileName := '';
  FractionsFileName := '';
  GlobalCoverFileName := '';
  DecalPositionsFileName := '';
  UnpreparedRiversFileName := '';
  RiverMapFileName := '';
  ForestPatternsFileName := '';
  ForestMapFileName := '';
  TileChallengeFileName := '';
  ForestTileChallengeFileName := '';
  RiverKeyPointsFileName := '';
  OutputDataFileName := '';
  MinHeight := 0;
  MaxHeight := 0;
  MaxDepth := 0;
  MapWidth := 512;
  MapHeight := 512;
  SharpFactor := 0;
  SmoothPasses := 0;
  TileSmoothPasses := 0;
  TownFailCount := 0;
  TownPlayerName := '';
  TownPlayerRace := '';
  ForestPlayerName := '';
  ForestPlayerRace := '';
  BridgePlayerName := '';
  BridgePlayerRace := '';
  TownRoadName := '';
  VillageRoadName := '';
  IsAddWater := False;
  IsGenerateTerrain := True;
  IsAddPatterns := True;
  IsAddTowns := True;
  IsAddRoads := True;
  IsAddRivers := True;
  IsResetHeightField := True;
  IsAddForest := True;
  NoIntersect := False;
  UpdateTerrain := True;
  LoadRivers := False;
  GetRiverPoints := False;
  RoadFactor := 3.4e+38;
  WaterBlocks := 1;
  WaterOffset := 0;
  WaterSmoothPasses := 0;
  WaterSmoothFactor := 0;
  WaterSmoothRadius := 0;
  RiverPointsDistance := 3.4e+38;
  WaterCollisionTag := 0;
  RiverMinPlateauRadius := 0;
  RiverPlateauFactor := 0;
  RiverDepthFactor := 0;
  RiverSmRadiusFactor := 0;
  RiverSmPassesFactor := 0;
  TileChallengeFactor := 0;
  FieldsRedColor := 0;
  TownSmoothRadiusFactor := 0;
  TownSmoothFactor := 0;
  TownSmoothPasses := 0;
  StraightRoadDistance := 0;
  MinBridgeDistance := 3.4e+38;
  RoadFailCount := 0;
  BridgeCollapseDist := 0;
  MinBridgeAngle := 0;
  RiverDecalCurve := 3.4e+38;
  RoadWaterFactor := 0;
  RoadTerrainMaxAngle := 90;
  Seed := System.Random(High(Integer));
  SetLength(HeightMap, MapWidth + 1, MapHeight + 1);
  SetLength(SurfaceMap, MapWidth + 1, MapHeight + 1);
  SetLength(AngleMap, MapWidth, MapHeight);
  SetLength(WaterMap, MapWidth, MapHeight);
  SetLength(ColorMap, MapWidth, MapHeight);
  SetLength(ForestMap, MapWidth, MapHeight);
  SetLength(RiverMap, MapWidth, MapHeight);
  SetLength(PatternMap, MapWidth, MapHeight);
  SetLength(RiverMask, MapWidth, MapHeight);
  SetLength(OffsetMap, MapWidth + 1, MapHeight + 1);
  TileSchemes := TXTileMapSchemesList.Create;
  TileSmoothing := TXTileSmoothList.Create;
  TownTypes := TXTownTypeCollection.Create;
  Fractions := TXFractionList.Create;
  Towns := TXTownList.Create;
  GlobalCover := TXGlobalTileList.Create;
  FForestPlayer := nil;
  FBridgePlayer := nil;
  TownIndices := TIntegerList.Create;
  ForestIndices := TIntegerList.Create;
  RiverPoints := TAffineVectorList.Create;
  RoadPoints := TAffineVectorList.Create;
  DecalPositions := TPersistentObjectList.Create;
  RiverColor := 0;
  EndRiverColor := 0;
  BgColor := 0;
  UnrecognizedColor := 0;
  RiverColors := TXRiverColorList.Create;
  RiverKeyPoints := TXRiverKeyPointsList.Create;
  Bridges := TXBridgeInfoList.Create;
  FirstRiver := -1;
  LastRiver := -1;
  FWaterMinY := 0;
  FWaterMaxY := 0;
  LastBridge := -1;
  LastRoad := -1;
  ColorPatterns := TXColorPatternsList.Create;
  TileChallenges := TXTileChallengeList.Create;
  ForestChallenges := TXTileChallengeList.Create;
  FBitMap := Graphics.TBitmap.Create;
end;
{ @end $71A0C8 }

destructor TXGlobalMapGenerator.Destroy;
begin
  TileSchemes.Destroy;
  TileSmoothing.Destroy;
  TownTypes.Destroy;
  Fractions.Destroy;
  Towns.Destroy;
  GlobalCover.Destroy;
  TownIndices.Destroy;
  ForestIndices.Destroy;
  RiverPoints.Destroy;
  RoadPoints.Destroy;
  DecalPositions.Destroy;
  RiverColors.Destroy;
  RiverKeyPoints.Destroy;
  Bridges.Destroy;
  ColorPatterns.Destroy;
  TileChallenges.Destroy;
  ForestChallenges.Destroy;
  BitMap.Destroy;
  SetLength(HeightMap, 0);
  SetLength(SurfaceMap, 0);
  SetLength(AngleMap, 0);
  SetLength(WaterMap, 0);
  SetLength(ColorMap, 0);
  SetLength(ForestMap, 0);
  SetLength(RiverMap, 0);
  SetLength(PatternMap, 0);
  SetLength(RiverMask, 0);
  SetLength(OffsetMap, 0);
  inherited Destroy;
end;

{ @routine $71A64C TXGlobalMapGenerator_SetProject }
procedure TXGlobalMapGenerator.SetProject(Value: TObject);
begin
  FProject := Value;
  TileSmoothing.Project := Value;
  TownTypes.Project := Value;
  Fractions.Project := Value;
  GlobalCover.Project := Value;
  TileChallenges.Project := Value;
  ForestChallenges.Project := Value;
  TXDecalSetManager(TXProject(FProject).DecalSetManager).GlobalMapGenerator := Self;
  TrackNodes := TXProject(FProject).FMap.FWorld.FTrackNodes.GetActiveTrackNodeList;
end;
{ @end $71A64C }

{ @routine $71A6AC TXGlobalMapGenerator_GetTerrain }
function TXGlobalMapGenerator.GetTerrain: TXTerrain;
begin
  if Assigned(Project) then Result := TXProject(FProject).GetTerrain else Result := nil;
end;
{ @end $71A6AC }

{ @routine $71A6C0 TXGlobalMapGenerator_GetDecalSetManager }
function TXGlobalMapGenerator.GetDecalSetManager: TXDecalSetManager;
begin
  Result := TXDecalSetManager(TXProject(FProject).DecalSetManager);
end;
{ @end $71A6C0 }

{ @routine $71A6CC TXGlobalMapGenerator_LoadFromFile }
procedure TXGlobalMapGenerator.LoadFromFile(const FileName: AnsiString);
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
{ @end $71A6CC }

{ @routine $71A72C TXGlobalMapGenerator_LoadFromStream }
procedure TXGlobalMapGenerator.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Red, Green, Blue: Integer;
begin
  if Assigned(Stream) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromStream(Stream);
    if Parser.GetCount > 0 then
    begin
      Node := Parser.GetSection(0);
      TileCoverFileName := Node.ReadAsString('TileCoverFileName', '');
      HeightDataFileName := Node.ReadAsString('HeightDataFileName', '');
      SurfaceFileName := Node.ReadAsString('SurfaceFileName', '');
      DepthDataFileName := Node.ReadAsString('DepthDataFileName', '');
      TileSmoothListFileName := Node.ReadAsString('TileSmoothListFileName', '');
      TownTypesFileName := Node.ReadAsString('TownTypesFileName', '');
      FractionsFileName := Node.ReadAsString('FractionsFileName', '');
      GlobalCoverFileName := Node.ReadAsString('GlobalCoverFileName', '');
      DecalPositionsFileName := Node.ReadAsString('DecalPositionsFileName', '');
      UnpreparedRiversFileName := Node.ReadAsString('UnpreparedRiversFileName', '');
      RiverMapFileName := Node.ReadAsString('RiverMapFileName', '');
      ForestPatternsFileName := Node.ReadAsString('ForestPatternsFileName', '');
      ForestMapFileName := Node.ReadAsString('ForestMapFileName', '');
      TileChallengeFileName := Node.ReadAsString('TileChallengeFileName', '');
      ForestTileChallengeFileName := Node.ReadAsString('ForestTileChallengeFileName', '');
      RiverKeyPointsFileName := Node.ReadAsString('RiverKeyPointsFileName', '');
      OutputDataFileName := Node.ReadAsString('OutputDataFileName', '');
      MinHeight := Node.ReadAsSingle('MinHeight', 0.0);
      MaxHeight := Node.ReadAsSingle('MaxHeight', 0.0);
      MaxDepth := Node.ReadAsSingle('MaxDepth', 0.0);
      MapWidth := Node.ReadAsInteger('MapWidth', 0);
      MapHeight := Node.ReadAsInteger('MapHeight', 0);
      SharpFactor := Node.ReadAsSingle('SharpFactor', SharpFactor);
      SmoothPasses := Node.ReadAsInteger('SmoothPasses', SmoothPasses);
      TileSmoothPasses := Node.ReadAsInteger('TileSmoothPasses', TileSmoothPasses);
      TownFailCount := Node.ReadAsInteger('TownFailCount', TownFailCount);
      TownPlayerName := Node.ReadAsString('TownPlayerName', TownPlayerName);
      TownPlayerRace := Node.ReadAsString('TownPlayerRace', TownPlayerRace);
      ForestPlayerName := Node.ReadAsString('ForestPlayerName', ForestPlayerName);
      ForestPlayerRace := Node.ReadAsString('ForestPlayerRace', ForestPlayerRace);
      BridgePlayerName := Node.ReadAsString('BridgePlayerName', BridgePlayerName);
      BridgePlayerRace := Node.ReadAsString('BridgePlayerRace', BridgePlayerRace);
      TownRoadName := Node.ReadAsString('TownRoadName', TownRoadName);
      VillageRoadName := Node.ReadAsString('VillageRoadName', VillageRoadName);
      IsAddWater := Node.ReadAsBoolean('IsAddWater', IsAddWater);
      IsGenerateTerrain := Node.ReadAsBoolean('IsGenerateTerrain', IsGenerateTerrain);
      IsAddPatterns := Node.ReadAsBoolean('IsAddPatterns', IsAddPatterns);
      IsAddTowns := Node.ReadAsBoolean('IsAddTowns', IsAddTowns);
      IsAddRoads := Node.ReadAsBoolean('IsAddRoads', IsAddRoads);
      IsAddRivers := Node.ReadAsBoolean('IsAddRivers', IsAddRivers);
      IsResetHeightField := Node.ReadAsBoolean('IsResetHeightField', IsResetHeightField);
      IsAddForest := Node.ReadAsBoolean('IsAddForest', IsAddForest);
      NoIntersect := Node.ReadAsBoolean('NoIntersect', NoIntersect);
      UpdateTerrain := Node.ReadAsBoolean('UpdateTerrain', UpdateTerrain);
      LoadRivers := Node.ReadAsBoolean('LoadRivers', LoadRivers);
      GetRiverPoints := Node.ReadAsBoolean('GetRiverPoints', GetRiverPoints);
      RoadFactor := Node.ReadAsSingle('RoadFactor', RoadFactor);
      WaterBlocks := Node.ReadAsInteger('WaterBlocks', WaterBlocks);
      WaterOffset := Node.ReadAsSingle('WaterOffset', WaterOffset);
      WaterSmoothPasses := Node.ReadAsInteger('WaterSmoothPasses', WaterSmoothPasses);
      WaterSmoothFactor := Node.ReadAsSingle('WaterSmoothFactor', WaterSmoothFactor);
      WaterSmoothRadius := Node.ReadAsSingle('WaterSmoothRadius', WaterSmoothRadius);
      RiverPointsDistance := Node.ReadAsSingle('RiverPointsDistance', RiverPointsDistance);
      WaterCollisionTag := Node.ReadAsInteger('WaterCollisionTag', WaterCollisionTag);
      RiverMinPlateauRadius := Node.ReadAsSingle('RiverMinPlateauRadius', RiverMinPlateauRadius);
      RiverPlateauFactor := Node.ReadAsSingle('RiverPlateauFactor', RiverPlateauFactor);
      RiverDepthFactor := Node.ReadAsSingle('RiverDepthFactor', RiverDepthFactor);
      RiverSmRadiusFactor := Node.ReadAsSingle('RiverSmRadiusFactor', RiverSmRadiusFactor);
      RiverSmPassesFactor := Node.ReadAsSingle('RiverSmPassesFactor', RiverSmPassesFactor);
      TileChallengeFactor := Node.ReadAsSingle('TileChallengeFactor', TileChallengeFactor);
      FieldsRedColor := Node.ReadAsInteger('FieldsRedColor', FieldsRedColor);
      TownSmoothRadiusFactor := Node.ReadAsSingle('TownSmoothRadiusFactor', TownSmoothRadiusFactor);
      TownSmoothFactor := Node.ReadAsSingle('TownSmoothFactor', TownSmoothFactor);
      TownSmoothPasses := Node.ReadAsInteger('TownSmoothPasses', TownSmoothPasses);
      StraightRoadDistance := Node.ReadAsSingle('StraightRoadDistance', StraightRoadDistance);
      MinBridgeDistance := Node.ReadAsSingle('MinBridgeDistance', MinBridgeDistance);
      RoadFailCount := Node.ReadAsInteger('RoadFailCount', RoadFailCount);
      BridgeCollapseDist := Node.ReadAsSingle('BridgeCollapseDist', BridgeCollapseDist);
      MinBridgeAngle := Node.ReadAsSingle('MinBridgeAngle', MinBridgeAngle);
      RiverDecalCurve := Node.ReadAsSingle('RiverDecalCurve', RiverDecalCurve);
      RoadWaterFactor := Node.ReadAsSingle('RoadWaterFactor', RoadWaterFactor);
      RoadTerrainMaxAngle := Node.ReadAsSingle('RoadTerrainMaxAngle', RoadTerrainMaxAngle);
      Red := Node.ReadAsInteger('RiverColor.Red', 0);
      Green := Node.ReadAsInteger('RiverColor.Green', 0);
      Blue := Node.ReadAsInteger('RiverColor.Blue', 0);
      RiverColor := Red + (Green shl 8) + (Blue shl 16);
      Red := Node.ReadAsInteger('EndRiverColor.Red', 0);
      Green := Node.ReadAsInteger('EndRiverColor.Green', 0);
      Blue := Node.ReadAsInteger('EndRiverColor.Blue', 0);
      EndRiverColor := Red + (Green shl 8) + (Blue shl 16);
      Red := Node.ReadAsInteger('BgColor.Red', 0);
      Green := Node.ReadAsInteger('BgColor.Green', 0);
      Blue := Node.ReadAsInteger('BgColor.Blue', 0);
      BgColor := Red + (Green shl 8) + (Blue shl 16);
      Red := Node.ReadAsInteger('UnrecognizedColor.Red', 0);
      Green := Node.ReadAsInteger('UnrecognizedColor.Green', 0);
      Blue := Node.ReadAsInteger('UnrecognizedColor.Blue', 0);
      UnrecognizedColor := Red + (Green shl 8) + (Blue shl 16);
      RiverColors.Clean;
      Node := Node.GetChild('RiverColors');
      if Assigned(Node) then RiverColors.LoadFromStruct(Node);
    end;
    Parser.Free;
  end;
end;
{ @end $71A72C }

procedure TXGlobalMapGenerator.SaveToFile(const FileName: AnsiString);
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

procedure TXGlobalMapGenerator.SaveToStream(Stream: TStream);
var
  Root, Child: TOSWParserStruct;
  I, Red, Green, Blue: Integer;
begin
  if Stream = nil then Exit;
  with TOSWParserEx.Create do
  begin
    Root := AddSection(nil, '', '', '');
    with Root do
    begin
      WriteAsString('TileCoverFileName', TileCoverFileName);
      WriteAsString('HeightDataFileName', HeightDataFileName);
      WriteAsString('SurfaceFileName', SurfaceFileName);
      WriteAsString('DepthDataFileName', DepthDataFileName);
      WriteAsString('TileSmoothListFileName', TileSmoothListFileName);
      WriteAsString('TownTypesFileName', TownTypesFileName);
      WriteAsString('FractionsFileName', FractionsFileName);
      WriteAsString('GlobalCoverFileName', GlobalCoverFileName);
      WriteAsString('DecalPositionsFileName', DecalPositionsFileName);
      WriteAsString('UnpreparedRiversFileName', UnpreparedRiversFileName);
      WriteAsString('RiverMapFileName', RiverMapFileName);
      WriteAsString('ForestPatternsFileName', ForestPatternsFileName);
      WriteAsString('ForestMapFileName', ForestMapFileName);
      WriteAsString('TileChallengeFileName', TileChallengeFileName);
      WriteAsString('ForestTileChallengeFileName', ForestTileChallengeFileName);
      WriteAsString('RiverKeyPointsFileName', RiverKeyPointsFileName);
      WriteAsString('OutputDataFileName', OutputDataFileName);
      WriteAsSingle('MinHeight', MinHeight);
      WriteAsSingle('MaxHeight', MaxHeight);
      WriteAsSingle('MaxDepth', MaxDepth);
      WriteAsInteger('MapWidth', MapWidth);
      WriteAsInteger('MapHeight', MapHeight);
      WriteAsSingle('SharpFactor', SharpFactor);
      WriteAsInteger('SmoothPasses', SmoothPasses);
      WriteAsInteger('TileSmoothPasses', TileSmoothPasses);
      WriteAsInteger('TownFailCount', TownFailCount);
      WriteAsString('TownPlayerName', TownPlayerName);
      WriteAsString('TownPlayerRace', TownPlayerRace);
      WriteAsString('ForestPlayerName', ForestPlayerName);
      WriteAsString('ForestPlayerRace', ForestPlayerRace);
      WriteAsString('BridgePlayerName', BridgePlayerName);
      WriteAsString('BridgePlayerRace', BridgePlayerRace);
      WriteAsString('TownRoadName', TownRoadName);
      WriteAsString('VillageRoadName', VillageRoadName);
      WriteAsBoolean('IsAddWater', IsAddWater);
      WriteAsBoolean('IsGenerateTerrain', IsGenerateTerrain);
      WriteAsBoolean('IsAddPatterns', IsAddPatterns);
      WriteAsBoolean('IsAddTowns', IsAddTowns);
      WriteAsBoolean('IsAddRoads', IsAddRoads);
      WriteAsBoolean('IsAddRivers', IsAddRivers);
      WriteAsBoolean('IsResetHeightField', IsResetHeightField);
      WriteAsBoolean('IsAddForest', IsAddForest);
      WriteAsBoolean('NoIntersect', NoIntersect);
      WriteAsBoolean('UpdateTerrain', UpdateTerrain);
      WriteAsBoolean('LoadRivers', LoadRivers);
      WriteAsBoolean('GetRiverPoints', GetRiverPoints);
      WriteAsSingle('RoadFactor', RoadFactor);
      WriteAsInteger('WaterBlocks', WaterBlocks);
      WriteAsSingle('WaterOffset', WaterOffset);
      WriteAsInteger('WaterSmoothPasses', WaterSmoothPasses);
      WriteAsSingle('WaterSmoothFactor', WaterSmoothFactor);
      WriteAsSingle('WaterSmoothRadius', WaterSmoothRadius);
      WriteAsSingle('RiverPointsDistance', RiverPointsDistance);
      WriteAsInteger('WaterCollisionTag', WaterCollisionTag);
      WriteAsSingle('RiverMinPlateauRadius', RiverMinPlateauRadius);
      WriteAsSingle('RiverPlateauFactor', RiverPlateauFactor);
      WriteAsSingle('RiverDepthFactor', RiverDepthFactor);
      WriteAsSingle('RiverSmRadiusFactor', RiverSmRadiusFactor);
      WriteAsSingle('RiverSmPassesFactor', RiverSmPassesFactor);
      WriteAsSingle('TileChallengeFactor', TileChallengeFactor);
      WriteAsInteger('FieldsRedColor', FieldsRedColor);
      WriteAsSingle('TownSmoothRadiusFactor', TownSmoothRadiusFactor);
      WriteAsSingle('TownSmoothFactor', TownSmoothFactor);
      WriteAsSingle('TownSmoothPasses', TownSmoothPasses);
      WriteAsSingle('StraightRoadDistance', StraightRoadDistance);
      WriteAsSingle('MinBridgeDistance', MinBridgeDistance);
      WriteAsInteger('RoadFailCount', RoadFailCount);
      WriteAsSingle('BridgeCollapseDist', BridgeCollapseDist);
      WriteAsSingle('MinBridgeAngle', MinBridgeAngle);
      WriteAsSingle('RiverDecalCurve', RiverDecalCurve);
      WriteAsSingle('RoadWaterFactor', RoadWaterFactor);
      WriteAsSingle('RoadTerrainMaxAngle', RoadTerrainMaxAngle);
      Red := RiverColor mod 256;
      Green := (RiverColor mod 65536) div 256;
      Blue := RiverColor div 65536;
      WriteAsInteger('RiverColor.Red', Red);
      WriteAsInteger('RiverColor.Green', Green);
      WriteAsInteger('RiverColor.Blue', Blue);
      Red := EndRiverColor mod 256;
      Green := (EndRiverColor mod 65536) div 256;
      Blue := EndRiverColor div 65536;
      WriteAsInteger('EndRiverColor.Red', Red);
      WriteAsInteger('EndRiverColor.Green', Green);
      WriteAsInteger('EndRiverColor.Blue', Blue);
      Red := BgColor mod 256;
      Green := (BgColor mod 65536) div 256;
      Blue := BgColor div 65536;
      WriteAsInteger('BgColor.Red', Red);
      WriteAsInteger('BgColor.Green', Green);
      WriteAsInteger('BgColor.Blue', Blue);
      Red := UnrecognizedColor mod 256;
      Green := (UnrecognizedColor mod 65536) div 256;
      Blue := UnrecognizedColor div 65536;
      WriteAsInteger('UnrecognizedColor.Red', Red);
      WriteAsInteger('UnrecognizedColor.Green', Green);
      WriteAsInteger('UnrecognizedColor.Blue', Blue);
    end;
    Root := Root.AddChild('RiverColors');
    for I := 0 to RiverColors.Count - 1 do
      with RiverColors.GetRiverColor(I) do
      begin
        Child := Root.AddChild('*');
        Child.WriteAsInteger('MinWidth', MinWidth);
        Child.WriteAsInteger('MaxWidth', MaxWidth);
        Red := Color mod 256;
        Green := (Color mod 65536) div 256;
        Blue := Color div 65536;
        Child.WriteAsInteger('Color.Red', Red);
        Child.WriteAsInteger('Color.Green', Green);
        Child.WriteAsInteger('Color.Blue', Blue);
      end;
    SaveToStream(Stream);
    Free;
  end;
end;

{ @routine $71B8DC TXGlobalMapGenerator_GetRiverMapValue }
function TXGlobalMapGenerator.GetRiverMapValue(X, Y: Integer): Integer;
begin
  if IsInRange(X, 0, MapWidth - 1) and IsInRange(Y, 0, MapHeight - 1) then
    Result := RiverMap[X, Y] else Result := -1;
end;
{ @end $71B8DC }

procedure TXGlobalMapGenerator.SetRiverMapValue(X, Y, Value: Integer);
begin
  if IsInRange(X, 0, MapWidth - 1) and IsInRange(Y, 0, MapHeight - 1) then
    RiverMap[X, Y] := Value;
end;

function TXGlobalMapGenerator.GetHeightData(X, Y: Integer): Single;
begin
  if IsInRange(X, 0, MapWidth) and IsInRange(Y, 0, MapHeight) then
    Result := HeightMap[X, Y]
  else Result := 0;
end;

function TXGlobalMapGenerator.GetWaterMapValue(X, Y: Integer): Boolean;
begin
  if IsInRange(X, 0, MapWidth) and IsInRange(Y, 0, MapHeight) then
    Result := WaterMap[X, Y]
  else Result := True;
end;

function TXGlobalMapGenerator.GetAngleMapValue(X, Y: Integer): Single;
begin
  if IsInRange(X, 0, MapWidth) and IsInRange(Y, 0, MapHeight) then
    Result := AngleMap[X, Y]
  else Result := 0;
end;

function TXGlobalMapGenerator.GetPatternMapValue(X, Y: Integer): Boolean;
begin
  if (X > -1) and (X <= High(PatternMap)) and (Y > -1) and (Y <= High(PatternMap[0])) then
    Result := PatternMap[X, Y]
  else Result := True;
end;

procedure TXGlobalMapGenerator.SetPatternMapValue(X, Y: Integer; Value: Boolean);
begin
  if (X > -1) and (X <= High(PatternMap)) and (Y > -1) and (Y <= High(PatternMap[0])) then
    PatternMap[X, Y] := Value;
end;

procedure TXGlobalMapGenerator.FindTileIndicesByNames;
var
  I, J, K: Integer;
  Season: TXSeasonType;
begin
  Season := TXProject(Project).Map.SeasonSet.DefaultIndex;
  for I := 0 to TileMapSchemes.Count - 1 do
    for J := 0 to TileMapSchemes.GetTileMapSchemesItem(I).HeightTileZones.Count - 1 do
    begin
      with TileMapSchemes.GetTileMapSchemesItem(I).HeightTileZones.GetHeightZoneItem(J).BaseTiles do
        for K := 0 to Count - 1 do
          GetBaseTileItem(K).TileIndex := TXProject(Project).Map.SeasonSet.GetSeason(Season).FindTileBlock(GetBaseTileItem(K).TileName);
      with TileMapSchemes.GetTileMapSchemesItem(I).HeightTileZones.GetHeightZoneItem(J).AngleTiles do
        for K := 0 to Count - 1 do
          GetAngleTileItem(K).TileIndex := TXProject(Project).Map.SeasonSet.GetSeason(Season).FindTileBlock(GetAngleTileItem(K).TileName);
    end;
end;

procedure TXGlobalMapGenerator.FindPatternsByNames;
var
  I, J, K: Integer;
begin
  for I := 0 to ForestPatterns.Count - 1 do
  begin
    for J := 0 to ForestPatterns.GetColorPatternsItem(I).PatternLayers.Count - 1 do
      for K := 0 to ForestPatterns.GetColorPatternsItem(I).PatternLayers.GetPatternLayer(J).Patterns.Count - 1 do
        with ForestPatterns.GetColorPatternsItem(I).PatternLayers.GetPatternLayer(J).Patterns.GetPatternFreq(K) do
          ResolvedPattern := TXProject(Project).Resource.PatternCollection.GetPatternByName(PatternName);
    for J := 0 to ForestPatterns.GetColorPatternsItem(I).BorderPatterns.Count - 1 do
      with ForestPatterns.GetColorPatternsItem(I).BorderPatterns.GetPatternFreq(J) do
        ResolvedPattern := TXProject(Project).Resource.PatternCollection.GetPatternByName(PatternName);
  end;
end;

procedure TXGlobalMapGenerator.Initialize;
begin
  FindTileIndicesByNames;
  FindPatternsByNames;
end;

procedure TXGlobalMapGenerator.InitializePlayers;
var
  I: Integer;
  Player: TXPlayer;
begin
  if IsAddTowns then
    for I := 0 to Fractions.Count - 1 do
    begin
      Player := TXProject(Project).Players.GetPlayerByName(Fractions.GetFraction(I).PlayerName);
      if not Assigned(Player) then
        with TXProject(Project).Players do
        begin
          Player := Add;
          Player.FCurrentPlayerName := Fractions.GetFraction(I).PlayerName;
          Player.SetPlayerRace(GetRaces.FindRaceByName(TownPlayerRace));
        end
      else Player.DestroyGameObjects;
    end;
  ForestPlayer := TXProject(Project).Players.GetPlayerByName(ForestPlayerName);
  if not Assigned(ForestPlayer) then
    with TXProject(Project).Players do
    begin
      ForestPlayer := Add;
      ForestPlayer.FCurrentPlayerName := ForestPlayerName;
      ForestPlayer.SetPlayerRace(GetRaces.FindRaceByName(ForestPlayerRace));
    end
  else ForestPlayer.DestroyGameObjects;
  BridgePlayer := TXProject(Project).Players.GetPlayerByName(BridgePlayerName);
  if not Assigned(BridgePlayer) then
    with TXProject(Project).Players do
    begin
      BridgePlayer := Add;
      BridgePlayer.FCurrentPlayerName := BridgePlayerName;
      BridgePlayer.SetPlayerRace(GetRaces.FindRaceByName(BridgePlayerRace));
    end
  else BridgePlayer.DestroyGameObjects;
end;

procedure TXGlobalMapGenerator.Prepare;
var
  X, Y: Integer;
begin
  TLog('Initialization...');
  if Assigned(Project) then
  begin
    with TXProject(Project) do
    begin
      EditManager.FPickedObjects.ClearPickedObjects;
      TXTerrainBorders(GetTerrain.Borders).SetEnabled(False);
      if IsAddRoads or IsAddRivers then GetDecalManager.Clear;
      GetRenderTree.PatternMask.Clear;
      Map.World.ClearTags;
    end;
    if (MapWidth <> TXProject(Project).GetTerrain.Width) or (MapHeight <> TXProject(Project).GetTerrain.Height) then
      TXProject(Project).NewGameMap(MapWidth, MapHeight, 0, 0);
    if (High(HeightMap) <> MapWidth) or (Length(HeightMap) = 0) or (High(HeightMap[0]) <> MapHeight) then SetLength(HeightMap, MapWidth + 1, MapHeight + 1);
    if (High(SurfaceMap) <> MapWidth) or (Length(SurfaceMap) = 0) or (High(SurfaceMap[0]) <> MapHeight) then SetLength(SurfaceMap, MapWidth + 1, MapHeight + 1);
    if (High(AngleMap) <> MapWidth) or (Length(AngleMap) = 0) or (High(AngleMap[0]) <> MapHeight) then SetLength(AngleMap, MapWidth + 1, MapHeight + 1);
    if (High(WaterMap) <> MapWidth) or (Length(WaterMap) = 0) or (High(WaterMap[0]) <> MapHeight) then SetLength(WaterMap, MapWidth + 1, MapHeight + 1);
    if (Length(ColorMap) <> MapWidth) or ((MapWidth > 0) and (Length(ColorMap[0]) <> MapHeight)) then SetLength(ColorMap, MapWidth, MapHeight);
    if (Length(ForestMap) <> MapWidth) or ((MapWidth > 0) and (Length(ForestMap[0]) <> MapHeight)) then SetLength(ForestMap, MapWidth, MapHeight);
    if (Length(RiverMap) <> MapWidth) or ((MapWidth > 0) and (Length(RiverMap[0]) <> MapHeight)) then SetLength(RiverMap, MapWidth, MapHeight);
    if (Length(PatternMap) <> MapWidth) or ((MapWidth > 0) and (Length(PatternMap[0]) <> MapHeight)) then SetLength(PatternMap, MapWidth, MapHeight);
    if (Length(RiverMask) <> MapWidth) or ((MapWidth > 0) and (Length(RiverMask[0]) <> MapHeight)) then SetLength(RiverMask, MapWidth, MapHeight);
    if (High(OffsetMap) <> MapWidth) or (Length(OffsetMap) = 0) or (High(OffsetMap[0]) <> MapHeight) then SetLength(OffsetMap, MapWidth + 1, MapHeight + 1);
    if IsGenerateTerrain then
    begin
      for X := 0 to High(HeightMap) - 1 do
        for Y := 0 to High(HeightMap[0]) - 1 do
          HeightMap[X, Y] := 0;
      for X := 0 to High(SurfaceMap) - 1 do
        for Y := 0 to High(SurfaceMap[0]) - 1 do
          SurfaceMap[X, Y] := 0;
      for X := 0 to High(AngleMap) - 1 do
        for Y := 0 to High(AngleMap[0]) - 1 do
          AngleMap[X, Y] := 0;
    end;
    for X := 0 to High(WaterMap) - 1 do
      for Y := 0 to High(WaterMap[0]) - 1 do
        WaterMap[X, Y] := False;
    for X := 0 to High(ColorMap) - 1 do
      for Y := 0 to High(ColorMap[0]) - 1 do
        ColorMap[X, Y] := NullVector;
    if IsAddRivers or IsAddTowns or IsAddRoads or IsAddForest then
      for X := 0 to High(PatternMap) - 1 do
        for Y := 0 to High(PatternMap[0]) - 1 do
          PatternMap[X, Y] := False;
    if IsAddForest then
      for X := 0 to High(ForestMap) - 1 do
        for Y := 0 to High(ForestMap[0]) - 1 do
          ForestMap[X, Y] := False;
    if IsAddRivers or IsAddTowns then
      for X := 0 to High(RiverMap) - 1 do
        for Y := 0 to High(RiverMap[0]) - 1 do
          RiverMap[X, Y] := -1;
    for X := 0 to High(RiverMask) - 1 do
      for Y := 0 to High(RiverMask[0]) - 1 do
        RiverMask[X, Y] := False;
    for X := 0 to High(OffsetMap) - 1 do
      for Y := 0 to High(OffsetMap[0]) - 1 do
        OffsetMap[X, Y] := 0;
  end;
  LoadData;
  Initialize;
  InitializePlayers;
  if IsAddTowns then AllTowns.Clean;
  if IsAddRoads then TownTrackNodes.Clean;
  TXProject(Project).Map.WaterFields.Reset;
  BridgeInfoList.Clean;
  RiverKeyPoints.Clean;
  RiverDecalFirstInd := -1;
  RiverDecalLastInd := -1;
end;

procedure TXGlobalMapGenerator.UnPrepare;
begin
  SetLength(HeightMap, 0);
  SetLength(SurfaceMap, 0);
  SetLength(AngleMap, 0);
  SetLength(WaterMap, 0);
  SetLength(ColorMap, 0);
  SetLength(ForestMap, 0);
  SetLength(RiverMap, 0);
  SetLength(PatternMap, 0);
  SetLength(RiverMask, 0);
  SetLength(OffsetMap, 0);
end;

function TXGlobalMapGenerator.LoadBMPFromFile(const FileName: AnsiString): Boolean;
var
  JpegImage: TJPEGImage;
begin
  JpegImage := TJPEGImage.Create;
  BitMap.Width := 0;
  BitMap.Height := 0;
  if ExtractFileExt(FileName) = '.bmp' then
  begin
    if FileStreamExists(ExtractFilePath(Application.ExeName) + FileName) then
      BitMap.LoadFromFile(ExtractFilePath(Application.ExeName) + FileName)
    else
    begin
      JpegImage.Destroy;
      Result := False;
      Exit;
    end;
  end
  else if FileStreamExists(ExtractFilePath(Application.ExeName) + FileName) then
  begin
    JpegImage.LoadFromFile(ExtractFilePath(Application.ExeName) + FileName);
    BitMap.Assign(JpegImage);
  end
  else
  begin
    JpegImage.Destroy;
    Result := False;
    Exit;
  end;
  Result := True;
  JpegImage.Destroy;
end;

function TXGlobalMapGenerator.GetPixelFromBitmap(Image: TBitmap; X, Y: Single): Single;
var
  Left, Right, Top, Bottom: Single;
  X0, X1, Y0, Y1: Integer;
begin
  X0 := OSWGeometry.Floor(X);
  X1 := X0 + 1;
  Y0 := OSWGeometry.Floor(Y);
  Y1 := Y0 + 1;
{$IFDEF FPC}
  Top := GlobalFastGetPixel(Image, X0, Y0);
  Bottom := GlobalFastGetPixel(Image, X0, Y1);
  Left := Top + (Bottom - Top) * (Y - Y0);
  Top := GlobalFastGetPixel(Image, X1, Y0);
  Bottom := GlobalFastGetPixel(Image, X1, Y1);
{$ELSE}
  Top := Image.Canvas.Pixels[X0, Y0];
  Bottom := Image.Canvas.Pixels[X0, Y1];
  Left := Top + (Bottom - Top) * (Y - Y0);
  Top := Image.Canvas.Pixels[X1, Y0];
  Bottom := Image.Canvas.Pixels[X1, Y1];
{$ENDIF}
  Right := Top + (Bottom - Top) * (Y - Y0);
  Result := Left + (Right - Left) * (X - X0);
end;

procedure TXGlobalMapGenerator.LoadHeightMapFromImage;
var
  Level, X0, Y0, X1, Y1: Single;
  X, Y, I, J, Count, Peak, PixVal: Integer;
{$IFDEF FPC}
  View: TGlobalFastBitmap;
  function FastSample(SX, SY: Single): Single;
  var
    LX0, LX1, LY0, LY1: Integer;
    LTop, LBottom, LLeft, LRight: Single;
  begin
    LX0 := OSWGeometry.Floor(SX);
    LX1 := LX0 + 1;
    LY0 := OSWGeometry.Floor(SY);
    LY1 := LY0 + 1;
    LTop := GlobalFastBitmapGetPixel(View, LX0, LY0);
    LBottom := GlobalFastBitmapGetPixel(View, LX0, LY1);
    LLeft := LTop + (LBottom - LTop) * (SY - LY0);
    LTop := GlobalFastBitmapGetPixel(View, LX1, LY0);
    LBottom := GlobalFastBitmapGetPixel(View, LX1, LY1);
    LRight := LTop + (LBottom - LTop) * (SY - LY0);
    Result := LLeft + (LRight - LLeft) * (SX - LX0);
  end;
{$ENDIF}
begin
  if LoadBMPFromFile(HeightDataFileName) then
  begin
{$IFDEF FPC}
    GlobalFastBitmapInit(View, BitMap, False);
    try
{$ENDIF}
    Peak := -10000;
    with BitMap do
      for X := 0 to Width - 1 do
        for Y := 0 to Height - 1 do
        begin
          PixVal := {$IFDEF FPC}GlobalFastBitmapGetPixel(View, X, Y){$ELSE}Canvas.Pixels[X, Y]{$ENDIF} div $010101;
          if PixVal > Peak then Peak := PixVal;
        end;
    for X := 0 to MapWidth - 1 do
      for Y := 0 to MapHeight - 1 do
      begin
        X0 := X * BitMap.Width / MapWidth;
        Y0 := Y * BitMap.Height / MapHeight;
        X1 := X0 + BitMap.Width / MapWidth;
        Y1 := Y0 + BitMap.Height / MapHeight;
        Level := 0;
        Count := 0;
        for I := OSWGeometry.Floor(X0) to OSWGeometry.Floor(X1) - 1 do
          for J := OSWGeometry.Floor(Y0) to OSWGeometry.Floor(Y1) - 1 do
          begin
            Level := Level + {$IFDEF FPC}GlobalFastBitmapGetPixel(View, I, J){$ELSE}BitMap.Canvas.Pixels[I, J]{$ENDIF} div $010101;
            Count := Count + 1;
          end;
        if Count > 0 then Level := Level / Count
        else
        begin
{$IFDEF FPC}
          Level := Level + FastSample(X0, Y0) + FastSample(X0, Y1) +
                   FastSample(X1, Y0) + FastSample(X1, Y1);
{$ELSE}
          Level := Level + GetPixelFromBitmap(BitMap, X0, Y0) + GetPixelFromBitmap(BitMap, X0, Y1) +
                   GetPixelFromBitmap(BitMap, X1, Y0) + GetPixelFromBitmap(BitMap, X1, Y1);
{$ENDIF}
          Level := Level / (4 * $010101);
        end;
        if Peak > 0 then
          HeightMap[X, Y] := MinHeight + (MaxHeight - MinHeight) * Level / Peak
        else
          HeightMap[X, Y] := MinHeight;
        // The native x87 comparison discards its flags.
        if Level = 0 then begin end;
      end;
{$IFDEF FPC}
    finally
      GlobalFastBitmapDone(View);
    end;
{$ENDIF}
    for X := 0 to MapWidth do HeightMap[X, MapHeight] := HeightMap[X, MapHeight - 1];
    for Y := 0 to MapHeight do HeightMap[MapWidth, Y] := HeightMap[MapWidth - 1, Y];
  end;
end;

procedure TXGlobalMapGenerator.SaveHeightMapToImage(const FileName: AnsiString);
var
  X, Y, Gray: Integer;
  Peak: Single;
{$IFDEF FPC}
  View: TGlobalFastBitmap;
{$ENDIF}
begin
  if ExtractFileExt(FileName) = '.bmp' then
  begin
{$IFDEF FPC}
    BitMap.PixelFormat := pf24bit;
{$ENDIF}
    BitMap.Width := MapWidth;
    BitMap.Height := MapHeight;
    Peak := -3.4e38;
    for X := 0 to MapWidth do
      for Y := 0 to MapHeight do
        if TXProject(Project).GetTerrain.TerrainData.GetHeightData(X, Y) > Peak then
          Peak := TXProject(Project).GetTerrain.TerrainData.GetHeightData(X, Y);
{$IFDEF FPC}
    GlobalFastBitmapInit(View, BitMap, True);
    try
      for X := 0 to MapWidth - 1 do
        for Y := 0 to MapHeight - 1 do
        begin
          if Peak > 0 then
            Gray := OSWGeometry.Floor(TXProject(Project).GetTerrain.TerrainData.GetHeightData(X, Y) * 255 / Peak)
          else
            Gray := 0;
          if Gray < 0 then Gray := 0 else if Gray > 255 then Gray := 255;
          GlobalFastBitmapSetPixel(View, X, MapHeight - 1 - Y, Gray * $010101);
        end;
    finally
      GlobalFastBitmapDone(View);
    end;
{$ELSE}
    for X := 0 to MapWidth - 1 do
      for Y := 0 to MapHeight - 1 do
        BitMap.Canvas.Pixels[X, MapHeight - 1 - Y] :=
          OSWGeometry.Floor(TXProject(Project).GetTerrain.TerrainData.GetHeightData(X, Y) * 255 / Peak) * $010101;
{$ENDIF}
    BitMap.SaveToFile(FileName);
  end;
end;

procedure TXGlobalMapGenerator.LoadDepthMapFromImage;
var
  Level, X0, Y0, X1, Y1: Single;
  X, Y, I, J, Count, Lowest, PixColor: Integer;
  AllWater: Boolean;
{$IFDEF FPC}
  View: TGlobalFastBitmap;
  function FastSample(SX, SY: Single): Single;
  var
    LX0, LX1, LY0, LY1: Integer;
    LTop, LBottom, LLeft, LRight: Single;
  begin
    LX0 := OSWGeometry.Floor(SX);
    LX1 := LX0 + 1;
    LY0 := OSWGeometry.Floor(SY);
    LY1 := LY0 + 1;
    LTop := GlobalFastBitmapGetPixel(View, LX0, LY0);
    LBottom := GlobalFastBitmapGetPixel(View, LX0, LY1);
    LLeft := LTop + (LBottom - LTop) * (SY - LY0);
    LTop := GlobalFastBitmapGetPixel(View, LX1, LY0);
    LBottom := GlobalFastBitmapGetPixel(View, LX1, LY1);
    LRight := LTop + (LBottom - LTop) * (SY - LY0);
    Result := LLeft + (LRight - LLeft) * (SX - LX0);
  end;
{$ENDIF}
begin
  if LoadBMPFromFile(DepthDataFileName) then
  begin
{$IFDEF FPC}
    GlobalFastBitmapInit(View, BitMap, False);
    try
{$ENDIF}
    Lowest := 256;
    with BitMap do
      for X := 0 to Width - 1 do
        for Y := 0 to Height - 1 do
        begin
          PixColor := {$IFDEF FPC}GlobalFastBitmapGetPixel(View, X, Y){$ELSE}Canvas.Pixels[X, Y]{$ENDIF};
          if (PixColor > 0) and (PixColor div $010101 < Lowest) then
            Lowest := PixColor div $010101;
        end;
    for X := 0 to MapWidth - 1 do
      for Y := 0 to MapHeight - 1 do
      begin
        X0 := X * BitMap.Width / MapWidth;
        Y0 := Y * BitMap.Height / MapHeight;
        X1 := X0 + BitMap.Width / MapWidth;
        Y1 := Y0 + BitMap.Height / MapHeight;
        Level := 0;
        Count := 0;
        AllWater := True;
        for I := OSWGeometry.Floor(X0) to OSWGeometry.Floor(X1) - 1 do
          for J := OSWGeometry.Floor(Y0) to OSWGeometry.Floor(Y1) - 1 do
          begin
            PixColor := {$IFDEF FPC}GlobalFastBitmapGetPixel(View, I, J){$ELSE}BitMap.Canvas.Pixels[I, J]{$ENDIF};
            Level := Level + PixColor div $010101;
            if PixColor = 0 then AllWater := False;
            Count := Count + 1;
          end;
        if Count > 0 then Level := Level / Count
        else
        begin
{$IFDEF FPC}
          Level := Level + FastSample(X0, Y0) + FastSample(X0, Y1) +
                   FastSample(X1, Y0) + FastSample(X1, Y1);
{$ELSE}
          Level := Level + GetPixelFromBitmap(BitMap, X0, Y0) + GetPixelFromBitmap(BitMap, X0, Y1) +
                   GetPixelFromBitmap(BitMap, X1, Y0) + GetPixelFromBitmap(BitMap, X1, Y1);
{$ENDIF}
          Level := Level / (4 * $010101);
        end;
        if AllWater then
        begin
          if Lowest < 255 then
            HeightMap[X, Y] := MinHeight + (255 - Level) * (MaxDepth - MinHeight) / (255 - Lowest)
          else
            HeightMap[X, Y] := MinHeight;
          if X = MapWidth - 1 then
            HeightMap[MapWidth, Y] := HeightMap[X, Y];
          if Y = MapHeight - 1 then
            HeightMap[X, MapHeight] := HeightMap[X, Y];
          WaterMap[X, Y] := True;
          PatternMap[X, Y] := True;
        end;
      end;
{$IFDEF FPC}
    finally
      GlobalFastBitmapDone(View);
    end;
{$ENDIF}
  end;
end;

procedure TXGlobalMapGenerator.LoadColorMapFromImage;
var
  X, Y, PixColor: Integer;
  PX, PY: Single;
  UnusedPixel: array[0..1] of Integer;
  RGB: TAffineVector;
{$IFDEF FPC}
  View: TGlobalFastBitmap;
{$ENDIF}

  function GetPixel(X, Y: Single): TAffineVector;
  var
    X0, X1, Y0, Y1, C: Integer;
    Left, Right, Top, Bottom: TAffineVector;
  begin
    X0 := OSWGeometry.Floor(X);
    X1 := X0 + 1;
    Y0 := OSWGeometry.Floor(Y);
    Y1 := Y0 + 1;
    C := {$IFDEF FPC}GlobalFastBitmapGetPixel(View, X0, Y0){$ELSE}BitMap.Canvas.Pixels[X0, Y0]{$ENDIF};
    Top[2] := C div 65536;
    Top[1] := C div 256 mod 256;
    Top[0] := C mod 256;
    C := {$IFDEF FPC}GlobalFastBitmapGetPixel(View, X0, Y1){$ELSE}BitMap.Canvas.Pixels[X0, Y1]{$ENDIF};
    Bottom[2] := C div 65536;
    Bottom[1] := C div 256 mod 256;
    Bottom[0] := C mod 256;
    Left := VectorAdd(Top, VectorScale(VectorSubtract(Bottom, Top), Y - Y0));
    C := {$IFDEF FPC}GlobalFastBitmapGetPixel(View, X1, Y0){$ELSE}BitMap.Canvas.Pixels[X1, Y0]{$ENDIF};
    Top[2] := C div 65536;
    Top[1] := C div 256 mod 256;
    Top[0] := C mod 256;
    C := {$IFDEF FPC}GlobalFastBitmapGetPixel(View, X1, Y1){$ELSE}BitMap.Canvas.Pixels[X1, Y1]{$ENDIF};
    Bottom[2] := C div 65536;
    Bottom[1] := C div 256 mod 256;
    Bottom[0] := C mod 256;
    Right := VectorAdd(Top, VectorScale(VectorSubtract(Bottom, Top), Y - Y0));
    Result := VectorAdd(Left, VectorScale(VectorSubtract(Right, Left), X - X0));
  end;

begin
  if LoadBMPFromFile(SurfaceFileName) then
  begin
{$IFDEF FPC}
    GlobalFastBitmapInit(View, BitMap, False);
    try
{$ENDIF}
    for X := 0 to MapWidth - 1 do
      for Y := 0 to MapHeight - 1 do
      begin
        PX := X * BitMap.Width / MapWidth;
        PY := Y * BitMap.Height / MapHeight;
        PixColor := {$IFDEF FPC}GlobalFastBitmapGetPixel(View, OSWGeometry.Floor(PX), OSWGeometry.Floor(PY)){$ELSE}BitMap.Canvas.Pixels[OSWGeometry.Floor(PX), OSWGeometry.Floor(PY)]{$ENDIF};
        RGB[2] := PixColor div 65536;
        RGB[1] := PixColor div 256 mod 256;
        RGB[0] := PixColor mod 256;
        ColorMap[X, Y] := RGB;
      end;
{$IFDEF FPC}
    finally
      GlobalFastBitmapDone(View);
    end;
{$ENDIF}
  end;
end;

procedure TXGlobalMapGenerator.CalcAngleMap;
var
  X, Y: Integer;
  A, B, C: TAffineVector;
  Sine, Cosine, FirstAngle, SecondAngle: Single;
  Normal, U, V: TAffineVector;
begin
  for X := 0 to MapWidth - 1 do
    for Y := 0 to MapHeight - 1 do
    begin
      A := AffineVectorMake(X, HeightMap[X, Y], Y);
      B := AffineVectorMake(X + 1, HeightMap[X + 1, Y + 1], Y + 1);
      C := AffineVectorMake(X, HeightMap[X, Y + 1], Y + 1);
      U := VectorNormalize(VectorSubtract(C, A));
      V := VectorNormalize(VectorSubtract(C, B));
      Normal := VectorNormalize(VectorCrossProduct(V, U));
      Sine := VectorLength(VectorCrossProduct(Normal, YVector));
      Cosine := VectorDotProduct(Normal, YVector);
      FirstAngle := RadToDeg(AngleBySinCos(Sine, Cosine));
      if FirstAngle > 90 then FirstAngle := 180 - FirstAngle;

      A := AffineVectorMake(X, HeightMap[X, Y], Y);
      B := AffineVectorMake(X + 1, HeightMap[X + 1, Y + 1], Y + 1);
      C := AffineVectorMake(X + 1, HeightMap[X + 1, Y], Y);
      U := VectorNormalize(VectorSubtract(C, A));
      V := VectorNormalize(VectorSubtract(C, B));
      Normal := VectorNormalize(VectorCrossProduct(V, U));
      Sine := VectorLength(VectorCrossProduct(Normal, YVector));
      Cosine := VectorDotProduct(Normal, YVector);
      SecondAngle := RadToDeg(AngleBySinCos(Sine, Cosine));
      if SecondAngle > 90 then SecondAngle := 180 - SecondAngle;
      AngleMap[X, Y] := MaxFloat(FirstAngle, SecondAngle);
      if AngleMap[X, Y] < 0 then AngleMap[X, Y] := -AngleMap[X, Y];
    end;
end;

procedure TXGlobalMapGenerator.SmoothHeightMap;
var
  Pass, X, Y: Integer;
  Slope: Single;
begin
  for Pass := 0 to SmoothPasses - 1 do
    for X := 1 to MapWidth - 2 do
      for Y := 1 to MapHeight - 2 do
      begin
        Slope := MaxFloat(Abs(HeightMap[X, Y] - HeightMap[X - 1, Y]),
                          Abs(HeightMap[X, Y] - HeightMap[X + 1, Y]));
        Slope := MaxFloat(Slope, Abs(HeightMap[X, Y] - HeightMap[X, Y - 1]),
                          Abs(HeightMap[X, Y] - HeightMap[X, Y + 1]));
        if Slope > SharpFactor then
          HeightMap[X, Y] := (HeightMap[X, Y] + HeightMap[X - 1, Y] + HeightMap[X + 1, Y] +
                              HeightMap[X, Y - 1] + HeightMap[X, Y + 1]) / 5;
      end;
end;

procedure TXGlobalMapGenerator.SmoothTiles;
begin
  TileSmoothList.SmoothTileMap(0, 0, MapWidth, MapHeight, SurfaceMap, TileSmoothPasses);
end;

procedure TXGlobalMapGenerator.LoadData;
begin
  if IsGenerateTerrain then
  begin
    LoadHeightMapFromImage;
    LoadColorMapFromImage;
    TileMapSchemes.LoadFromFile(TileCoverFileName);
    TileSmoothList.LoadFromFile(TileSmoothListFileName);
  end;
  if IsAddWater then LoadDepthMapFromImage;
  GetDecalSetManager.DecalSetList.LoadFromFile(TXProject(Project).Resource.DecalSetListFileName);
  GetDecalSetManager.RiverDecalSetList.LoadFromFile(TXProject(Project).Resource.RiverDecalManagerFileName);
  TownTypes.LoadFromFile(TownTypesFileName);
  Fractions.LoadFromFile(FractionsFileName);
  GlobalCover.LoadFromFile(GlobalCoverFileName);
  ForestPatterns.LoadFromFile(ForestPatternsFileName);
  TileChallenges.LoadFromFile(TileChallengeFileName);
  ForestChallenges.LoadFromFile(ForestTileChallengeFileName);
end;

procedure TXGlobalMapGenerator.GenerateTileMap(var Tiles: TXTileMap; BlockSize: Integer);
var
  I, J, K, X, Y, Zone, Scheme: Integer;
  Total, Pick, Accumulated, Height: Single;
begin
  if BlockSize = 0 then Exit;
  for X := 0 to MapWidth div BlockSize - 1 do
    for Y := 0 to MapHeight div BlockSize - 1 do
    begin
      Scheme := TileMapSchemes.GetSchemeIndexByRGB(ColorMap[X, Y]);
      if Scheme > -1 then
      begin
        Height := 0;
        for I := 0 to BlockSize - 1 do
          for J := 0 to BlockSize - 1 do
            if IsInRange(X * BlockSize + I, 0, MapWidth) and IsInRange(Y * BlockSize + J, 0, MapHeight) then
              Height := Height + HeightMap[X * BlockSize + I, Y * BlockSize + J];
        Height := Height / Sqr(BlockSize);
        with TileMapSchemes.GetTileMapSchemesItem(Scheme).HeightTileZones do
          for Zone := 0 to Count - 1 do
            if (GetHeightZoneItem(Zone).MinHeight <= Height - MinHeight) and
               (GetHeightZoneItem(Zone).MaxHeight > Height - MinHeight) then
            begin
              Total := 0;
              for K := 0 to GetHeightZoneItem(Zone).BaseTiles.Count - 1 do
                if GetHeightZoneItem(Zone).BaseTiles.GetBaseTileItem(K).TileIndex > -1 then
                  Total := Total + GetHeightZoneItem(Zone).BaseTiles.GetBaseTileItem(K).Freq;
              Pick := Random * Total;
              Accumulated := 0;
              K := 0;
              while (Accumulated < Pick) and (K < GetHeightZoneItem(Zone).BaseTiles.Count) do
              begin
                if GetHeightZoneItem(Zone).BaseTiles.GetBaseTileItem(K).TileIndex > -1 then
                  Accumulated := Accumulated + GetHeightZoneItem(Zone).BaseTiles.GetBaseTileItem(K).Freq;
                K := K + 1;
              end;
              K := MaxInteger(0, K - 1);
              if GetHeightZoneItem(Zone).BaseTiles.GetBaseTileItem(K).TileIndex > -1 then
                for I := 0 to BlockSize - 1 do
                  for J := 0 to BlockSize - 1 do
                    if IsInRange(X * BlockSize + I, 0, MapWidth) and IsInRange(Y * BlockSize + J, 0, MapHeight) then
                      Tiles[X * BlockSize + I, Y * BlockSize + J] :=
                        GetHeightZoneItem(Zone).BaseTiles.GetBaseTileItem(K).TileIndex;
            end;
      end;
    end;
end;

procedure TXGlobalMapGenerator.GenerateAngleTiles;
var
  Total, Angle: Single;
  X, Y, I, Scheme, J: Integer;
begin
  for X := 0 to MapWidth - 1 do
    for Y := 0 to MapHeight - 1 do
    begin
      Angle := AngleMap[X, Y];
      Scheme := TileMapSchemes.GetSchemeIndexByRGB(ColorMap[X, Y]);
      if Scheme > -1 then
        for I := 0 to TileMapSchemes.GetTileMapSchemesItem(Scheme).HeightTileZones.Count - 1 do
          if (HeightMap[X, Y] >= TileMapSchemes.GetTileMapSchemesItem(Scheme).HeightTileZones.GetHeightZoneItem(I).MinHeight) and
             (HeightMap[X, Y] < TileMapSchemes.GetTileMapSchemesItem(Scheme).HeightTileZones.GetHeightZoneItem(I).MaxHeight) then
            with TileMapSchemes.GetTileMapSchemesItem(Scheme).HeightTileZones.GetHeightZoneItem(I) do
            begin
              Total := 0;
              for J := 0 to AngleTiles.Count - 1 do
                if (AngleTiles.GetAngleTileItem(J).AngleStart < Angle) and
                   (AngleTiles.GetAngleTileItem(J).AngleEnd > Angle) then
                  Total := Total + AngleTiles.GetAngleTileItem(J).Freq;
              if Total > 0 then
                for J := 0 to AngleTiles.Count - 1 do
                  if (AngleTiles.GetAngleTileItem(J).AngleStart < Angle) and
                     (AngleTiles.GetAngleTileItem(J).AngleEnd > Angle) and
                     (AngleTiles.GetAngleTileItem(J).TileIndex > -1) then
                    if AngleTiles.GetAngleTileItem(J).Freq > Random then
                      SurfaceMap[X, Y] := AngleTiles.GetAngleTileItem(J).TileIndex;
            end;
    end;
end;

procedure TXGlobalMapGenerator.CopyHeightDataToTerrain;
var
  X, Y: Integer;
begin
  for X := 0 to MapWidth do
    for Y := 0 to MapHeight do
      TXProject(Project).GetTerrain.TerrainData.SetHeightData(X, MapHeight - Y, HeightMap[X, Y]);
end;

procedure TXGlobalMapGenerator.CopyTerrainToHeightData;
var
  X, Y: Integer;
begin
  for X := 0 to MapWidth do
    for Y := 0 to MapHeight do
      HeightMap[X, Y] := TXProject(Project).GetTerrain.TerrainData.GetHeightData(X, MapHeight - Y);
end;

procedure TXGlobalMapGenerator.CopyTileDataToTerrain;
var
  X, Y, W, H: Integer;
  Tile: TXTileInf;
begin
  W := MapWidth;
  H := MapHeight;
  with TXProject(Project).GetTerrain.TerrainData do
    for X := W * 2 - 1 downto 0 do
      for Y := H * 2 - 1 downto 0 do
      begin
        Tile := GetTileInf(X div 2, Y div 2);
        Tile.Corners[X mod 2, Y mod 2] := SurfaceMap[(X + 1) div 2, (Y + 1) div 2];
        SetTileInf(X div 2, Y div 2, Tile);
      end;
end;

procedure TXGlobalMapGenerator.GetTileDataFromTerrain;
var
  X, Y, CornerX, CornerY: Integer;
begin
  with TXProject(Project).GetTerrain.TerrainData do
    for X := 0 to MapWidth do
      for Y := 0 to MapHeight do
      begin
        if X < MapWidth then CornerX := 0 else CornerX := 1;
        if Y < MapHeight then CornerY := 0 else CornerY := 1;
        SurfaceMap[X, Y] := GetTileInf(X, Y).Corners[CornerX, CornerY];
      end;
end;

procedure TXGlobalMapGenerator.SmoothOffsetMap(X, Y, Radius: Integer);
var
  I, J: Integer;
begin
  for I := -Radius to Radius do
    for J := -Radius to Radius do
      if (Sqr(I) + Sqr(J) <= Radius) and IsInRange(X + I, 1, MapWidth - 1) and
         IsInRange(Y + J, 1, MapHeight - 1) then
        OffsetMap[X + I, Y + J] :=
          (OffsetMap[X + I - 1, Y + J] + OffsetMap[X + I + 1, Y + J] +
           OffsetMap[X + I, Y + J] + OffsetMap[X + I, Y + J - 1] + OffsetMap[X + I, Y + J + 1]) / 5;
end;

procedure TXGlobalMapGenerator.SmoothFinalHeightMap(X, Y, Radius: Integer);
var
  I, J: Integer;
begin
  for I := -Radius to Radius do
    for J := -Radius to Radius do
      if (Sqr(I) + Sqr(J) <= Radius) then
        if IsInRange(X + I, 1, MapWidth - 1) and IsInRange(Y + J, 1, MapHeight - 1) then
          OffsetMap[X + I, Y + J] :=
            (OffsetMap[X + I - 1, Y + J] + HeightMap[X + I - 1, Y + J] +
             OffsetMap[X + I + 1, Y + J] + HeightMap[X + I + 1, Y + J] +
             OffsetMap[X + I, Y + J] + HeightMap[X + I, Y + J] +
             OffsetMap[X + I, Y + J - 1] + HeightMap[X + I, Y + J - 1] +
             OffsetMap[X + I, Y + J + 1] + HeightMap[X + I, Y + J + 1]) / 5 - HeightMap[X + I, Y + J];
end;

procedure TXGlobalMapGenerator.ImplementOffsetMap;
var
  X, Y: Integer;
begin
  for X := 0 to MapWidth do
    for Y := 0 to MapHeight do
      HeightMap[X, Y] := HeightMap[X, Y] + OffsetMap[X, Y];
end;

procedure TXGlobalMapGenerator.ResetHeightData;
var
  X, Y: Integer;
begin
  for X := 0 to High(HeightMap) - 1 do
    for Y := 0 to High(HeightMap[0]) - 1 do
      HeightMap[X, Y] := 0;
  for X := 0 to High(SurfaceMap) - 1 do
    for Y := 0 to High(SurfaceMap[0]) - 1 do
      SurfaceMap[X, Y] := 0;
end;

procedure TXGlobalMapGenerator.AddForest;
var
  X0, Y0, X1, Y1: Single;
  Pattern: TXPattern;
  X, Y, Layer, Layers, I, J, DX, DY, Green: Integer;
  Border: Boolean;
  Settings: TXColorPatternsItem;
{$IFDEF FPC}
  View: TGlobalFastBitmap;
{$ENDIF}
begin
  TLog('Adding forest...');
  if ForestPatterns.Count <= 0 then Exit;
  BitMap.LoadFromFile(ForestMapFileName);
{$IFDEF FPC}
  GlobalFastBitmapInit(View, BitMap, False);
  try
{$ENDIF}
  for X := 0 to MapWidth - 1 do
    for Y := 0 to MapHeight - 1 do
    begin
      X0 := X * BitMap.Width / MapWidth;
      Y0 := Y * BitMap.Height / MapHeight;
      X1 := X0 + BitMap.Width / MapWidth;
      Y1 := Y0 + BitMap.Height / MapHeight;
      Border := False;
      Settings := nil;
      for I := OSWGeometry.Floor(X0) to OSWGeometry.Floor(X1) - 1 do
        for J := OSWGeometry.Floor(Y0) to OSWGeometry.Floor(Y1) - 1 do
          if not Border then
          begin
            Green := {$IFDEF FPC}GlobalFastBitmapGetPixel(View, I, J){$ELSE}BitMap.Canvas.Pixels[I, J]{$ENDIF} mod 65536 div 256;
            Settings := ForestPatterns.GetColorPatternsItemByColor(Green);
            if Assigned(Settings) and (Settings.BorderPatterns.Count > 0) then
              for DX := -1 to 1 do
                for DY := -1 to 1 do
                  if ((I <> 0) or (J <> 0)) and not Border then
                  begin
                    Green := {$IFDEF FPC}GlobalFastBitmapGetPixel(View, I + DX, J + DY){$ELSE}BitMap.Canvas.Pixels[I + DX, J + DY]{$ENDIF} mod 65536 div 256;
                    if Green = 0 then Border := True;
                  end;
          end;
      if Border then RiverMask[X, Y] := True;
    end;
  for X := 0 to MapWidth - 1 do
    for Y := 0 to MapHeight - 1 do
      if PatternMap[X, Y] then
        for I := -1 to 1 do
          for J := -1 to 1 do
            if IsInRange(X + I, 0, MapWidth - 1) and IsInRange(Y + J, 0, MapHeight - 1) and
               ((I <> 0) or ((J <> 0) and not PatternMap[X + I, Y + J])) then
            begin
              X0 := (X + I) * BitMap.Width / MapWidth;
              Y0 := (Y + J) * BitMap.Height / MapHeight;
              X1 := X0 + BitMap.Width / MapWidth;
              Y1 := Y0 + BitMap.Height / MapHeight;
              Settings := nil;
              for DX := OSWGeometry.Floor(X0) to OSWGeometry.Floor(X1) - 1 do
                for DY := OSWGeometry.Floor(Y0) to OSWGeometry.Floor(Y1) - 1 do
                begin
                  Green := {$IFDEF FPC}GlobalFastBitmapGetPixel(View, DX, DY){$ELSE}BitMap.Canvas.Pixels[DX, DY]{$ENDIF} mod 65536 div 256;
                  Settings := ForestPatterns.GetColorPatternsItemByColor(Green);
                  if Assigned(Settings) and (Settings.BorderPatterns.Count > 0) then
                    RiverMask[X + I, Y + J] := True;
                end;
            end;
  for X := 0 to MapWidth - 1 do
    for Y := 0 to MapHeight - 1 do
      if RiverMask[X, Y] then
      begin
        X0 := X * BitMap.Width / MapWidth;
        Y0 := Y * BitMap.Height / MapHeight;
        X1 := X0 + BitMap.Width / MapWidth;
        Y1 := Y0 + BitMap.Height / MapHeight;
        Pattern := nil;
        for I := OSWGeometry.Floor(X0) to OSWGeometry.Floor(X1) - 1 do
          for J := OSWGeometry.Floor(Y0) to OSWGeometry.Floor(Y1) - 1 do
            if not Assigned(Pattern) then
            begin
              Green := {$IFDEF FPC}GlobalFastBitmapGetPixel(View, I, J){$ELSE}BitMap.Canvas.Pixels[I, J]{$ENDIF} mod 65536 div 256;
              Settings := ForestPatterns.GetColorPatternsItemByColor(Green);
              if Assigned(Settings) and (Settings.BorderPatterns.Count > 0) then
                Pattern := TXPattern(Settings.BorderPatterns.GetRandomPatternFreq.ResolvedPattern);
            end;
        if Assigned(Pattern) then
          TryForestPatternStand(ForestPlayer, Pattern, nil, X - MapWidth div 2, Y - MapHeight div 2, Random(4) * (Pi * 0.5), 0);
      end;
  Layers := 0;
  for X := 0 to ForestPatterns.Count - 1 do
    if ForestPatterns.GetColorPatternsItem(X).PatternLayers.Count > Layers then Layers := ForestPatterns.GetColorPatternsItem(X).PatternLayers.Count;
  for Layer := 0 to Layers - 1 do
    for X := 0 to MapWidth - 1 do
      for Y := 0 to MapHeight - 1 do
        if not RiverMask[X, Y] then
        begin
          X0 := X * BitMap.Width / MapWidth;
          Y0 := Y * BitMap.Height / MapHeight;
          X1 := X0 + BitMap.Width / MapWidth;
          Y1 := Y0 + BitMap.Height / MapHeight;
          Pattern := nil;
          for I := OSWGeometry.Floor(X0) to OSWGeometry.Floor(X1) - 1 do
            for J := OSWGeometry.Floor(Y0) to OSWGeometry.Floor(Y1) - 1 do
              if not Assigned(Pattern) then
              begin
                Green := {$IFDEF FPC}GlobalFastBitmapGetPixel(View, I, J){$ELSE}BitMap.Canvas.Pixels[I, J]{$ENDIF} mod 65536 div 256;
                Settings := ForestPatterns.GetColorPatternsItemByColor(Green);
                if Assigned(Settings) and (Settings.PatternLayers.Count > Layer) then
                  Pattern := TXPattern(Settings.PatternLayers.GetPatternLayer(Layer).GetRandomPatternFreq.ResolvedPattern);
              end;
          if Assigned(Pattern) then
            TryForestPatternStand(ForestPlayer, Pattern, nil, X - MapWidth div 2, Y - MapHeight div 2, Random(4) * (Pi * 0.5), 0);
        end;
{$IFDEF FPC}
  finally
    GlobalFastBitmapDone(View);
  end;
{$ENDIF}
end;

procedure TXGlobalMapGenerator.ChallengeTiles;
var
  X, Y, I, J, Red, OldTile, NewTile: Integer;
  X0, Y0, X1, Y1: Single;
  Field: Boolean;
{$IFDEF FPC}
  View: TGlobalFastBitmap;
{$ENDIF}
begin
  TLog('Tiles challenging...');
  if TileChallenges.Count > 0 then
  begin
    BitMap.LoadFromFile(ForestMapFileName);
{$IFDEF FPC}
    GlobalFastBitmapInit(View, BitMap, False);
    try
{$ENDIF}
    for X := 0 to MapWidth - 1 do
      for Y := 0 to MapHeight - 1 do
        if not PatternMap[X, Y] then
        begin
          X0 := X * BitMap.Width / MapWidth;
          Y0 := Y * BitMap.Height / MapHeight;
          X1 := X0 + BitMap.Width / MapWidth;
          Y1 := Y0 + BitMap.Height / MapHeight;
          Field := False;
          for I := OSWGeometry.Floor(X0) to OSWGeometry.Floor(X1) - 1 do
            for J := OSWGeometry.Floor(Y0) to OSWGeometry.Floor(Y1) - 1 do
            begin
              Red := {$IFDEF FPC}GlobalFastBitmapGetPixel(View, X, Y){$ELSE}BitMap.Canvas.Pixels[X, Y]{$ENDIF} mod 256;
              if Red = FieldsRedColor then Field := True;
            end;
          if Field and (Random < TileChallengeFactor) then
          begin
            OldTile := SurfaceMap[X, Y];
            NewTile := TileChallenges.GetNewTileIndByOldTileInd(OldTile);
            if NewTile > -1 then SurfaceMap[X, Y] := NewTile;
          end;
        end;
{$IFDEF FPC}
    finally
      GlobalFastBitmapDone(View);
    end;
{$ENDIF}
  end;
  if ForestChallenges.Count > 0 then
  begin
    BitMap.LoadFromFile(ForestMapFileName);
    for X := 1 to MapWidth - 1 do
      for Y := 1 to MapHeight - 1 do
        if ForestMap[X, Y] and (Random < TileChallengeFactor) then
        begin
          OldTile := SurfaceMap[X, Y];
          NewTile := ForestChallenges.GetNewTileIndByOldTileInd(OldTile);
          if NewTile > -1 then SurfaceMap[X, Y] := NewTile;
        end;
  end;
end;

procedure TXGlobalMapGenerator.RaycastTrackNodes;
var
  I: Integer;
  Position: TAffineVector;
begin
  for I := 0 to TownTrackNodes.Count - 1 do
  begin
    Position := TownTrackNodes.GetTrackNode(I).Position;
    Position[1] := TXProject(Project).GetTerrain.RayCastIntersect(Position[0], -Position[2]) + 1;
    TownTrackNodes.GetTrackNode(I).SetPosition(Position);
  end;
end;

procedure TXGlobalMapGenerator.GenerateMap;
begin
  Prepare;
  TLog('Pattern library loading ...');
  if IsAddTowns or IsAddForest or IsAddPatterns then TXProject(Project).Resource.FPatternCollection.LoadPatterns(True, True);
  if IsGenerateTerrain and not IsResetHeightField then
  begin
    TLog('Generating terrain...');
    SmoothHeightMap;
    CalcAngleMap;
    GenerateTileMap(SurfaceMap, 1);
    GenerateAngleTiles;
    SmoothTiles;
  end;
  if IsAddWater then
  begin
    AddWater;
    SmoothWaterLine;
    RecalculateWaterMap;
  end;
  if IsResetHeightField then
  begin
    ResetHeightData;
    CopyTileDataToTerrain;
  end;
  if IsAddRivers then GenerateRivers;
  ImplementOffsetMap;
  CalcAngleMap;
  if IsAddTowns then AddTowns;
  if IsAddRoads then AddRoads;
  if IsAddTowns then AddVillages;
  if IsAddRoads then AddVillageRoads;
  if IsAddPatterns then AddGlobalCover;
  AddBridges;
  if IsAddForest then AddForest;
  if IsGenerateTerrain then
  begin
    ChallengeTiles;
    CopyTileDataToTerrain;
  end;
  if IsGenerateTerrain or IsAddWater or IsResetHeightField then CopyHeightDataToTerrain;
  RaycastTrackNodes;
  AddWaterCollision;
  ClearBridgesCollision;
  SaveDataToOutputFile;
  if UpdateTerrain then
  begin
    TLog('Updating horizon...');
    Terrain.Update;
    if TXProject(Project).GetRenderTree.FHorizon.FEnabled then TXProject(Project).GetRenderTree.FHorizon.UpdateHorizonTexture;
  end;
  TLog('Generation finished');
end;

procedure TXGlobalMapGenerator.FillPatternMap(X, Y: Integer; Pattern: TXPattern; Angle: Single);
var
  I, J, RX, RY, HalfW, HalfH: Integer;
  SinA, CosA, DX, DZ: Single;
begin
  OSWGeometry.SinCos(2 * Pi - Angle, SinA, CosA);
  HalfW := (Pattern.FWidth - 1) div 2;
  HalfH := (Pattern.FHeight - 1) div 2;
  for I := X - HalfW to X + HalfW do
  begin
    DX := I - X;
    for J := Y - HalfH to Y + HalfH do
    begin
      DZ := J - Y;
      RX := OSWGeometry.Round(X + (CosA * DX + SinA * DZ));
      RY := OSWGeometry.Round(Y + (CosA * DZ - SinA * DX));
      if IsInRange(RX, 0, MapWidth - 1) and IsInRange(RY, 0, MapHeight - 1) then
        if not Pattern.GetMaskValue(J - Y + HalfH, I - X + HalfW) then
          PatternMap[RX, RY] := True;
    end;
  end;
end;

procedure TXGlobalMapGenerator.FillForestMap(X, Y: Integer; Pattern: TXPattern; Angle: Single);
var
  I, J, RX, RY, HalfW, HalfH: Integer;
  SinA, CosA, DX, DZ: Single;
begin
  OSWGeometry.SinCos(2 * Pi - Angle, SinA, CosA);
  HalfW := (Pattern.FWidth - 1) div 2;
  HalfH := (Pattern.FHeight - 1) div 2;
  for I := X - HalfW to X + HalfW do
  begin
    DX := I - X;
    for J := Y - HalfH to Y + HalfH do
    begin
      DZ := J - Y;
      RX := OSWGeometry.Round(X + (CosA * DX + SinA * DZ));
      RY := OSWGeometry.Round(Y + (CosA * DZ - SinA * DX));
      if IsInRange(RX, 0, MapWidth - 1) and IsInRange(RY, 0, MapHeight - 1) then
        if not Pattern.GetMaskValue(J - Y + HalfH, I - X + HalfW) then
          ForestMap[RX, RY] := True;
    end;
  end;
end;

function TXGlobalMapGenerator.CheckNoIntersect(X, Y: Integer; Pattern: TXPattern; Angle: Single): Boolean;
var
  RX, RY, I, J, HalfW, HalfH: Integer;
  SinA, CosA, DX, DZ: Single;
begin
  OSWGeometry.SinCos(Angle, SinA, CosA);
  HalfW := (Pattern.FWidth - 1) div 2;
  HalfH := (Pattern.FHeight - 1) div 2;
  for I := X - HalfW to X + HalfW do
  begin
    DX := I - X;
    for J := Y - HalfH to Y + HalfH do
    begin
      DZ := J - Y;
      RX := OSWGeometry.Round(X + (CosA * DX + SinA * DZ));
      RY := OSWGeometry.Round(Y + (CosA * DZ - SinA * DX));
      if IsInRange(RX, 0, MapWidth - 1) and IsInRange(RY, 0, MapHeight - 1) then
      begin
        if not Pattern.GetMaskValue(RY - Y + HalfH, RX - X + HalfW) then
          if PatternMap[RX, RY] then
          begin
            Result := False;
            Exit;
          end;
      end
      else
      begin
        Result := False;
        Exit;
      end;
    end;
  end;
  Result := True;
end;

function TXGlobalMapGenerator.GetIntersectPercent(X, Y: Integer; Pattern: TXPattern; Angle: Single): Single;
var
  I, J, RX, RY, Count, HalfW, HalfH: Integer;
  SinA, CosA, DX, DZ: Single;
begin
  Count := 0;
  Result := 0;
  OSWGeometry.SinCos(2 * Pi - Angle, SinA, CosA);
  HalfW := (Pattern.FWidth - 1) div 2;
  HalfH := (Pattern.FHeight - 1) div 2;
  for I := X - HalfW to X + HalfW do
  begin
    DX := I - X;
    for J := Y - HalfH to Y + HalfH do
    begin
      DZ := J - Y;
      RX := OSWGeometry.Round(X + (CosA * DX + SinA * DZ));
      RY := OSWGeometry.Round(Y + (CosA * DZ - SinA * DX));
      if IsInRange(RX, 0, MapWidth - 1) and IsInRange(RY, 0, MapHeight - 1) then
        if not Pattern.GetMaskValue(J - Y + HalfH, I - X + HalfW) then
        begin
          Inc(Count);
          if PatternMap[RX, RY] then Result := Result + 1;
        end;
    end;
  end;
  if Count > 0 then Result := Result / Count * 100
  else Result := 100;
end;

function TXGlobalMapGenerator.TryPatternStand(Player: TXPlayer; Pattern: TXPattern; Decal: TXDecal; X, Y, Angle: Single): Boolean;
var
  PlacedDecal: TXDecal;
begin
  if CheckNoIntersect(MapWidth div 2 + OSWGeometry.Floor(X), MapHeight div 2 + OSWGeometry.Floor(Y), Pattern, Angle) then
  begin
    Pattern.Stand(Player, X, Y, Angle, False);
    if Assigned(Decal) then
    begin
      PlacedDecal := TXProject(Project).Resource.DecalManager.AddNewDecal(Decal.Name);
      PlacedDecal.Position.AsAffineVector := AffineVectorMake(X, 0, Y);
      PlacedDecal.TexRollAngle := -RadToDeg(Angle);
    end;
    FillPatternMap(MapWidth div 2 + OSWGeometry.Floor(X), MapHeight div 2 + OSWGeometry.Floor(Y), Pattern, Angle);
    Result := True;
  end
  else Result := False;
end;

function TXGlobalMapGenerator.TryForestPatternStand(Player: TXPlayer; Pattern: TXPattern; Decal: TXDecal; X, Y, Angle, MaxOverlap: Single): Boolean;
var
  PlacedDecal: TXDecal;
begin
  if GetIntersectPercent(MapWidth div 2 + OSWGeometry.Floor(X), MapHeight div 2 + OSWGeometry.Floor(Y), Pattern, Angle) <= MaxOverlap then
  begin
    Pattern.Stand(Player, X, Y, Angle, False);
    if Assigned(Decal) then
    begin
      PlacedDecal := TXProject(Project).Resource.DecalManager.AddNewDecal(Decal.Name);
      PlacedDecal.Position.AsAffineVector := AffineVectorMake(X, 0, Y);
      PlacedDecal.TexRollAngle := -RadToDeg(Angle);
    end;
    FillPatternMap(MapWidth div 2 + OSWGeometry.Floor(X), MapHeight div 2 + OSWGeometry.Floor(Y), Pattern, Angle);
    FillForestMap(MapWidth div 2 + OSWGeometry.Floor(X), MapHeight div 2 + OSWGeometry.Floor(Y), Pattern, Angle);
    Result := True;
  end
  else Result := False;
end;

function TXGlobalMapGenerator.PutTown(Town, Parent: TXTown; Player: TXPlayer; CheckOverlap: Boolean): Boolean;
var
  ParentNode: TXTrackNode;
  GlobalPattern: TXGlobalPattern;
  Pattern: TXPattern;
  TemplateDecal: TXDecal;
  Angle, FlatHeight, Factor: Single;
  V, OtherDirection, Position, Shift: TAffineVector;
  J, X, Y, RX, RY, Radius, MaskX, MaskY, CenterX, CenterY, FirstObject, Passes: Integer;
  Allowed: Boolean;
  Road: TXDecalSet;
  PlacedDecal: TXDecal;
begin
  Result := False;
  Allowed := True;
  if Assigned(Parent) then
  begin
    Road := GetDecalSetManager.DecalSetList.GetDecalSetByName(VillageRoadName);
    if Assigned(Road) then
    begin
      ParentNode := nil;
      for X := 0 to TownTrackNodes.Count - 1 do
        if VectorDistance(TownTrackNodes.GetTrackNode(X).Position, Parent.Position) < 1E-6 then
        begin
          ParentNode := TownTrackNodes.GetTrackNode(X);
          Break;
        end;
      if Assigned(ParentNode) then
      begin
        V := VectorSubtract(Town.Position, ParentNode.Position);
        for X := 0 to ParentNode.Links.Count - 1 do
        begin
          OtherDirection := VectorSubtract(TXTrackNode(ParentNode.Links[X]).Position, ParentNode.Position);
          if Abs(GetAngleBetweenVectors(V, OtherDirection)) < Road.MaxConnectAngle then
          begin
            Allowed := False;
            Break;
          end;
        end;
      end;
    end;
  end;
  if Allowed and Assigned(Town.TownType) then
  begin
    GlobalPattern := Town.TownType.Patterns.GetGlobalPattern(Random(Town.TownType.Patterns.Count));
    Pattern := nil;
    TemplateDecal := nil;
    if Assigned(GlobalPattern) then
    begin
      Pattern := GlobalPattern.Pattern;
      TemplateDecal := GlobalPattern.Decal;
    end;
    if Assigned(Pattern) then
    begin
      Position := Town.Position;
      Shift := NullVector;
      Position := AffineVectorMake(OSWGeometry.Floor(Position[0]) + 0.5, Position[1], OSWGeometry.Floor(Position[2]) + 0.5);
      if Pattern.FWidth mod 2 = 1 then Shift[0] := -0.49;
      if Pattern.FHeight mod 2 = 1 then Shift[2] := -0.49;
      Town.Position := Position;
      Angle := Random(4) * (Pi * 0.5);
      RotateVectorAroundY(Shift, -Angle);
      Town.Position := VectorAdd(Position, Shift);
      FirstObject := Player.CountOfGameObject;
      if Assigned(Parent) and CheckOverlap then
        Result := TryPatternStand(Player, Pattern, TemplateDecal, Town.Position[0], Town.Position[2], Angle)
      else
      begin
        Pattern.Stand(Player, Town.Position[0], Town.Position[2], Angle, False);
        FillPatternMap(MapWidth div 2 + OSWGeometry.Floor(Town.Position[0]),
          MapHeight div 2 + OSWGeometry.Floor(Town.Position[2]), Pattern, Angle);
        if Assigned(GlobalPattern.Decal) then
        begin
          PlacedDecal := TXProject(Project).Resource.DecalManager.AddNewDecal(GlobalPattern.Decal.Name);
          PlacedDecal.Position.AsAffineVector := Town.Position;
          PlacedDecal.TexRollAngle := -RadToDeg(Angle);
        end;
        Result := True;
      end;
      for X := Player.CountOfGameObject - 1 downto FirstObject do
        if Player.GetGameObject(X).GetPlayableObject then
        begin
          Town.CustomName := Player.GetGameObject(X).GetCustomName;
          Break;
        end;
    end;
  end;
  if Result then
  begin
    CenterX := OSWGeometry.Floor(MapWidth div 2 + Town.Position[0]);
    CenterY := OSWGeometry.Floor(MapHeight div 2 + Town.Position[2]);
    FlatHeight := 3.4E38;
    Radius := OSWGeometry.Round(Town.TownType.Size);
    for X := CenterX - (Pattern.FWidth - 1) div 2 to CenterX + (Pattern.FWidth - 1) div 2 do
      for Y := CenterY - (Pattern.FHeight - 1) div 2 to CenterY + (Pattern.FHeight - 1) div 2 do
      begin
        SetVector(V, X - CenterX, 0, Y - CenterY);
        RotateVectorAroundY(V, 2 * Pi - Angle);
        RX := OSWGeometry.Round(CenterX + V[0]);
        RY := OSWGeometry.Round(CenterY + V[2]);
        if IsInRange(RX, 1, MapWidth - 1) and IsInRange(RY, 1, MapHeight - 1) then
        begin
          MaskX := (X - CenterX) + (Pattern.FWidth - 1) div 2;
          MaskY := (Y - CenterY) + (Pattern.FHeight - 1) div 2;
          if not (Pattern.GetMaskValue(MaskY, MaskX) and
                  Pattern.GetMaskValue(MaskY - 1, MaskX) and Pattern.GetMaskValue(MaskY + 1, MaskX) and
                  Pattern.GetMaskValue(MaskY, MaskX - 1) and Pattern.GetMaskValue(MaskY - 1, MaskX - 1) and
                  Pattern.GetMaskValue(MaskY + 1, MaskX - 1) and Pattern.GetMaskValue(MaskY, MaskX + 1) and
                  Pattern.GetMaskValue(MaskY - 1, MaskX + 1) and Pattern.GetMaskValue(MaskY + 1, MaskX + 1)) then
            if HeightMap[RX, RY] < FlatHeight then FlatHeight := HeightMap[RX, RY];
        end;
      end;
    if IsInRange(MapWidth div 2 + Town.Position[0], 0, MapWidth) and
       IsInRange(MapHeight div 2 + Town.Position[2], 0, MapHeight) then
      FlatHeight := HeightMap[OSWGeometry.Round(MapWidth div 2 + Town.Position[0]),
                              OSWGeometry.Round(MapHeight div 2 + Town.Position[2])]
    else FlatHeight := 0;
    for X := CenterX - (Pattern.FWidth - 1) div 2 to CenterX + (Pattern.FWidth - 1) div 2 do
      for Y := CenterY - (Pattern.FHeight - 1) div 2 to CenterY + (Pattern.FHeight - 1) div 2 do
      begin
        SetVector(V, X - CenterX, 0, Y - CenterY);
        RotateVectorAroundY(V, 2 * Pi - Angle);
        RX := OSWGeometry.Round(CenterX + V[0]);
        RY := OSWGeometry.Round(CenterY + V[2]);
        if IsInRange(RX, 1, MapWidth - 1) and IsInRange(RY, 1, MapHeight - 1) then
        begin
          MaskX := (X - CenterX) + (Pattern.FWidth - 1) div 2;
          MaskY := (Y - CenterY) + (Pattern.FHeight - 1) div 2;
          if not (Pattern.GetMaskValue(MaskY, MaskX) and
                  Pattern.GetMaskValue(MaskY - 1, MaskX) and Pattern.GetMaskValue(MaskY + 1, MaskX) and
                  Pattern.GetMaskValue(MaskY, MaskX - 1) and Pattern.GetMaskValue(MaskY - 1, MaskX - 1) and
                  Pattern.GetMaskValue(MaskY + 1, MaskX - 1) and Pattern.GetMaskValue(MaskY, MaskX + 1) and
                  Pattern.GetMaskValue(MaskY - 1, MaskX + 1) and Pattern.GetMaskValue(MaskY + 1, MaskX + 1)) then
            HeightMap[RX, RY] := FlatHeight;
        end;
      end;
    Passes := OSWGeometry.Round(TownSmoothPasses * Town.TownType.Size);
    Radius := OSWGeometry.Round(Town.TownType.Size * TownSmoothRadiusFactor);
    Factor := TownSmoothFactor;
    for J := 0 to Passes - 1 do
      for X := CenterX - Radius to CenterX + Radius do
        for Y := CenterY - Radius to CenterY + Radius do
        begin
          SetVector(V, X - CenterX, 0, Y - CenterY);
          RotateVectorAroundY(V, 2 * Pi - Angle);
          RX := OSWGeometry.Round(CenterX + V[0]);
          RY := OSWGeometry.Round(CenterY + V[2]);
          if IsInRange(RX, 1, MapWidth - 1) and IsInRange(RY, 1, MapHeight - 1) then
          begin
            MaskX := (X - CenterX) + (Pattern.FWidth - 1) div 2;
            MaskY := (Y - CenterY) + (Pattern.FHeight - 1) div 2;
            HeightMap[RX, RY] := (1 - Factor) * HeightMap[RX, RY] +
              Factor * HeightMap[RX - 1, RY] / 4 + Factor * HeightMap[RX + 1, RY] / 4 +
              Factor * HeightMap[RX, RY - 1] / 4 + Factor * HeightMap[RX, RY + 1] / 4;
          end;
        end;
  end;
end;

procedure TXGlobalMapGenerator.AddTowns;
var
  Player: TXPlayer;
  I, J, K: Integer;
  Added: TXTown;
begin
  TLog('Adding towns...');
  for I := 0 to Fractions.Count - 1 do
    for J := Fractions.GetFraction(I).Towns.Count - 1 downto 0 do
      with Fractions.GetFraction(I).Towns.GetTown(J) do
      begin
        if Assigned(TownType) then
        begin
          Player := TXProject(Project).Players.GetPlayerByName(Fractions.GetFraction(I).PlayerName);
          if Assigned(Player) then
          begin
            PutTown(Fractions.GetFraction(I).Towns.GetTown(J), nil, Player, False);
            AllTowns.Add(Fractions.GetFraction(I).Towns.GetTown(J));
            for K := 0 to CustomVillages.Count - 1 do
            begin
              PutTown(CustomVillages.GetTown(K), Fractions.GetFraction(I).Towns.GetTown(J), Player, False);
              Added := AllTowns.AddTown(CustomVillages.GetTown(K).TownType);
              Added.AddRoad := CustomVillages.GetTown(K).AddRoad;
              Added.Position := CustomVillages.GetTown(K).Position;
              Added.CustomName := CustomVillages.GetTown(K).CustomName;
              Added.RootTown := Fractions.GetFraction(I).Towns.GetTown(J);
              Added.PlayerName := PlayerName;
              Added.Parent := Fractions.GetFraction(I).Towns.GetTown(J);
              Added.AddedChilds := True;
            end;
            for K := 0 to CustomCastles.Count - 1 do
            begin
              PutTown(CustomCastles.GetTown(K), Fractions.GetFraction(I).Towns.GetTown(J), Player, False);
              Added := AllTowns.AddTown(CustomCastles.GetTown(K).TownType);
              Added.AddRoad := CustomCastles.GetTown(K).AddRoad;
              Added.Position := CustomCastles.GetTown(K).Position;
              Added.CustomName := CustomCastles.GetTown(K).CustomName;
              Added.RootTown := Fractions.GetFraction(I).Towns.GetTown(J);
              Added.PlayerName := PlayerName;
              Added.Parent := Fractions.GetFraction(I).Towns.GetTown(J);
              Added.AddedChilds := True;
            end;
            if (CustomVillages.Count > 0) or (CustomCastles.Count > 0) then AddedChilds := True;
          end;
        end;
      end;
end;

procedure TXGlobalMapGenerator.AddVillages;
var
  I, J, K, N, Count, Attempt: Integer;
  Child: TXTown;
  Offset, CandidatePosition: TAffineVector;
  Overlaps, Pending: Boolean;
  Player: TXPlayer;
begin
  Player := nil;
  Pending := False;
  for I := AllTowns.Count - 1 downto 0 do
    if not AllTowns.GetTown(I).AddedChilds then
    begin
      Pending := True;
      Break;
    end;
  while Pending do
  begin
    Pending := False;
    for I := AllTowns.Count - 1 downto 0 do
      with AllTowns.GetTown(I) do
      begin
        if not AddedChilds then
        begin
          if not Assigned(Player) or (Player.FCurrentPlayerName <> AllTowns.GetTown(I).PlayerName) then
            Player := TXProject(Project).Players.GetPlayerByName(AllTowns.GetTown(I).PlayerName);
          for J := 0 to TownType.Childs.Count - 1 do
            if Assigned(TownType.Childs.GetTownChild(J).TownType) then
            begin
              Count := TownType.Childs.GetTownChild(J).MinCount + OSWGeometry.Round(Random *
                (TownType.Childs.GetTownChild(J).MaxCount - TownType.Childs.GetTownChild(J).MinCount));
              for N := 0 to Count - 1 do
              begin
                Attempt := 0;
                while Attempt <= TownFailCount do
                begin
                  Offset := XVector;
                  ScaleVector(Offset, TownType.Size + Random * (TownType.ChildRadius - TownType.Size));
                  RotateVectorAroundY(Offset, Random * 2 * Pi);
                  CandidatePosition := VectorAdd(Position, Offset);
                  Overlaps := False;
                  for K := 0 to AllTowns.Count - 1 do
                    if VectorDistance2(CandidatePosition, AllTowns.GetTown(K).Position) <
                       Sqr(TownType.Childs.GetTownChild(J).TownType.Size + AllTowns.GetTown(K).TownType.Size) then
                    begin
                      Overlaps := True;
                      Break;
                    end;
                  if not Overlaps then
                  begin
                    Child := AllTowns.GetTown(I).Childs.AddTown(TownType.Childs.GetTownChild(J).TownType);
                    Child.Position := CandidatePosition;
                    Child.PlayerName := Player.FCurrentPlayerName;
                    Child.Parent := AllTowns.GetTown(I);
                    if not Assigned(AllTowns.GetTown(I).RootTown) then Child.RootTown := AllTowns.GetTown(I)
                    else Child.RootTown := AllTowns.GetTown(I).RootTown;
                    AllTowns.Add(Child);
                    if PutTown(Child, AllTowns.GetTown(I), Player, True) then Break;
                    AllTowns.Delete(AllTowns.Count - 1);
                    with AllTowns.GetTown(I).Childs do DeleteAndFree(Count - 1);
                  end;
                  Inc(Attempt);
                end;
              end;
            end;
          AddedChilds := True;
          Pending := True;
        end;
      end;
  end;
end;

procedure TXGlobalMapGenerator.CreateTownTrackNodes;
var
  I, J: Integer;
  UnreferencedPosition: TAffineVector;
  Node: TXTrackNode;
begin
  for I := 0 to Fractions.Count - 1 do
    for J := Fractions.GetFraction(I).Towns.Count - 1 downto 0 do
    with Fractions.GetFraction(I).Towns.GetTown(J) do
    begin
      if TownType.MakeRoad then
      begin
        Node := TownTrackNodes.AddTrackNode;
        Node.SetPosition(Position);
        Node.Name := Name;
      end;
    end;
  BuildTownConnections;
end;

procedure TXGlobalMapGenerator.AddGlobalCover;
var
  Placed, Decal: TXDecal;
  X, Y, I, J, K, Index: Integer;
  Pattern: TXPattern;
  RandomValue, DX, DY: Single;
  Position: TAffineVector;
begin
  TLog('Adding patterns...');
  for X := 0 to MapWidth - 1 do
    for Y := 0 to MapHeight - 1 do
      for I := 0 to GlobalCover.Count - 1 do
        with GlobalCover.GetGlobalTile(I) do
        begin
          if SurfaceMap[X, Y] = TileIndex then
            for J := 0 to AngleRangeList.Count - 1 do
              if IsInRange(AngleMap[X, Y], AngleRangeList.GetAngleRange(J).MinAngle,
                           AngleRangeList.GetAngleRange(J).MaxAngle) then
                for K := 0 to AngleRangeList.GetAngleRange(J).GlobalPatternList.Count - 1 do
                begin
                  Index := Random(AngleRangeList.GetAngleRange(J).GlobalPatternList.Count);
                  RandomValue := Random;
                  if RandomValue < AngleRangeList.GetAngleRange(J).GlobalPatternList.GetGlobalPattern(Index).Frequency then
                  begin
                    Pattern := AngleRangeList.GetAngleRange(J).GlobalPatternList.GetGlobalPattern(Index).Pattern;
                    Decal := AngleRangeList.GetAngleRange(J).GlobalPatternList.GetGlobalPattern(Index).Decal;
                    if Assigned(Pattern) then
                    begin
                      DX := Random;
                      DY := Random;
                      if NoIntersect then
                      begin
                        if TryPatternStand(ForestPlayer, Pattern, Decal, X - MapWidth div 2 + DX,
                                        Y - MapHeight div 2 + DY, Random(4) * (Pi * 0.5)) then;
                      end
                      else
                      begin
                        RandomValue := Random(4) * (Pi * 0.5);
                        Position := AffineVectorMake(X - MapWidth div 2 + DX, 0, Y - MapHeight div 2 + DY);
                        Pattern.Stand(ForestPlayer, Position[0], Position[2], RandomValue, False);
                        if Assigned(Decal) then
                        begin
                          Placed := TXProject(Project).Resource.DecalManager.AddNewDecal(Decal.Name);
                          Placed.Position.AsAffineVector := Position;
                          Placed.TexRollAngle := -RadToDeg(RandomValue);
                        end;
                      end;
                    end;
                  end;
                end;
        end;
end;

procedure TXGlobalMapGenerator.AddWater;
var
  X0, Y0, X1, Y1, Width, Height: Single;
  BlockX, BlockY, I, J: Integer;
  Field: TXWaterField;
  HasWater: Boolean;
begin
  Width := MapWidth / WaterBlocks;
  Height := MapHeight / WaterBlocks;
  for BlockX := 0 to WaterBlocks - 1 do
    for BlockY := 0 to WaterBlocks - 1 do
    begin
      X0 := BlockX * Width;
      Y0 := BlockY * Height;
      X1 := X0 + Width;
      Y1 := Y0 + Height;
      HasWater := False;
      for I := OSWGeometry.Floor(X0) to Math.Ceil(X1) do
        for J := OSWGeometry.Floor(Y0) to Math.Ceil(Y1) do
          if WaterMap[I, J] then
          begin
            HasWater := True;
            Break;
          end;
      if HasWater then
      begin
        X0 := X0 - MapWidth div 2;
        Y0 := Y0 - MapHeight div 2;
        X1 := X1 - MapWidth div 2;
        Y1 := Y1 - MapHeight div 2;
        Field := TXProject(Project).Map.WaterFields.AddWaterField;
        Field.SetRectangle(X0, Y0, X1, Y1);
        Field.SetOffsetY(WaterOffset);
        WaterMinY := Field.AbsoluteY;
        WaterMaxY := WaterMinY;
        WaterMinY := WaterMinY - Field.GetWaterManager.Shader.WaveAmp;
        WaterMaxY := WaterMaxY + Field.GetWaterManager.Shader.WaveAmp;
      end;
    end;
end;

procedure TXGlobalMapGenerator.AddWaterCollision;
var
  X, Y, I, J: Integer;
begin
  for X := 0 to MapWidth - 1 do
    for Y := 0 to MapHeight - 1 do
    begin
      if (HeightMap[X, Y] < WaterMinY) or (HeightMap[X + 1, Y] < WaterMinY) or
         (HeightMap[X + 1, Y + 1] < WaterMinY) or (HeightMap[X, Y + 1] < WaterMinY) then
        for I := 0 to 1 do
          for J := 0 to 1 do
            TXProject(Project).Map.World.Cells[2 * Y + J, 2 * X + I].Priority := WaterCollisionTag;
      if RiverMap[X, Y] > -1 then
        for I := 0 to 1 do
          for J := 0 to 1 do
            TXProject(Project).Map.World.Cells[2 * Y + J, 2 * X + I].Priority := WaterCollisionTag;
    end;
end;

procedure TXGlobalMapGenerator.ClearBridgesCollision;
var
  MinX, MaxX, MinY, MaxY: Single;
  BridgeIndex, I, J: Integer;
  Edge: TAffineVector;
  Box: TBoundingBox;
  Quad, CellQuad: TQuad;
begin
  for BridgeIndex := BridgePlayer.CountOfGameObject - 1 downto 0 do
  begin
    Box := BridgePlayer.GetGameObject(BridgeIndex).BoundingBoxUnscaled;
    for I := 0 to 7 do
      Box[I] := VectorTransform(Box[I], BridgePlayer.GetGameObject(BridgeIndex).AbsoluteMatrix);
    Edge := AffineVectorMake(VectorSubtract(Box[1], Box[0]));
    Quad[0] := VectorAdd(AffineVectorMake(Box[1]), Edge);
    Quad[1] := VectorSubtract(AffineVectorMake(Box[0]), Edge);
    Quad[2] := VectorSubtract(AffineVectorMake(Box[4]), Edge);
    Quad[3] := VectorAdd(AffineVectorMake(Box[5]), Edge);
    MinX := 3.4e38;
    MaxX := -3.4e38;
    MinY := 3.4e38;
    MaxY := -3.4e38;
    for I := 0 to 3 do
    begin
      if Quad[I][0] < MinX then MinX := Quad[I][0];
      if Quad[I][0] > MaxX then MaxX := Quad[I][0];
      if Quad[I][2] < MinY then MinY := Quad[I][2];
      if Quad[I][2] > MaxY then MaxY := Quad[I][2];
    end;
    with TXProject(Project).Map.World do
      for I := OSWGeometry.Floor(2 * MinX) to OSWGeometry.Floor(2 * MaxX) do
        for J := OSWGeometry.Floor(2 * MinY) to OSWGeometry.Floor(2 * MaxY) do
        begin
          CellQuad[0] := AffineVectorMake(I / 2, 0, J / 2);
          CellQuad[1] := AffineVectorMake((I + 1) / 2, 0, J / 2);
          CellQuad[2] := AffineVectorMake((I + 1) / 2, 0, (J + 1) / 2);
          CellQuad[3] := AffineVectorMake(I / 2, 0, (J + 1) / 2);
          // The collision test computes the cell bounds independently.
          if QuadrangleRectangleIntersect(Quad[0], Quad[1], Quad[2], Quad[3],
             I / 2, (I + 1) / 2, J / 2, (J + 1) / 2) then
            Cells[MapHeight + J, MapWidth + I].Priority := 1;
        end;
  end;
end;

procedure TXGlobalMapGenerator.RecalculateWaterMap;
var
  X, Y: Integer;
  Level: Single;
begin
  if TXProject(Project).Map.WaterFields.GetWaterFieldCount > 0 then
  begin
    Level := TXProject(Project).Map.WaterFields.GetByIndex(0).AbsoluteY;
    for X := 1 to MapWidth - 2 do
      for Y := 1 to MapHeight - 2 do
        WaterMap[X, Y] := (HeightMap[X, Y] < Level) or (HeightMap[X + 1, Y] < Level) or
                          (HeightMap[X + 1, Y + 1] < Level) or (HeightMap[X, Y + 1] < Level);
  end;
end;

procedure TXGlobalMapGenerator.AddBridges;
var
  I, Color: Integer;
  UnreferencedPrefix: array[0..3] of Byte;
  Angle: Single;
  UnreferencedBridgeLocals: array[0..7] of Byte;
  Position: TAffineVector;
  PatternName, DecalName: AnsiString;
  Span: Single;
  PatternIndex: Integer;
  Subset: TXRiverDecalSubset;
  Pattern: TXPattern;
  Road: TXDecalSet;
  Decal: TXDecal;
begin
  for I := 0 to BridgeInfoList.Count - 1 do
  begin
    PatternName := '';
    Span := 0;
    Position := BridgeInfoList.GetBridgeInfo(I).Position;
    Color := OSWGeometry.Round(Position[1]);
    Position[1] := 0;
    if TXProject(Project).Resource.GetDecalSetManager.RiverDecalSetList.Count > 0 then
      Subset := TXProject(Project).Resource.GetDecalSetManager.RiverDecalSetList.GetRiverDecalSet(0).GetRiverDecalSubsetByRiverColor(Color)
    else Subset := nil;
    if Assigned(Subset) then
    begin
      PatternIndex := BridgeInfoList.GetBridgeInfo(I).BridgePatternIndex;
      if Subset.Bridges.Count > PatternIndex then
      begin
        PatternName := Subset.Bridges.GetBridgePatternFreq(PatternIndex).PatternName;
        Span := Subset.Bridges.GetBridgePatternFreq(PatternIndex).Size;
      end;
    end;
    Pattern := TXProject(Project).Resource.PatternCollection.GetPatternByName(PatternName);
    if Assigned(Pattern) then
    begin
      Angle := GetAngleBetweenVectors(XVector, BridgeInfoList.GetBridgeInfo(I).Direction);
      Angle := DegToRad(Angle);
      Pattern.Stand(BridgePlayer, Position[0], Position[2], Angle, False);
      Road := GetDecalSetManager.DecalSetList.GetDecalSetByName(TownRoadName);
      DecalName := Road.EndDecalInfo.Name;
      if BridgeInfoList.GetBridgeInfo(I).PlaceDecals then
      begin
        Decal := TXProject(Project).GetDecalManager.AddNewDecal(DecalName);
        if Assigned(Decal) then
        begin
          Decal.SetScaleFactor(AffineVectorMake(Road.Scale, Road.Scale, 0));
          Decal.Position.AsAffineVector := VectorAdd(Position, VectorScale(BridgeInfoList.GetBridgeInfo(I).Direction, Span / 2));
          Decal.TexRollAngle := -90 - RadToDeg(Angle);
        end;
        Decal := TXProject(Project).GetDecalManager.AddNewDecal(DecalName);
        if Assigned(Decal) then
        begin
          Decal.SetScaleFactor(AffineVectorMake(Road.Scale, Road.Scale, 0));
          Decal.Position.AsAffineVector := VectorAdd(Position, VectorScale(BridgeInfoList.GetBridgeInfo(I).Direction, -Span / 2));
          Decal.TexRollAngle := 90 - RadToDeg(Angle);
        end;
      end;
    end;
  end;
end;

procedure TXGlobalMapGenerator.PrepareRiversTexture;
var
  LastDX, LastDY, NextDX, NextDY, BestTurn: Integer;
  StartX, StartY, NextX, NextY, EmptyCount, Width, BestWidth: Integer;
  BestDistance: Single;
  Found, Finished, Branch, Joined: Boolean;
  Source, Image: TBitmap;
  X, Y, DX, DY: Integer;
  Distance: Single;
begin
  TLog('Preparing rivers...');
  Source := TBitmap.Create;
  Image := TBitmap.Create;
  if FileStreamExists(UnpreparedRiversFileName) then
  begin
    Source.LoadFromFile(UnpreparedRiversFileName);
{$IFDEF FPC}
    Image.Assign(Source);
    EnsureBitmapFastRaw24(Image);
    Image.BeginUpdate(False);
    try
{$ELSE}
    Image.Width := Source.Width;
    Image.Height := Source.Height;
    for X := 0 to Source.Width - 1 do
      for Y := 0 to Source.Height - 1 do Image.Canvas.Pixels[X, Y] := Source.Canvas.Pixels[X, Y];
{$ENDIF}
    Found := True;
    while Found do
    begin
      Found := False;
      for X := 1 to Image.Width - 2 do
        for Y := 1 to Image.Height - 2 do
          if ({$IFDEF FPC}GlobalFastGetPixel(Image, X, Y){$ELSE}Image.Canvas.Pixels[X, Y]{$ENDIF} = RiverColor) and not Found and IsSinglePixel(X, Y, Image) then
          begin
            {$IFDEF FPC}GlobalFastSetPixel(Image, X, Y, RiverColors.GetRiverColorByWidth(1).Color){$ELSE}Image.Canvas.Pixels[X, Y] := RiverColors.GetRiverColorByWidth(1).Color{$ENDIF};
            Found := True;
            StartX := X;
            StartY := Y;
          end;
      if not Found then
      begin
        Found := FindUnrecognizedRivers(Image, StartX, StartY);
        if Found then
          {$IFDEF FPC}GlobalFastSetPixel(Image, StartX, StartY, RiverColors.GetRiverColorByWidth(1).Color){$ELSE}Image.Canvas.Pixels[StartX, StartY] := RiverColors.GetRiverColorByWidth(1).Color{$ENDIF};
      end;
      if Found then
      begin
        Finished := False;
        LastDX := 0;
        LastDY := 0;
        NextDX := 0;
        NextDY := 0;
        while not Finished do
        begin
          Finished := True;
          BestWidth := 0;
          NextX := -1;
          NextY := -1;
          Branch := False;
          BestTurn := MaxInt;
          BestDistance := 3.4e38;
          Width := -1;
          Joined := False;
          if Abs(LastDX) + Abs(LastDY) > 0 then
            for DX := -1 to 1 do
              for DY := -1 to 1 do
                if (Sqr(DX) + Sqr(DY) > 0) and ({$IFDEF FPC}GlobalFastGetPixel(Image, StartX + DX, StartY + DY){$ELSE}Image.Canvas.Pixels[StartX + DX, StartY + DY]{$ENDIF} = RiverColor) then
                  if not Joined and (Abs(DX - LastDX) + Abs(DY - LastDY) < 2) and
                    (CheckedPointsCount(StartX + DX, StartY + DY, Image) > 1) then
                  begin
                    {$IFDEF FPC}GlobalFastSetPixel(Image, StartX + DX, StartY + DY, GlobalFastGetPixel(Image, StartX, StartY)){$ELSE}Image.Canvas.Pixels[StartX + DX, StartY + DY] := Image.Canvas.Pixels[StartX, StartY]{$ENDIF};
                    Joined := True;
                  end;
          if not Joined then
            for DX := -1 to 1 do
              for DY := -1 to 1 do
                if (Sqr(DX) + Sqr(DY) > 0) and ({$IFDEF FPC}GlobalFastGetPixel(Image, StartX + DX, StartY + DY){$ELSE}Image.Canvas.Pixels[StartX + DX, StartY + DY]{$ENDIF} = RiverColor) then
                begin
                  Width := GetPointSize(StartX + DX, StartY + DY, Image, Distance, Branch);
                  EmptyCount := EmptyPointsCount(StartX + DX, StartY + DY, Image);
                  if (Width <= 3) or ((Width = 3) and (EmptyCount < 2)) or (EmptyCount < 1) then
                  begin
                    if not Branch and (Width > BestWidth) then
                    begin
                      if Abs(DX - LastDX) + Abs(DY - LastDY) < 3 then
                      begin
                        NextX := StartX + DX;
                        NextY := StartY + DY;
                        NextDX := DX;
                        NextDY := DY;
                        BestTurn := Abs(DX - LastDX) + Abs(DY - LastDY);
                        BestDistance := Distance;
                        BestWidth := Width;
                        Finished := False;
                      end;
                    end
                    else if (Width = BestWidth) and (Distance < BestDistance) and
                      (Abs(DX - LastDX) + Abs(DY - LastDY) < 3) then
                    begin
                      BestTurn := Abs(DX - LastDX) + Abs(DY - LastDY);
                      BestDistance := Distance;
                      NextX := StartX + DX;
                      NextY := StartY + DY;
                      NextDX := DX;
                      NextDY := DY;
                      BestWidth := Width;
                      Finished := False;
                    end;
                  end;
                end;
          if (BestWidth = 0) or Joined then
            Finished := True
          else
          begin
            {$IFDEF FPC}GlobalFastSetPixel(Image, NextX, NextY, RiverColors.GetRiverColorByWidth(BestWidth).Color){$ELSE}Image.Canvas.Pixels[NextX, NextY] := RiverColors.GetRiverColorByWidth(BestWidth).Color{$ENDIF};
            StartX := NextX;
            StartY := NextY;
            LastDX := NextDX;
            LastDY := NextDY;
          end;
        end;
      end
      else Break;
    end;
{$IFDEF FPC}
    finally
      Image.EndUpdate(False);
    end;
{$ENDIF}
    Image.SaveToFile(RiverMapFileName);
  end;
  Source.Destroy;
  Image.Destroy;
  TLog('Preparing rivers finished...');
end;

function TXGlobalMapGenerator.IsSinglePixel(X, Y: Integer; Image: TBitmap): Boolean;
var
  I, J, Count, PixColor: Integer;
  Generator: TXGlobalMapGenerator;
begin
  Count := 0;
  Result := False;
  Generator := TXGlobalMapGenerator(TXProject(Project).GlobalMapGen);
  if {$IFDEF FPC}GlobalFastGetPixel(Image, X, Y){$ELSE}Image.Canvas.Pixels[X, Y]{$ENDIF} = Generator.RiverColor then
    for I := -1 to 1 do
      for J := -1 to 1 do
        if Sqr(I) + Sqr(J) > 0 then
        begin
          PixColor := {$IFDEF FPC}GlobalFastGetPixel(Image, X + I, Y + J){$ELSE}Image.Canvas.Pixels[X + I, Y + J]{$ENDIF};
          if PixColor = Generator.RiverColor then Inc(Count);
          if (PixColor <> Generator.RiverColor) and
             (PixColor <> Generator.BgColor) then Exit;
        end;
  Result := Count = 1;
end;

function TXGlobalMapGenerator.GetRiverPixelCount(X, Y: Integer): Integer;
var
  Color, I, J, K: Integer;
begin
  Result := 0;
  if (X > -1) and (X < BitMap.Width) and (Y > -1) and (Y < BitMap.Height) then
    for I := -1 to 1 do
      for J := -1 to 1 do
        if (I <> 0) or (J <> 0) then
        begin
          Color := {$IFDEF FPC}GlobalFastGetPixel(BitMap, X + I, Y + J){$ELSE}BitMap.Canvas.Pixels[X + I, Y + J]{$ENDIF};
          for K := 0 to RiverColors.Count - 1 do
            if Color = RiverColors.GetRiverColor(K).Color then
            begin
              Inc(Result);
              Break;
            end;
        end;
end;

function TXGlobalMapGenerator.GetPointSize(X, Y: Integer; Image: TBitmap; var Distance: Single; var Branch: Boolean): Integer;
var
  DX, DY, Column, Row, MinX, MaxX, MinY, MaxY, Size, Count, PixColor: Integer;
  Found, Solid: Boolean;
  Best: Single;
begin
  Result := 0;
  Branch := False;
  if {$IFDEF FPC}GlobalFastGetPixel(Image, X, Y){$ELSE}Image.Canvas.Pixels[X, Y]{$ENDIF} <> RiverColor then Exit;
  Found := True;
  Size := 1;
  Best := 0;
  while Found do
  begin
    Found := False;
    Distance := Best;
    Best := 3.4e38;
    for DX := -Size + 1 to 0 do
      for DY := -Size + 1 to 0 do
      begin
        Solid := True;
        for Column := 0 to Size - 1 do
        begin
          for Row := 0 to Size - 1 do
            if {$IFDEF FPC}GlobalFastGetPixel(Image, X + DX + Column, Y + DY + Row){$ELSE}Image.Canvas.Pixels[X + DX + Column, Y + DY + Row]{$ENDIF} <> RiverColor then
            begin
              Solid := False;
              Break;
            end;
          if not Solid then Break;
        end;
        if Solid then
        begin
          if Sqrt(Sqr(DX + (Size - 1) / 2) + Sqr(DY + (Size - 1) / 2)) < Best then
            Best := Sqrt(Sqr(DX + (Size - 1) / 2) + Sqr(DY + (Size - 1) / 2));
          Found := True;
        end;
      end;
    if Found then Inc(Size);
  end;
  Count := 0;
  MinX := MaxInt;
  MinY := MaxInt;
  MaxX := -MaxInt;
  MaxY := -MaxInt;
  for DX := -1 to 1 do
    for DY := -1 to 1 do
      if Sqr(DX) + Sqr(DY) > 0 then
      begin
        PixColor := {$IFDEF FPC}GlobalFastGetPixel(Image, X + DX, Y + DY){$ELSE}Image.Canvas.Pixels[X + DX, Y + DY]{$ENDIF};
        if (PixColor <> RiverColor) and (PixColor <> BgColor) then
        begin
          if DX > MaxX then MaxX := DX;
          if DY > MaxY then MaxY := DY;
          if DX < MinX then MinX := DX;
          if DY < MinY then MinY := DY;
          Inc(Count);
        end;
      end;
  if Count >= 3 then Branch := True;
  if (Abs(MaxX - MinX) = 2) or (Abs(MaxY - MinY) = 2) then Branch := True;
  Result := Size - 1;
end;

function TXGlobalMapGenerator.EmptyPointsCount(X, Y: Integer; Image: TBitmap): Integer;
var
  I, J: Integer;
begin
  Result := 0;
  for I := -1 to 1 do
    for J := -1 to 1 do
      if (Sqr(I) + Sqr(J) > 0) and ({$IFDEF FPC}GlobalFastGetPixel(Image, X + I, Y + J){$ELSE}Image.Canvas.Pixels[X + I, Y + J]{$ENDIF} = BgColor) then
        Inc(Result);
end;

function TXGlobalMapGenerator.CheckedPointsCount(X, Y: Integer; Image: TBitmap): Integer;
var
  I, J, Color: Integer;
begin
  Result := 0;
  for I := -1 to 1 do
    for J := -1 to 1 do
      if Sqr(I) + Sqr(J) > 0 then
      begin
        Color := {$IFDEF FPC}GlobalFastGetPixel(Image, X + I, Y + J){$ELSE}Image.Canvas.Pixels[X + I, Y + J]{$ENDIF};
        if (Color <> BgColor) and (Color <> RiverColor) and (Color <> UnrecognizedColor) then
          Inc(Result);
      end;
end;

function TXGlobalMapGenerator.IsRiverPixel(X, Y: Integer): Boolean;
var
  I, Color: Integer;
begin
  Color := {$IFDEF FPC}GlobalFastGetPixel(BitMap, X, Y){$ELSE}BitMap.Canvas.Pixels[X, Y]{$ENDIF};
  if Color = BgColor then
  begin
    Result := False;
    Exit;
  end;
  for I := 0 to RiverColors.Count - 1 do
    if Color = RiverColors.GetRiverColor(I).Color then
    begin
      Result := True;
      Exit;
    end;
  Result := False;
end;

function TXGlobalMapGenerator.IsPixelInCorner(X, Y: Integer): Boolean;
begin
  Result := False;
  if IsRiverPixel(X, Y) then
    if (IsRiverPixel(X - 1, Y) and (IsRiverPixel(X - 1, Y - 1) or IsRiverPixel(X - 1, Y + 1))) or
       (IsRiverPixel(X + 1, Y) and (IsRiverPixel(X + 1, Y - 1) or IsRiverPixel(X + 1, Y + 1))) or
       (IsRiverPixel(X, Y - 1) and (IsRiverPixel(X - 1, Y - 1) or IsRiverPixel(X + 1, Y - 1))) or
       (IsRiverPixel(X, Y + 1) and (IsRiverPixel(X - 1, Y + 1) or IsRiverPixel(X + 1, Y + 1))) then
      Result := True;
end;

function TXGlobalMapGenerator.IsDeadlockPixel(X, Y: Integer): Boolean;
var
  I, J, FirstX, FirstY, OtherX, OtherY: Integer;
begin
  FirstX := -1;
  FirstY := -1;
  OtherX := -1;
  OtherY := -1;
  if IsRiverPixel(X, Y) then
    for I := -1 to 1 do
      for J := -1 to 1 do
        if ((I <> 0) or (J <> 0)) and IsRiverPixel(X + I, Y + J) then
          if FirstX = -1 then
          begin
            FirstX := X + I;
            FirstY := Y + J;
          end
          else
          begin
            if X + I <> FirstX then OtherX := X + I;
            if Y + J <> FirstY then OtherY := Y + J;
          end;
  Result := (OtherX = -1) or (OtherY = -1);
end;

function TXGlobalMapGenerator.IsRiverStart(X, Y: Integer): Boolean;
var
  I, DX, DY: Integer;
  Color: TColor;
  Subset: TXRiverDecalSubset;
begin
  Result := False;
  Color := {$IFDEF FPC}GlobalFastGetPixel(BitMap, X, Y){$ELSE}BitMap.Canvas.Pixels[X, Y]{$ENDIF};
  for I := 0 to RiverColors.Count - 1 do
    if RiverColors.GetRiverColor(I).Color = Color then
    begin
      Subset := TXProject(Project).Resource.DecalSetManager.FRiverDecalSetList.GetRiverDecalSet(0).GetRiverDecalSubsetByRiverColor(Color);
      if Assigned(Subset) and (Subset.StartRiverColor > -1) then
        for DX := -1 to 1 do
          for DY := -1 to 1 do
            if not Result and ((DX <> 0) or (DY <> 0)) and
               ({$IFDEF FPC}GlobalFastGetPixel(BitMap, X + DX, Y + DY){$ELSE}BitMap.Canvas.Pixels[X + DX, Y + DY]{$ENDIF} = Subset.StartRiverColor) then Result := True;
      Exit;
    end;
end;

function TXGlobalMapGenerator.IsRiverDelta(X, Y: Integer): Boolean;
var
  I, DX, DY: Integer;
  Color: TColor;
  Subset: TXRiverDecalSubset;
begin
  Result := False;
  Color := {$IFDEF FPC}GlobalFastGetPixel(BitMap, X, Y){$ELSE}BitMap.Canvas.Pixels[X, Y]{$ENDIF};
  for I := 0 to RiverColors.Count - 1 do
    if RiverColors.GetRiverColor(I).Color = Color then
    begin
      Subset := TXProject(Project).Resource.DecalSetManager.FRiverDecalSetList.GetRiverDecalSet(0).GetRiverDecalSubsetByRiverColor(Color);
      if Assigned(Subset) and (Subset.DeltaRiverColor > -1) then
        for DX := -1 to 1 do
          for DY := -1 to 1 do
            if not Result and ((DX <> 0) or (DY <> 0)) and
               ({$IFDEF FPC}GlobalFastGetPixel(BitMap, X + DX, Y + DY){$ELSE}BitMap.Canvas.Pixels[X + DX, Y + DY]{$ENDIF} = Subset.DeltaRiverColor) then Result := True;
      Exit;
    end;
end;

function TXGlobalMapGenerator.GetRiverWidthByColor(Color: Integer): Integer;
var
  I: Integer;
begin
  for I := 0 to RiverColors.Count - 1 do
    if RiverColors.GetRiverColor(I).Color = Color then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;

function TXGlobalMapGenerator.FindUnrecognizedRivers(Image: TBitmap; var StartX, StartY: Integer): Boolean;
var
  X, Y, DX, DY, Left, Right, Top, Bottom, Neighbours, C: Integer;
  OpenX, OpenY: Boolean;
begin
  Result := False;
  StartX := -1;
  StartY := -1;
  for X := 0 to Image.Width - 1 do
    for Y := 0 to Image.Height - 1 do
      if {$IFDEF FPC}GlobalFastGetPixel(Image, X, Y){$ELSE}Image.Canvas.Pixels[X, Y]{$ENDIF} = RiverColor then
      begin
        DX := 0;
        DY := 0;
        OpenX := True;
        OpenY := True;
        C := {$IFDEF FPC}GlobalFastGetPixel(Image, X + DX, Y){$ELSE}Image.Canvas.Pixels[X + DX, Y]{$ENDIF};
        while (C = RiverColor) or (C = UnrecognizedColor) do
        begin
          Dec(DX);
          C := {$IFDEF FPC}GlobalFastGetPixel(Image, X + DX, Y){$ELSE}Image.Canvas.Pixels[X + DX, Y]{$ENDIF};
        end;
        if C <> BgColor then OpenX := False;
        Inc(DX);
        Left := X + DX;
        C := {$IFDEF FPC}GlobalFastGetPixel(Image, X + DX, Y){$ELSE}Image.Canvas.Pixels[X + DX, Y]{$ENDIF};
        while (C = RiverColor) or (C = UnrecognizedColor) do
        begin
          Inc(DX);
          C := {$IFDEF FPC}GlobalFastGetPixel(Image, X + DX, Y){$ELSE}Image.Canvas.Pixels[X + DX, Y]{$ENDIF};
        end;
        if C <> BgColor then OpenX := False;
        Right := X + DX - 1;
        C := {$IFDEF FPC}GlobalFastGetPixel(Image, X, Y + DY){$ELSE}Image.Canvas.Pixels[X, Y + DY]{$ENDIF};
        while (C = RiverColor) or (C = UnrecognizedColor) do
        begin
          Dec(DY);
          C := {$IFDEF FPC}GlobalFastGetPixel(Image, X, Y + DY){$ELSE}Image.Canvas.Pixels[X, Y + DY]{$ENDIF};
        end;
        if C <> BgColor then OpenY := False;
        Inc(DY);
        Top := Y + DY;
        C := {$IFDEF FPC}GlobalFastGetPixel(Image, X, Y + DY){$ELSE}Image.Canvas.Pixels[X, Y + DY]{$ENDIF};
        while (C = RiverColor) or (C = UnrecognizedColor) do
        begin
          Inc(DY);
          C := {$IFDEF FPC}GlobalFastGetPixel(Image, X, Y + DY){$ELSE}Image.Canvas.Pixels[X, Y + DY]{$ENDIF};
        end;
        if C <> BgColor then OpenY := False;
        Bottom := Y + DY - 1;
        if (OpenX and (Right - Left <= Bottom - Top)) or (OpenY and (Right - Left >= Bottom - Top)) then
        begin
          {$IFDEF FPC}GlobalFastSetPixel(Image, X, Y, UnrecognizedColor){$ELSE}Image.Canvas.Pixels[X, Y] := UnrecognizedColor{$ENDIF};
          Result := True;
        end;
      end;
  if Result then
  begin
    for X := 0 to Image.Width - 1 do
      for Y := 0 to Image.Height - 1 do
        if (StartX = -1) and (StartY = -1) then
          if ({$IFDEF FPC}GlobalFastGetPixel(Image, X, Y){$ELSE}Image.Canvas.Pixels[X, Y]{$ENDIF} = UnrecognizedColor) and (EmptyPointsCount(X, Y, Image) = 0) and (CheckedPointsCount(X, Y, Image) > 0) then
          begin
            StartX := X;
            StartY := Y;
          end;
    for X := 0 to Image.Width - 1 do
      for Y := 0 to Image.Height - 1 do
        if (StartX = -1) and (StartY = -1) then
          if (EmptyPointsCount(X, Y, Image) = 0) and ({$IFDEF FPC}GlobalFastGetPixel(Image, X, Y){$ELSE}Image.Canvas.Pixels[X, Y]{$ENDIF} = UnrecognizedColor) then
            if (StartX = -1) and (StartY = -1) then
            begin
              Neighbours := 0;
              for DX := -1 to 1 do
                for DY := -1 to 1 do
                  if {$IFDEF FPC}GlobalFastGetPixel(Image, X + DX, Y + DY){$ELSE}Image.Canvas.Pixels[X + DX, Y + DY]{$ENDIF} = UnrecognizedColor then Inc(Neighbours);
              if Neighbours = 2 then
              begin
                StartX := X;
                StartY := Y;
              end;
            end;
    for X := 0 to Image.Width - 1 do
      for Y := 0 to Image.Height - 1 do
        if {$IFDEF FPC}GlobalFastGetPixel(Image, X, Y){$ELSE}Image.Canvas.Pixels[X, Y]{$ENDIF} = UnrecognizedColor then
          {$IFDEF FPC}GlobalFastSetPixel(Image, X, Y, RiverColor){$ELSE}Image.Canvas.Pixels[X, Y] := RiverColor{$ENDIF};
  end;
  Result := Result and (StartX > -1) and (StartY > -1);
end;

procedure TXGlobalMapGenerator.FindRiverKeyPoints;
var
  X, Y, Column, Row, UnusedCoordinate: Integer;
  Found, Trimmed, Moved, Reached: Boolean;
  UnusedIndex, I, J, K, L, Traced: Integer;
  PixelX, PixelY, PreviousY: Integer;
  TerrainWidth, TerrainHeight, Neighbours, UnusedCount, Branches: Integer;
  Radius, FirstPoint, SeedCount: Integer;
  PixelColor: Integer;
  // The editor stores the previous pixel color even though it never reads it back.
  PreviousColor: Integer;
  Travelled: Single;
  RiverSet: TXRiverDecalSet;
  Point, Other, UnusedPoint: TXRiverKeyPoint;
  Offset: TAffineVector;
begin
  Radius := 3;
  FirstPoint := RiverKeyPoints.Count;
  BitMap.LoadFromFile(RiverMapFileName);
{$IFDEF FPC}
  EnsureBitmapFastRaw24(BitMap);
  BitMap.BeginUpdate(False);
  try
{$ENDIF}
  with TXProject(Project).Resource.DecalSetManager do
    if RiverDecalSetList.Count > 0 then
    begin
      TerrainWidth := Terrain.Width;
      TerrainHeight := Terrain.Height;
      RiverSet := RiverDecalSetList.GetRiverDecalSet(0);
      if not GetRiverPoints then RiverKeyPoints.Clean;

      Found := True;
      // The temporary Y coordinate carries the river color used to choose decals.
      for Column := 0 to BitMap.Width - 1 do
        for Row := 0 to BitMap.Height - 1 do
          if IsRiverPixel(Column, Row) and (GetRiverPixelCount(Column, Row) > 2) and not IsPixelInCorner(Column, Row) then
          begin
            Found := True;
            if Found then
            begin
              Point := RiverKeyPoints.AddRiverKeyPoint;
              Point.SetPosition(AffineVectorMake(Column * MapWidth / BitMap.Width,
                {$IFDEF FPC}GlobalFastGetPixel(BitMap, Column, Row){$ELSE}BitMap.Canvas.Pixels[Column, Row]{$ENDIF},
                Row * MapHeight / BitMap.Height));
            end;
          end;
      for Column := 0 to BitMap.Width - 1 do
        for Row := 0 to BitMap.Height - 1 do
          if IsRiverPixel(Column, Row) and (GetRiverPixelCount(Column, Row) = 1) then
          begin
            Point := RiverKeyPoints.AddRiverKeyPoint;
            Point.SetPosition(AffineVectorMake(Column * MapWidth / BitMap.Width,
              {$IFDEF FPC}GlobalFastGetPixel(BitMap, Column, Row){$ELSE}BitMap.Canvas.Pixels[Column, Row]{$ENDIF},
              Row * MapHeight / BitMap.Height));
          end;

      SeedCount := RiverKeyPoints.Count;
      Found := True;
      Traced := 0;
      while Found do
      begin
        // Prune short branches around the original junctions before tracing an endpoint.
        Trimmed := True;
        while Trimmed do
        begin
          Trimmed := False;
          for I := 0 to SeedCount - 1 do
            if not Trimmed then
            begin
              K := OSWGeometry.Round(RiverKeyPoints.GetRiverKeyPoint(I).Position[0] * BitMap.Width / MapWidth);
              L := OSWGeometry.Round(RiverKeyPoints.GetRiverKeyPoint(I).Position[2] * BitMap.Height / MapHeight);
              if IsRiverPixel(K, L) then
              begin
                Branches := 0;
                for X := -Radius to Radius do
                  for Y := -Radius to Radius do
                    if ((X <> 0) or (Y <> 0)) and IsRiverPixel(K + X, L + Y) then
                    begin
                      Neighbours := GetRiverPixelCount(K + X, L + Y);
                      if (Neighbours = 1) or ((Neighbours = 2) and IsPixelInCorner(K + X, L + Y)) then
                        Inc(Branches);
                    end;
                Trimmed := (Branches > 1) or ((Branches = 1) and (GetRiverPixelCount(K, L) = 2));
              end;
            end;
          if Trimmed then
          begin
            Dec(I);
            for X := -Radius to Radius do
              for Y := -Radius to Radius do
                if ((X <> 0) or (Y <> 0)) and IsRiverPixel(K + X, L + Y) then
                begin
                  Neighbours := GetRiverPixelCount(K + X, L + Y);
                  if (Neighbours = 1) or ((Neighbours = 2) and IsPixelInCorner(K + X, L + Y)) then
                    {$IFDEF FPC}GlobalFastSetPixel(BitMap, K + X, L + Y, BgColor){$ELSE}BitMap.Canvas.Pixels[K + X, L + Y] := BgColor{$ENDIF};
                end;
          end;
        end;

        Found := False;
        PixelX := -1;
        PixelY := -1;
        PixelColor := -1;
        for I := 0 to RiverKeyPoints.Count - 1 do
        begin
          X := OSWGeometry.Round(RiverKeyPoints.GetRiverKeyPoint(I).Position[0] * BitMap.Width / MapWidth);
          Y := OSWGeometry.Round(RiverKeyPoints.GetRiverKeyPoint(I).Position[2] * BitMap.Height / MapHeight);
          if not Found and IsRiverPixel(X, Y) and (GetRiverPixelCount(X, Y) = 1) then
          begin
            Point := RiverKeyPoints.GetRiverKeyPoint(I);
            if IsRiverStart(X, Y) then Point.Start := True;
            if IsRiverDelta(X, Y) then Point.Delta := True;
            PixelX := X;
            PixelY := Y;
            PixelColor := {$IFDEF FPC}GlobalFastGetPixel(BitMap, X, Y){$ELSE}BitMap.Canvas.Pixels[X, Y]{$ENDIF};
            Found := True;
            Break;
          end;
        end;
        if not Found then Break;

        X := PixelX;
        PreviousY := PixelY;
        PreviousColor := PixelColor;
        Reached := False;
        Travelled := 0;
        while not Reached do
        begin
          Moved := False;
          Reached := False;
          for I := -1 to 1 do
            for J := -1 to 1 do
              if not Moved then
                if not Reached then
                  if ((I <> 0) or ((J <> 0) and ((PixelX + I <> X) or (PixelY + J <> PreviousY)))) and
                     IsRiverPixel(PixelX + I, PixelY + J) then
                  begin
                    Neighbours := GetRiverPixelCount(PixelX + I, PixelY + J);
                    if (Neighbours = 2) or ((Neighbours = 3) and IsPixelInCorner(PixelX + I, PixelY + J)) then
                    begin
                      X := PixelX;
                      PreviousY := PixelY;
                      PixelX := PixelX + I;
                      PixelY := PixelY + J;
                      Moved := True;
                      Travelled := Travelled + Sqrt(Sqr(I * MapWidth / BitMap.Width) + Sqr(J * MapHeight / BitMap.Height));
                      if ({$IFDEF FPC}GlobalFastGetPixel(BitMap, PixelX, PixelY){$ELSE}BitMap.Canvas.Pixels[PixelX, PixelY]{$ENDIF} <> PixelColor) or (Travelled >= RiverPointsDistance) then
                      begin
                        Other := RiverKeyPoints.AddRiverKeyPoint;
                        Other.SetPosition(AffineVectorMake(PixelX * MapWidth / BitMap.Width, PixelColor,
                          PixelY * MapHeight / BitMap.Height));
                        PixelColor := {$IFDEF FPC}GlobalFastGetPixel(BitMap, PixelX, PixelY){$ELSE}BitMap.Canvas.Pixels[PixelX, PixelY]{$ENDIF};
                        Point.LinkNames.Add(Other.Name);
                        Point.Links.Add(Other);
                        Other.LinkNames.Add(Point.Name);
                        Other.Links.Add(Point);
                        Point := Other;
                        Travelled := 0;
                      end;
                      {$IFDEF FPC}GlobalFastSetPixel(BitMap, X, PreviousY, BgColor){$ELSE}BitMap.Canvas.Pixels[X, PreviousY] := BgColor{$ENDIF};
                    end
                    else if (Neighbours > 3) or (Neighbours = 1) or
                            ((Neighbours = 3) and not IsPixelInCorner(PixelX + I, PixelY + J)) then
                    begin
                      Other := nil;
                      for K := 0 to RiverKeyPoints.Count - 1 do
                        if VectorDistance2D(AffineVectorMake((PixelX + I) * MapWidth / BitMap.Width, 0,
                            (PixelY + J) * MapHeight / BitMap.Height), RiverKeyPoints.GetRiverKeyPoint(K).Position) <
                            Radius * MapWidth / BitMap.Width then
                        begin
                          Other := RiverKeyPoints.GetRiverKeyPoint(K);
                          Break;
                        end;
                      if Other = nil then
                      begin
                        Other := RiverKeyPoints.AddRiverKeyPoint;
                        Other.SetPosition(AffineVectorMake((PixelX + I) * MapWidth / BitMap.Width,
                          {$IFDEF FPC}GlobalFastGetPixel(BitMap, PixelX + I, PixelY + J){$ELSE}BitMap.Canvas.Pixels[PixelX + I, PixelY + J]{$ENDIF}, (PixelY + J) * MapHeight / BitMap.Height));
                        if IsRiverStart(PixelX + I, PixelY + J) then Other.Start := True;
                        if IsRiverDelta(PixelX + I, PixelY + J) then Other.Delta := True;
                      end
                      else if Other.Links.Count > 0 then
                        for K := -1 to 1 do
                          for L := -1 to 1 do
                            if ((K <> 0) or (L <> 0)) and IsRiverPixel(PixelX + I + K, PixelY + J + L) then
                            begin
                              Neighbours := GetRiverPixelCount(PixelX + I + K, PixelY + J + L);
                              if IsDeadlockPixel(PixelX + I + K, PixelY + J + L) then
                                {$IFDEF FPC}GlobalFastSetPixel(BitMap, PixelX + I + K, PixelY + J + L, BgColor){$ELSE}BitMap.Canvas.Pixels[PixelX + I + K, PixelY + J + L] := BgColor{$ENDIF};
                            end;
                      Point.LinkNames.Add(Other.Name);
                      Point.Links.Add(Other);
                      Other.LinkNames.Add(Point.Name);
                      Other.Links.Add(Point);
                      Reached := True;
                    end;
                  end;
        end;
      end;

      Offset := AffineVectorMake(-TerrainWidth / 2, 0, -TerrainHeight / 2);
      for X := FirstPoint to RiverKeyPoints.Count - 1 do
        RiverKeyPoints.GetRiverKeyPoint(X).SetPosition(VectorAdd(RiverKeyPoints.GetRiverKeyPoint(X).Position, Offset));
      for X := RiverKeyPoints.Count - 1 downto 0 do
        RiverKeyPoints.GetRiverKeyPoint(X).DeleteNeighbourNode(RiverKeyPoints.GetRiverKeyPoint(X));
      RiverKeyPoints.MergeTrackNodes(1);
    end;
{$IFDEF FPC}
  finally
    BitMap.EndUpdate(False);
  end;
{$ENDIF}
end;

procedure TXGlobalMapGenerator.TipRiverKeyPoints;
var
  I: Integer;
  Marker: TXGameObject;
begin
  ForestPlayer := TXProject(Project).Players.GetPlayerByName(ForestPlayerName);
  if not Assigned(ForestPlayer) then
    with TXProject(Project).Players do
    begin
      ForestPlayer := Add;
      ForestPlayer.FCurrentPlayerName := ForestPlayerName;
      ForestPlayer.SetPlayerRace(GetRaces.FindRaceByName(ForestPlayerRace));
    end
  else ForestPlayer.DestroyGameObjects;
  for I := 0 to RiverKeyPoints.Count - 1 do
  begin
    Marker := ForestPlayer.AddNewGameObject('forest', 'pine.trunk', RiverKeyPoints.GetRiverKeyPoint(I).Position,
      nil, nil, nil, nil, nil, nil, nil);
    Marker.Scale.Scale(0.3);
  end;
end;

procedure TXGlobalMapGenerator.GenerateRivers;
var
  FirstStart, FirstDelta, LastStart, LastDelta: Boolean;
  Radius, I, J, DecalIndex, ColorIndex: Integer;
  Pending, Found: Boolean;
  // Unused scan locals inferred from the stack layout and FindRiverKeyPoints.
  X, Y, K, L, PixelX, PixelY: Integer;
  TerrainWidth, TerrainHeight, Neighbours, Branches: Integer;
  Travelled, BestAngle: Single;
  RiverSet: TXRiverDecalSet;
  Previous, Current, First: TXRiverKeyPoint;
  HighestColor: Integer;
  Offset, Direction, OtherDirection: TAffineVector;
begin
  TLog('Adding rivers...');
  Radius := 3;
  BitMap.LoadFromFile(RiverMapFileName);
  with TXProject(Project).Resource.DecalSetManager do
    if RiverDecalSetList.Count > 0 then
    begin
      RiverKeyPoints.Clean;
      RiverDecalFirstInd := TXProject(Project).Resource.DecalManager.Count;
      if LoadRivers then RiverKeyPoints.LoadFromFile(RiverKeyPointsFileName);
      if GetRiverPoints then FindRiverKeyPoints;
      RiverSet := RiverDecalSetList.GetRiverDecalSet(0);
      Pending := True;
      while Pending do
      begin
        Pending := False;
        Previous := nil;
        for I := 0 to RiverKeyPoints.Count - 1 do
          if not Pending and Assigned(RiverKeyPoints.GetRiverKeyPoint(I).Decal) then
            for J := 0 to RiverKeyPoints.GetRiverKeyPoint(I).Links.Count - 1 do
              if not Assigned(RiverKeyPoints.GetRiverKeyPoint(I).GetNeighbourNode(J).Decal) then
              begin
                Previous := RiverKeyPoints.GetRiverKeyPoint(I);
                Pending := True;
                Break;
              end;
        HighestColor := -1;
        if Previous = nil then
          for I := 0 to RiverKeyPoints.Count - 1 do
            if not Assigned(RiverKeyPoints.GetRiverKeyPoint(I).Decal) and (RiverKeyPoints.GetRiverKeyPoint(I).Links.Count = 1) then
            begin
              ColorIndex := GetDecalSetManager.RiverDecalSetList.GetRiverDecalSet(0).GetSubsetIndexByRiverColor(
                OSWGeometry.Round(RiverKeyPoints.GetRiverKeyPoint(I).Position[1]));
              if (Previous = nil) or (ColorIndex > HighestColor) then
              begin
                if ColorIndex > HighestColor then HighestColor := ColorIndex;
                Previous := RiverKeyPoints.GetRiverKeyPoint(I);
                Pending := True;
              end;
            end;
        if Assigned(Previous) then
        begin
          RiverPositionsList.Clear;
          ConnectedIndices.Clear;
          TmpList.Clear;
          FirstStart := False;
          FirstDelta := False;
          LastStart := False;
          LastDelta := False;
          First := Previous;
          FirstStart := First.Start;
          FirstDelta := First.Delta;
          Current := Previous;
          RiverPositionsList.Add(Previous.Position);
          TmpList.Add(Previous);
          Found := True;
          while Found do
          begin
            Found := False;
            BestAngle := 3.4E38;
            HighestColor := -1;
            for I := 0 to Current.Links.Count - 1 do
              if (Current.GetNeighbourNode(I) <> Previous) and not Assigned(Current.GetNeighbourNode(I).Decal) then
              begin
                if Previous <> Current then
                begin
                  ColorIndex := GetDecalSetManager.RiverDecalSetList.GetRiverDecalSet(0).GetSubsetIndexByRiverColor(
                    OSWGeometry.Round(Current.GetNeighbourNode(I).Position[1]));
                  if ColorIndex > HighestColor then
                  begin
                    BestAngle := 3.4E38;
                    HighestColor := ColorIndex;
                  end;
                  Direction := VectorSubtract(Current.Position, Previous.Position);
                  OtherDirection := VectorSubtract(Current.GetNeighbourNode(I).Position, Current.Position);
                  if Abs(GetAngleBetweenVectors(Direction, OtherDirection)) < BestAngle then
                  begin
                    BestAngle := Abs(GetAngleBetweenVectors(Direction, OtherDirection));
                    J := I;
                    Found := True;
                  end;
                end
                else
                begin
                  J := I;
                  Found := True;
                  Break;
                end;
              end;
            if Found then
            begin
              Previous := Current;
              RiverPositionsList.Add(Current.GetNeighbourNode(J).Position);
              TmpList.Add(Previous.GetNeighbourNode(J));
              Current := Previous.GetNeighbourNode(J);
              LastStart := Current.Start;
              LastDelta := Current.Delta;
            end;
          end;
          BuildRiverConnections(RiverSet.Name, RiverPositionsList, First.Decal, First.RiverDecalInfo,
            FirstStart, FirstDelta, LastStart, LastDelta, First.Switched, True);
          if TmpList.Count = DecalList.Count then
            for DecalIndex := 0 to DecalList.Count - 1 do
            begin
              Previous := TXRiverKeyPoint(TmpList[DecalIndex]);
              if not Assigned(Previous.Decal) then
              begin
                Previous.Decal := TXDecal(DecalList[DecalIndex]);
                Previous.RiverDecalInfo := TXRiverDecalInfo(RiverDecalInfoList[DecalIndex]);
                Previous.Switched := Boolean(SwitchedList[DecalIndex]);
              end;
            end;
        end;
      end;
      RiverDecalLastInd := TXProject(Project).Resource.DecalManager.Count - 1;
    end;
  PutRiverPatternMap;
end;

procedure TXGlobalMapGenerator.SmoothPoint(X, Y: Integer; Factor, Radius: Single);
var
  I, J: Integer;
begin
  for I := -OSWGeometry.Floor(Radius) to OSWGeometry.Floor(Radius) do
    for J := -OSWGeometry.Floor(Radius) to OSWGeometry.Floor(Radius) do
      if IsInRange(X + I, 1, MapWidth - 1) and IsInRange(Y + J, 1, MapHeight - 1) and
         (Sqr(I) + Sqr(J) < Sqr(Radius)) then
        HeightMap[X + I, Y + J] := (1 - Factor) * HeightMap[X + I, Y + J] +
          (HeightMap[X + I - 1, Y + J] + HeightMap[X + I + 1, Y + J] +
           HeightMap[X + I, Y + J - 1] + HeightMap[X + I, Y + J + 1]) * Factor / 4;
end;

procedure TXGlobalMapGenerator.SmoothWaterLine;
var
  Pass, X, Y: Integer;
begin
  for Pass := 0 to WaterSmoothPasses - 1 do
    for X := 1 to MapWidth - 2 do
      for Y := 1 to MapHeight - 2 do
        if not WaterMap[X, Y] and
          (WaterMap[X - 1, Y] or WaterMap[X + 1, Y] or WaterMap[X, Y - 1] or WaterMap[X, Y + 1] or
           WaterMap[X - 1, Y - 1] or WaterMap[X + 1, Y - 1] or WaterMap[X - 1, Y + 1] or WaterMap[X + 1, Y + 1]) then
          SmoothPoint(X, Y, WaterSmoothFactor, WaterSmoothRadius);
end;

procedure TXGlobalMapGenerator.BuildTownConnections;
var
  I, J, FromNode, ToNode, FromIndex, ToIndex: Integer;
  Nearest: Single;
begin
  if TownTrackNodes.Count < 2 then Exit;
  ConnectedIndices.Clear;
  UnconnectedIndices.Clear;
  for I := 0 to TownTrackNodes.Count - 1 do UnconnectedIndices.Add(I);
  Nearest := 3.4e38;
  FromIndex := -1;
  ToIndex := -1;
  FromNode := -1;
  ToNode := -1;
  for I := 0 to UnconnectedIndices.Count - 1 do
    for J := I + 1 to UnconnectedIndices.Count - 1 do
      if VectorDistance2D(TownTrackNodes.GetTrackNode(UnconnectedIndices[I]).Position,
                          TownTrackNodes.GetTrackNode(UnconnectedIndices[J]).Position) < Nearest then
      begin
        FromIndex := I;
        ToIndex := J;
        FromNode := UnconnectedIndices[FromIndex];
        ToNode := UnconnectedIndices[ToIndex];
        Nearest := VectorDistance(TownTrackNodes.GetTrackNode(UnconnectedIndices[I]).Position,
                                  TownTrackNodes.GetTrackNode(UnconnectedIndices[J]).Position);
      end;
  ConnectedIndices.Add(FromNode);
  ConnectedIndices.Add(ToNode);
  UnconnectedIndices.Delete(ToIndex);
  UnconnectedIndices.Delete(FromIndex);
  if not CheckWater(TownTrackNodes.GetTrackNode(FromNode).Position, TownTrackNodes.GetTrackNode(ToNode).Position) then
  begin
    TownTrackNodes.GetTrackNode(FromNode).LinkNames.Add(TownTrackNodes.GetTrackNode(ToNode).Name);
    TownTrackNodes.GetTrackNode(FromNode).Links.Add(TownTrackNodes.GetTrackNode(ToNode));
  end;
  while UnconnectedIndices.Count > 0 do
  begin
    Nearest := 3.4e38;
    FromIndex := -1;
    ToIndex := -1;
    FromNode := -1;
    ToNode := -1;
    for I := 0 to ConnectedIndices.Count - 1 do
      for J := 0 to UnconnectedIndices.Count - 1 do
        if VectorDistance(TownTrackNodes.GetTrackNode(ConnectedIndices[I]).Position,
                          TownTrackNodes.GetTrackNode(UnconnectedIndices[J]).Position) < Nearest then
        begin
          FromIndex := I;
          ToIndex := J;
          FromNode := ConnectedIndices[FromIndex];
          ToNode := UnconnectedIndices[ToIndex];
          Nearest := VectorDistance(TownTrackNodes.GetTrackNode(ConnectedIndices[I]).Position,
                                    TownTrackNodes.GetTrackNode(UnconnectedIndices[J]).Position);
        end;
    ConnectedIndices.Add(UnconnectedIndices[ToIndex]);
    UnconnectedIndices.Delete(ToIndex);
    if not CheckWater(TownTrackNodes.GetTrackNode(FromNode).Position, TownTrackNodes.GetTrackNode(ToNode).Position) then
    begin
      TownTrackNodes.GetTrackNode(FromNode).LinkNames.Add(TownTrackNodes.GetTrackNode(ToNode).Name);
      TownTrackNodes.GetTrackNode(FromNode).Links.Add(TownTrackNodes.GetTrackNode(ToNode));
    end;
  end;
end;

function TXGlobalMapGenerator.CheckWater(First, Last: TAffineVector): Boolean;
const
  HalfTile = 1 / 2;
var
  X, Y: Integer;
  OtherHit, Hit: TAffineVector;
  EdgeA, EdgeB, EdgeC, A, B, C, InitialA, InitialB, InitialC: array[0..1] of Single;
  Position, Step, Direction: TAffineVector;
  Coordinate: Single;
  Missed: Boolean;
  WaterTiles, TotalTiles: Integer;
  DX, DZ: Single;

  function MySign(Value: Single): Single;
  begin
    if Value < 0 then Result := -1 else Result := 1;
  end;

begin
  Result := False;
  WaterTiles := 0;
  TotalTiles := 0;
  Direction := VectorNormalize(VectorSubtract(Last, First));
  Position := First;
  Hit := First;
  Step := VectorScale(Direction, 0.05);
  DX := MySign(Direction[0]);
  DZ := MySign(Direction[2]);
  A[0] := -DX * HalfTile;
  A[1] := HalfTile * DZ;
  B[0] := HalfTile * DX;
  B[1] := HalfTile * DZ;
  C[0] := HalfTile * DX;
  C[1] := -DZ * HalfTile;
  InitialA := A;
  InitialB := B;
  InitialC := C;
  while VectorDistance(Hit, First) < VectorDistance(Last, First) do
  begin
    OtherHit := Position;
    Coordinate := Position[0];
    if Abs(OSWGeometry.Round(Coordinate) - Coordinate) < 1E-6 then
      if Direction[0] < 0 then OtherHit[0] := OtherHit[0] - 0.05 else OtherHit[0] := OtherHit[0] + 0.05;
    Coordinate := Position[2];
    if Abs(OSWGeometry.Round(Coordinate) - Coordinate) < 1E-6 then
      if Direction[2] < 0 then OtherHit[2] := OtherHit[2] - 0.05 else OtherHit[2] := OtherHit[2] + 0.05;
    EdgeA[0] := OtherHit[0] + A[0];
    EdgeA[1] := OtherHit[2] + A[1];
    EdgeB[0] := OtherHit[0] + B[0];
    EdgeB[1] := OtherHit[2] + B[1];
    EdgeC[0] := OtherHit[0] + C[0];
    EdgeC[1] := OtherHit[2] + C[1];
    Missed := not LightInfiniteLineIntersection(EdgeA[0], EdgeA[1], EdgeB[0], EdgeB[1], First[0], First[2], Last[0], Last[2], Hit[0], Hit[2]);
    if LightInfiniteLineIntersection(EdgeB[0], EdgeB[1], EdgeC[0], EdgeC[1], First[0], First[2], Last[0], Last[2], OtherHit[0], OtherHit[2]) then
      if Missed or (VectorDistance2D(OtherHit, First) < VectorDistance2D(Hit, First)) then Hit := OtherHit;
    Position := VectorAdd(Hit, Step);
    X := OSWGeometry.Floor(Position[0]) + MapWidth div 2;
    Y := OSWGeometry.Floor(Position[2]) + MapHeight div 2;
    if IsInRange(X, 0, MapWidth) and IsInRange(Y, 0, MapHeight) and WaterMap[X, Y] then Inc(WaterTiles);
    Inc(TotalTiles);
  end;
  if TotalTiles > 0 then
    Result := WaterTiles / TotalTiles > RoadWaterFactor
  else
    Result := False;
end;

procedure TXGlobalMapGenerator.PutMainRoads;
var
  First, Last: TXTrackNode;
  I, J: Integer;
  Road: TXDecalSet;
  FirstBuilt, RoadBuilt, LastBuilt: Boolean;
  Bridge: TXBridgeInfo;
  Subset: TXRiverDecalSubset;
  Attempt: Integer;
  Direction, Position: TAffineVector;
begin
  TLog('Generating main roads...');
  Road := GetDecalSetManager.DecalSetList.GetDecalSetByName(TownRoadName);
  if Road = nil then Exit;
  for I := TownTrackNodes.Count - 1 downto 0 do
    for J := TownTrackNodes.GetTrackNode(I).Links.Count - 1 downto 0 do
    begin
      First := TownTrackNodes.GetTrackNode(I);
      Last := First.GetNeighbourNode(J);
      LastBridgeIndex := BridgeInfoList.Count - 1;
      LastDecalIndex := TXProject(Project).Resource.DecalManager.Count - 1;
      Attempt := 0;
      while Attempt <= RoadFailCount do
      begin
        TownPositionsList.Clear;
        TownPositionsList.Add(First.Position);
        TownPositionsList.Add(Last.Position);
        RoadBuilt := GetDecalSetManager.BuildConnectionsAndBridges(TownRoadName, TownPositionsList, nil, nil, NullVector,
           False, True, StraightRoadDistance, True);
        if RoadBuilt then
        begin
          if GetDecalSetManager.BridgeAdded then
          begin
            DeleteBridgesAndDecals(LastBridgeIndex + 2, LastDecalIndex + 1);
            Bridge := TXBridgeInfo(GetDecalSetManager.BridgeInfo);
            Bridge.PlaceDecals := False;
            Direction := BridgeInfoList.GetBridgeInfo(BridgeInfoList.Count - 1).Direction;
            if VectorDotProduct(Direction, VectorSubtract(First.Position, Bridge.Position)) < 0 then NegateVector(Direction);
            Subset := GetDecalSetManager.RiverDecalSetList.GetRiverDecalSet(0).GetRiverDecalSubset(Bridge.RiverSubsetIndex);
            TownPositionsList.Clear;
            Position := VectorAdd(Bridge.Position, VectorScale(Direction, Subset.Bridges.GetBridgePatternFreq(Bridge.BridgePatternIndex).Size / 2 -
              Road.EndDecalInfo.Decal.Height * Road.Scale / 2));
            TownPositionsList.Add(Position);
            TownPositionsList.Add(First.Position);
            FirstBuilt := GetDecalSetManager.BuildConnectionsAndBridges(TownRoadName, TownPositionsList, nil, nil, Direction,
              False, True, StraightRoadDistance, False);
            NegateVector(Direction);
            TownPositionsList.Clear;
            Position := VectorAdd(Bridge.Position, VectorScale(Direction, Subset.Bridges.GetBridgePatternFreq(Bridge.BridgePatternIndex).Size / 2 -
              Road.EndDecalInfo.Decal.Height * Road.Scale / 2));
            TownPositionsList.Add(Position);
            TownPositionsList.Add(Last.Position);
            LastBuilt := GetDecalSetManager.BuildConnectionsAndBridges(TownRoadName, TownPositionsList, nil, nil, Direction,
              False, True, StraightRoadDistance, False);
            if FirstBuilt and LastBuilt then Break;
          end
          else Break;
        end;
        DeleteBridgesAndDecals(LastBridgeIndex + 1, LastDecalIndex + 1);
        Inc(Attempt);
      end;
      if Attempt > RoadFailCount then
      begin
        Last.DeleteNeighbourNode(First);
        First.DeleteNeighbourNode(Last);
      end;
    end;
end;

procedure TXGlobalMapGenerator.PutAdditionalRoads;
var
  I, J, K, L: Integer;
  Distance, X, Z: Single;
  Road: TXDecalSet;
  Allowed, FirstBuilt, Connected, RoadBuilt, LastBuilt: Boolean;
  Bridge: TXBridgeInfo;
  Subset: TXRiverDecalSubset;
  Attempt: Integer;
  A, B, C, D, Direction, Position: TAffineVector;
begin
  TLog('Generating additional roads...');
  Road := GetDecalSetManager.DecalSetList.GetDecalSetByName(TownRoadName);
  if Road = nil then Exit;
  for I := 0 to TownTrackNodes.Count - 1 do
    for J := I + 1 to TownTrackNodes.Count - 1 do
    begin
      Connected := TownTrackNodes.GetTrackNodePath(I, J, True);
      Distance := 0;
      for K := 0 to TownTrackNodes.Path.Count - 2 do
        Distance := Distance + VectorDistance(TownTrackNodes.Path[K], TownTrackNodes.Path[K + 1]);
      if not Connected or (Distance > RoadFactor *
          VectorDistance(TownTrackNodes.GetTrackNode(I).Position, TownTrackNodes.GetTrackNode(J).Position)) then
        if not CheckWater(TownTrackNodes.GetTrackNode(I).Position, TownTrackNodes.GetTrackNode(J).Position) then
        begin
          A := TownTrackNodes.GetTrackNode(I).Position;
          B := TownTrackNodes.GetTrackNode(J).Position;
          Allowed := True;
          for K := 0 to TownTrackNodes.Count - 1 do
            if (K <> I) and (K <> J) then
            begin
              for L := 0 to TownTrackNodes.GetTrackNode(K).Links.Count - 1 do
              begin
                if (TXTrackNode(TownTrackNodes.GetTrackNode(K).Links[L]) <> TownTrackNodes.GetTrackNode(I)) and
                     (TXTrackNode(TownTrackNodes.GetTrackNode(K).Links[L]) <> TownTrackNodes.GetTrackNode(J)) then
                begin
                  C := TownTrackNodes.GetTrackNode(K).Position;
                  D := TXTrackNode(TownTrackNodes.GetTrackNode(K).Links[L]).Position;
                  if LineIntersection(A[0], A[2], B[0], B[2], C[0], C[2], D[0], D[2], X, Z) then
                  begin
                    Allowed := False;
                    Break;
                  end;
                end;
              end;
              if not Allowed then Break;
            end;
          if Allowed then
          begin
            A := TownTrackNodes.GetTrackNode(I).Position;
            B := TownTrackNodes.GetTrackNode(J).Position;
            for K := 0 to TownTrackNodes.GetTrackNode(I).Links.Count - 1 do
            begin
              C := TXTrackNode(TownTrackNodes.GetTrackNode(I).Links[K]).Position;
              if Abs(GetAngleBetweenVectors(VectorSubtract(B, A), VectorSubtract(C, A))) < Road.MaxConnectAngle then
              begin
                Allowed := False;
                Break;
              end;
            end;
            if Allowed then
              for K := 0 to TownTrackNodes.GetTrackNode(J).Links.Count - 1 do
              begin
                C := TXTrackNode(TownTrackNodes.GetTrackNode(J).Links[K]).Position;
                if Abs(GetAngleBetweenVectors(VectorSubtract(A, B), VectorSubtract(C, B))) < Road.MaxConnectAngle then
                begin
                  Allowed := False;
                  Break;
                end;
              end;
          end;
          if Allowed then
            if (TownTrackNodes.GetTrackNode(I).Links.IndexOf(TownTrackNodes.GetTrackNode(J)) = -1) and
                (TownTrackNodes.GetTrackNode(J).Links.IndexOf(TownTrackNodes.GetTrackNode(I)) = -1) then
            begin
              LastBridgeIndex := BridgeInfoList.Count - 1;
              LastDecalIndex := TXProject(Project).Resource.DecalManager.Count - 1;
              Attempt := 0;
              while Attempt <= RoadFailCount do
              begin
                TownPositionsList.Clear;
                TownPositionsList.Add(TownTrackNodes.GetTrackNode(I).Position);
                TownPositionsList.Add(TownTrackNodes.GetTrackNode(J).Position);
                RoadBuilt := GetDecalSetManager.BuildConnectionsAndBridges(TownRoadName, TownPositionsList, nil, nil, NullVector,
                   False, True, StraightRoadDistance, True);
                if RoadBuilt then
                begin
                  if GetDecalSetManager.BridgeAdded then
                  begin
                    DeleteBridgesAndDecals(LastBridgeIndex + 2, LastDecalIndex + 1);
                    Bridge := TXBridgeInfo(GetDecalSetManager.BridgeInfo);
                    Bridge.PlaceDecals := False;
                    Direction := BridgeInfoList.GetBridgeInfo(BridgeInfoList.Count - 1).Direction;
                    if VectorDotProduct(Direction, VectorSubtract(TownTrackNodes.GetTrackNode(I).Position, Bridge.Position)) < 0 then NegateVector(Direction);
                    Subset := GetDecalSetManager.RiverDecalSetList.GetRiverDecalSet(0).GetRiverDecalSubset(Bridge.RiverSubsetIndex);
                    TownPositionsList.Clear;
                    Position := VectorAdd(Bridge.Position, VectorScale(Direction, Subset.Bridges.GetBridgePatternFreq(Bridge.BridgePatternIndex).Size / 2 -
                      Road.EndDecalInfo.Decal.Height * Road.Scale / 2));
                    TownPositionsList.Add(Position);
                    TownPositionsList.Add(TownTrackNodes.GetTrackNode(I).Position);
                    FirstBuilt := GetDecalSetManager.BuildConnectionsAndBridges(TownRoadName, TownPositionsList, nil, nil, Direction,
                      False, True, StraightRoadDistance, False);
                    RotateVectorAroundY(Direction, Pi);
                    TownPositionsList.Clear;
                    Position := VectorAdd(Bridge.Position, VectorScale(Direction, Subset.Bridges.GetBridgePatternFreq(Bridge.BridgePatternIndex).Size / 2 -
                      Road.EndDecalInfo.Decal.Height * Road.Scale / 2));
                    TownPositionsList.Add(Position);
                    TownPositionsList.Add(TownTrackNodes.GetTrackNode(J).Position);
                    LastBuilt := GetDecalSetManager.BuildConnectionsAndBridges(TownRoadName, TownPositionsList, nil, nil, Direction,
                      False, True, StraightRoadDistance, False);
                    if FirstBuilt and LastBuilt then Break;
                  end
                  else Break;
                end;
                DeleteBridgesAndDecals(LastBridgeIndex + 1, LastDecalIndex + 1);
                Inc(Attempt);
              end;
              if Attempt <= RoadFailCount then
              begin
                TownTrackNodes.GetTrackNode(I).LinkNames.Add(TownTrackNodes.GetTrackNode(J).Name);
                TownTrackNodes.GetTrackNode(I).Links.Add(TownTrackNodes.GetTrackNode(J));
                TownTrackNodes.GetTrackNode(J).LinkNames.Add(TownTrackNodes.GetTrackNode(I).Name);
                TownTrackNodes.GetTrackNode(J).Links.Add(TownTrackNodes.GetTrackNode(I));
              end;
            end;
        end;
    end;
end;

procedure TXGlobalMapGenerator.FindSingleTowns;
var
  I: Integer;
  Node: TXTrackNode;
begin
  Log('Single towns:');
  for I := 0 to TownTrackNodes.Count - 1 do
  begin
    Node := TownTrackNodes.GetTrackNode(I);
    if Node.Links.Count = 0 then
      Log(Node.Name + ' (' + FloatToStr(Node.Position[0]) + '; ' + FloatToStr(Node.Position[2]) + ')');
  end;
end;

procedure TXGlobalMapGenerator.AddVillageRoads;
var
  I, J, Start, EndIdx, CurrentTown, NextTown: Integer;
  Parent: TXTown;
  Road: TXDecalSet;
  FirstDirection, LastDirection: TAffineVector;
  UnreferencedRoadLocals: array[0..23] of Byte;
begin
  TLog('Adding village roads...');
  Road := GetDecalSetManager.DecalSetList.GetDecalSetByName(VillageRoadName);
  if Road = nil then Exit;
  ConnectedIndices.Clear;
  for I := 0 to AllTowns.Count - 1 do
    if Assigned(AllTowns.GetTown(I).Parent) and AllTowns.GetTown(I).AddRoad then ConnectedIndices.Add(I);
  if ConnectedIndices.Count < 1 then Exit;
  while ConnectedIndices.Count > 0 do
  begin
    Parent := AllTowns.GetTown(ConnectedIndices[0]).Parent;
    UnconnectedIndices.Clear;
    for I := ConnectedIndices.Count - 1 downto 0 do
      if AllTowns.GetTown(ConnectedIndices[I]).Parent = Parent then
      begin
        UnconnectedIndices.Add(ConnectedIndices[I]);
        ConnectedIndices.Delete(I);
      end;
    if UnconnectedIndices.Count <= 0 then Continue;
    for I := 0 to UnconnectedIndices.Count - 1 do
      for J := I + 1 to UnconnectedIndices.Count - 1 do
      begin
        FirstDirection := VectorSubtract(AllTowns.GetTown(UnconnectedIndices[I]).Position, Parent.Position);
        LastDirection := VectorSubtract(AllTowns.GetTown(UnconnectedIndices[J]).Position, Parent.Position);
        if GetAngleBetweenVectors(FirstDirection, XVector) > GetAngleBetweenVectors(LastDirection, XVector) then
          UnconnectedIndices.Exchange(I, J);
      end;
    while UnconnectedIndices.Count > 0 do
    begin
      TownPositionsList.Clear;
      Start := 0;
      for I := 0 to UnconnectedIndices.Count - 1 do
      begin
        J := (I + UnconnectedIndices.Count - 1) mod UnconnectedIndices.Count;
        FirstDirection := VectorSubtract(AllTowns.GetTown(UnconnectedIndices[I]).Position, Parent.Position);
        LastDirection := VectorSubtract(AllTowns.GetTown(UnconnectedIndices[J]).Position, Parent.Position);
        if Abs(GetAngleBetweenVectors(FirstDirection, LastDirection)) > Road.MaxConnectAngle then
        begin
          Start := I;
          Break;
        end;
      end;
      TownPositionsList.Add(AllTowns.GetTown(UnconnectedIndices[Start]).Position);
      EndIdx := Start + UnconnectedIndices.Count - 1;
      for I := Start to Start + UnconnectedIndices.Count - 2 do
      begin
        CurrentTown := UnconnectedIndices[I mod UnconnectedIndices.Count];
        FirstDirection := VectorSubtract(AllTowns.GetTown(CurrentTown).Position, Parent.Position);
        NextTown := UnconnectedIndices[(I + 1) mod UnconnectedIndices.Count];
        LastDirection := VectorSubtract(AllTowns.GetTown(NextTown).Position, Parent.Position);
        if Abs(GetAngleBetweenVectors(FirstDirection, LastDirection)) < Road.MaxConnectAngle then
          TownPositionsList.Add(AllTowns.GetTown(NextTown).Position)
        else
        begin
          EndIdx := I;
          Break;
        end;
      end;
      if EndIdx < UnconnectedIndices.Count then
        for J := EndIdx downto Start do UnconnectedIndices.Delete(J)
      else
      begin
        EndIdx := EndIdx mod UnconnectedIndices.Count;
        for J := UnconnectedIndices.Count - 1 downto Start do UnconnectedIndices.Delete(J);
        for J := EndIdx downto 0 do UnconnectedIndices.Delete(J);
      end;
      if TownPositionsList.Count > 1 then
      begin
        if Abs(GetAngleBetweenVectors(VectorSubtract(TownPositionsList[0], TownPositionsList[1]),
          VectorSubtract(Parent.Position, TownPositionsList[0]))) < Abs(GetAngleBetweenVectors(VectorSubtract(TownPositionsList[TownPositionsList.Count - 1],
          TownPositionsList[TownPositionsList.Count - 2]), VectorSubtract(Parent.Position, TownPositionsList[TownPositionsList.Count - 1]))) then
          for I := 0 to TownPositionsList.Count div 2 - 1 do TownPositionsList.Exchange(I, TownPositionsList.Count - 1 - I);
      end;
      TownPositionsList.Add(Parent.Position);
      GetDecalSetManager.BuildConnectionsAndBridges(VillageRoadName, TownPositionsList, nil, nil, NullVector, False, False, 0, False);
    end;
  end;
end;

procedure TXGlobalMapGenerator.AddRoads;
begin
  CreateTownTrackNodes;
  PutMainRoads;
  TownTrackNodes.ReflectTrackNodeConnections;
  PutAdditionalRoads;
  PutRoadPatternMap;
end;

procedure TXGlobalMapGenerator.SaveAngleMapToBMP(FileName: AnsiString);
var
  X, Y, Gray: Integer;
  Cosine, Angle: Single;
  U, V: TAffineVector;
{$IFDEF FPC}
  View: TGlobalFastBitmap;
{$ENDIF}
begin
{$IFDEF FPC}
  BitMap.PixelFormat := pf24bit;
{$ENDIF}
  BitMap.Width := Terrain.Width;
  BitMap.Height := Terrain.Height;
{$IFDEF FPC}
  GlobalFastBitmapInit(View, BitMap, True);
  try
{$ENDIF}
  with Terrain.TerrainData do
    for X := 0 to MapWidth - 2 do
      for Y := 0 to MapHeight - 2 do
      begin
        U := AffineVectorMake(1, GetHeightData(X + 1, Y) - GetHeightData(X, Y), 0);
        V := AffineVectorMake(0, GetHeightData(X, Y + 1) - GetHeightData(X, Y), 1);
        U := VectorCrossProduct(U, V);
        NormalizeVector(U);
        U[1] := Abs(U[1]);
        Cosine := VectorDotProduct(U, YVector);
        Angle := RadToDeg(ArcCos(Cosine));
        Gray := OSWGeometry.Round(Angle * 255 / 90);
        if Gray < 0 then Gray := 0 else if Gray > 255 then Gray := 255;
{$IFDEF FPC}
        GlobalFastBitmapSetPixel(View, X, MapHeight - Y, Gray * $010101);
{$ELSE}
        BitMap.Canvas.Pixels[X, MapHeight - Y] := Gray * $010101;
{$ENDIF}
      end;
{$IFDEF FPC}
  finally
    GlobalFastBitmapDone(View);
  end;
{$ENDIF}
  BitMap.SaveToFile(FileName);
end;

procedure TXGlobalMapGenerator.DeleteBridgesAndDecals(FirstBridge, FirstDecal: Integer);
var
  I: Integer;
begin
  for I := Bridges.Count - 1 downto FirstBridge do Bridges.Delete(I);
  for I := TXProject(Project).Resource.DecalManager.Count - 1 downto FirstDecal do
    TXProject(Project).Resource.DecalManager.DeleteDecalAndFree(I);
end;

procedure TXGlobalMapGenerator.PutRoadPatternMap;
var
  X0, X1, Y0, Y1, Lo, Hi: Single;
  I, X, Y: Integer;
  Decal: TXDecal;
  Direction: TAffineVector;
begin
  with TXProject(Project).Resource.DecalManager do
    for I := Count - 1 downto LastRoad + 1 do
    begin
      Decal := GetDecal(I);
      Direction := VectorRotateAroundY(Decal.Direction.AsAffineVector, DegToRad(Decal.TexRollAngle));
      X0 := VectorSubtract(Decal.Position.AsAffineVector, VectorScale(Direction, Decal.ScaleFactor[0] * Decal.Height / 2))[0];
      X1 := VectorAdd(Decal.Position.AsAffineVector, VectorScale(Direction, Decal.ScaleFactor[0] * Decal.Height / 2))[0];
      Y0 := VectorSubtract(Decal.Position.AsAffineVector, VectorScale(Direction, Decal.ScaleFactor[0] * Decal.Height / 2))[2];
      Y1 := VectorAdd(Decal.Position.AsAffineVector, VectorScale(Direction, Decal.ScaleFactor[0] * Decal.Height / 2))[2];
      Lo := MinFloat(X0, X1);
      Hi := MaxFloat(X0, X1);
      X0 := Lo;
      X1 := Hi;
      Lo := MinFloat(Y0, Y1);
      Hi := MaxFloat(Y0, Y1);
      Y0 := Lo;
      Y1 := Hi;
      for X := OSWGeometry.Floor(X0) to OSWGeometry.Floor(X1) do
        for Y := OSWGeometry.Floor(Y0) to OSWGeometry.Floor(Y1) do
          if IsInRange(MapWidth div 2 + X, 0, MapWidth - 1) and IsInRange(MapHeight div 2 + Y, 0, MapHeight - 1) then
            PatternMap[MapWidth div 2 + X, MapHeight div 2 + Y] := True;
    end;
end;

procedure TXGlobalMapGenerator.PutRiverPatternMap;
var
  X, Y: Integer;
begin
  for X := 0 to MapWidth - 1 do
    for Y := 0 to MapHeight - 1 do
      if RiverMap[X, Y] > -1 then PatternMap[X, Y] := True;
end;

procedure TXGlobalMapGenerator.SaveDataToOutputFile;
var
  Stream: TStream;
begin
  Stream := CreateFileStream(OutputDataFileName, fmCreate, False);
  try
    SaveDataToOutputStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXGlobalMapGenerator.SaveDataToOutputStream(Stream: TStream);
var
  J, K: Integer;
  GroupNode, ChildNode, TownListNode, TownNode: TOSWParserStruct;
  Parser: TOSWParserEx;
  I: Integer;
begin
  if not Assigned(Stream) then Exit;
  Parser := TOSWParserEx.Create;
  TownListNode := Parser.AddSection(nil, '', '', '');
  TownListNode := TownListNode.AddChild('Towns');
  for I := 0 to Fractions.Count - 1 do
    for J := 0 to Fractions.GetFraction(I).Towns.Count - 1 do
      with Fractions.GetFraction(I).Towns.GetTown(J) do
      begin
        TownNode := TownListNode.AddChild('*');
        TownNode.WriteAsString('Name', Name);
        TownNode.WriteAsString('CustomName', CustomName);
        TownNode.WriteAsString('PlayerName', PlayerName);
        GroupNode := TownNode.AddChild('Castles');
        for K := 0 to AllTowns.Count - 1 do
          if (AllTowns.GetTown(K).RootTown = Fractions.GetFraction(I).Towns.GetTown(J)) and
             (Pos('Castle', AllTowns.GetTown(K).TownTypeName) > 0) then
          begin
            ChildNode := GroupNode.AddChild('*');
            ChildNode.WriteAsString('CustomName', AllTowns.GetTown(K).CustomName);
          end;
        GroupNode := TownNode.AddChild('Villages');
        for K := 0 to AllTowns.Count - 1 do
          if (AllTowns.GetTown(K).RootTown = Fractions.GetFraction(I).Towns.GetTown(J)) and
             (Pos('Village', AllTowns.GetTown(K).TownTypeName) > 0) then
          begin
            ChildNode := GroupNode.AddChild('*');
            ChildNode.WriteAsString('CustomName', AllTowns.GetTown(K).CustomName);
          end;
      end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

function TXGlobalMapGenerator.Random: Single;
begin
  Seed := (64525 * Seed + 1013904223) mod 4294967296;
  Result := Seed / 4294967296;
end;

function TXGlobalMapGenerator.Random(Count: Integer): Integer; // @identity RandomIndex
begin
  Result := OSWGeometry.Trunc(Random * Count);
end;

// @unit-initialization $71B988
// @unit-finalization $71B958
initialization
end.
