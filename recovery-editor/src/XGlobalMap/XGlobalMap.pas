unit XGlobalMap;

interface

uses
  Classes, Graphics, OSWVectorTypes, OSWVectorLists, OSWPersistentClasses, OSWSerializer, XTerrain, XTile, XTileSmooth,
  XDecal, XDecalSet, XTrackNode, XPattern, XPatternFreqs, XPlayer, XGlobalCover, XTown;

type
  TXBaseTileItem = class;
  TXBaseTilesList = class;
  TXAngleTileItem = class;
  TXAngleTilesList = class;
  TXHeightZoneItem = class;
  TXHeightZoneTilesList = class;
  TXTileMapScheme = class;
  TXTileMapSchemesList = class;
  TXRiverColor = class;
  TXRiverColorList = class;
  TXPatternLayer = class;
  TXPatternLayersList = class;
  TXColorPatternsItem = class;
  TXColorPatternsList = class;
  TXTileChallenge = class;
  TXTileChallengeList = class;
  TXBridgeInfo = class;
  TXBridgeInfoList = class;
  TXGlobalMapGenerator = class;

  TXBaseTileItem = class
  private
    FTileName: string;
    FTileIndex: Integer;
    FFrequency: Single;
  public
    constructor Create;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property TileName: string read FTileName write FTileName;
    property TileIndex: Integer read FTileIndex write FTileIndex;
    property Frequency: Single read FFrequency write FFrequency;
  end;

  TXBaseTilesList = class(TPersistentObjectList)
  private
    function GetBaseTileItem(Index: Integer): TXBaseTileItem;
  public
    destructor Destroy; override;
    function AddBaseTileItem: TXBaseTileItem;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property BaseTileItem[Index: Integer]: TXBaseTileItem read GetBaseTileItem;
  end;

  TXAngleTileItem = class
  private
    FAngleStart: Single;
    FAngleEnd: Single;
    FTileName: string;
    FTileIndex: Integer;
    FFrequency: Single;
  public
    constructor Create;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property AngleStart: Single read FAngleStart write FAngleStart;
    property AngleEnd: Single read FAngleEnd write FAngleEnd;
    property TileName: string read FTileName write FTileName;
    property TileIndex: Integer read FTileIndex write FTileIndex;
    property Frequency: Single read FFrequency write FFrequency;
  end;

  TXAngleTilesList = class(TPersistentObjectList)
  private
    function GetAngleTileItem(Index: Integer): TXAngleTileItem;
  public
    destructor Destroy; override;
    function AddAngleTileItem: TXAngleTileItem;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property AngleTileItem[Index: Integer]: TXAngleTileItem read GetAngleTileItem;
  end;

  TXHeightZoneItem = class
  private
    FMinHeight: Single;
    FMaxHeight: Single;
    FBaseTiles: TXBaseTilesList;
    FAngleTiles: TXAngleTilesList;
  public
    constructor Create;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property BaseTiles: TXBaseTilesList read FBaseTiles write FBaseTiles;
    property AngleTiles: TXAngleTilesList read FAngleTiles write FAngleTiles;
  end;

  TXHeightZoneTilesList = class(TPersistentObjectList)
  private
    function GetHeightZoneItem(Index: Integer): TXHeightZoneItem;
  public
    destructor Destroy; override;
    function AddHeightZoneItem: TXHeightZoneItem;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property HeightZoneItem[Index: Integer]: TXHeightZoneItem read GetHeightZoneItem;
  end;

  TXTileMapScheme = class
  private
    FRedStart: Integer;
    FGreenStart: Integer;
    FBlueStart: Integer;
    FRedEnd: Integer;
    FGreenEnd: Integer;
    FBlueEnd: Integer;
    FHeightZoneTiles: TXHeightZoneTilesList;
  public
    constructor Create;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property RedStart: Integer read FRedStart write FRedStart;
    property GreenStart: Integer read FGreenStart write FGreenStart;
    property BlueStart: Integer read FBlueStart write FBlueStart;
    property RedEnd: Integer read FRedEnd write FRedEnd;
    property GreenEnd: Integer read FGreenEnd write FGreenEnd;
    property BlueEnd: Integer read FBlueEnd write FBlueEnd;
    property HeightZoneTiles: TXHeightZoneTilesList read FHeightZoneTiles write FHeightZoneTiles;
  end;

  TXTileMapSchemesList = class(TPersistentObjectList)
  private
    function GetTileMapSchemesItem(Index: Integer): TXTileMapScheme;
    function GetSchemeIndexByRGB(const V: TAffineVector): Integer;
  public
    destructor Destroy; override;
    function AddTileMapSchemesItem: TXTileMapScheme;
    procedure LoadFromFile(const S: string);
    procedure LoadFromStream(Stream: TStream);
    property TileMapSchemesItem[Index: Integer]: TXTileMapScheme read GetTileMapSchemesItem;
    property SchemeIndexByRGB[const V: TAffineVector]: Integer read GetSchemeIndexByRGB;
  end;

  TXRiverColor = class
  private
    FMinWidth: Integer;
    FMaxWidth: Integer;
    FColor: Integer;
  public
    constructor Create;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property MinWidth: Integer read FMinWidth write FMinWidth;
    property MaxWidth: Integer read FMaxWidth write FMaxWidth;
    property Color: Integer read FColor write FColor;
  end;

  TXRiverColorList = class(TPersistentObjectList)
  private
    function GetRiverColor(Index: Integer): TXRiverColor;
    function GetRiverColorByWidth(Index: Integer): TXRiverColor;
  public
    destructor Destroy; override;
    function AddRiverColor: TXRiverColor;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property RiverColor[Index: Integer]: TXRiverColor read GetRiverColor;
    property RiverColorByWidth[Index: Integer]: TXRiverColor read GetRiverColorByWidth;
  end;

  TXPatternLayer = class
  private
    FPatternFreqs: TXPatternFreqs;
    function GetRandomPatternFreq: TXPatternFreq;
  public
    constructor Create;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property PatternFreqs: TXPatternFreqs read FPatternFreqs write FPatternFreqs;
    property RandomPatternFreq: TXPatternFreq read GetRandomPatternFreq;
  end;

  TXPatternLayersList = class(TPersistentObjectList)
  private
    function GetPatternLayer(Index: Integer): TXPatternLayer;
  public
    destructor Destroy; override;
    function AddPatternLayer: TXPatternLayer;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property PatternLayer[Index: Integer]: TXPatternLayer read GetPatternLayer;
  end;

  TXColorPatternsItem = class
  private
    FGreen: Integer;
    FPatternLayers: TXPatternLayersList;
    FBorderPatterns: TXPatternFreqs;
  public
    constructor Create;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property Green: Integer read FGreen write FGreen;
    property PatternLayers: TXPatternLayersList read FPatternLayers write FPatternLayers;
    property BorderPatterns: TXPatternFreqs read FBorderPatterns write FBorderPatterns;
  end;

  TXColorPatternsList = class(TPersistentObjectList)
  private
    function GetColorPatternsItem(Index: Integer): TXColorPatternsItem;
    function GetColorPatternsItemByColor(Index: Integer): TXColorPatternsItem;
  public
    destructor Destroy; override;
    function AddColorPatternsItem: TXColorPatternsItem;
    procedure LoadFromFile(const S: string);
    procedure LoadFromStream(Stream: TStream);
    property ColorPatternsItem[Index: Integer]: TXColorPatternsItem read GetColorPatternsItem;
    property ColorPatternsItemByColor[Index: Integer]: TXColorPatternsItem read GetColorPatternsItemByColor;
  end;

  TXTileChallenge = class
  private
    FOldTileName: string;
    FOldTile: TXTileBlock;
    FOldTileIndex: Integer;
    FNewTileName: string;
    FNewTile: TXTileBlock;
    FNewTileIndex: Integer;
  public
    constructor Create;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property OldTileName: string read FOldTileName write FOldTileName;
    property OldTile: TXTileBlock read FOldTile write FOldTile;
    property OldTileIndex: Integer read FOldTileIndex write FOldTileIndex;
    property NewTileName: string read FNewTileName write FNewTileName;
    property NewTile: TXTileBlock read FNewTile write FNewTile;
    property NewTileIndex: Integer read FNewTileIndex write FNewTileIndex;
  end;

  TXTileChallengeList = class(TPersistentObjectList)
  private
    FProject: TObject;
    function GetTileChallenge(Index: Integer): TXTileChallenge;
    function GetNewTileIndByOldTileInd(Index: Integer): Integer;
  public
    constructor Create; override;
    destructor Destroy; override;
    function AddTileChallenge: TXTileChallenge;
    procedure AfterLoad;
    procedure LoadFromFile(const S: string);
    procedure LoadFromStream(Stream: TStream);
    property TileChallenge[Index: Integer]: TXTileChallenge read GetTileChallenge;
    property NewTileIndByOldTileInd[Index: Integer]: Integer read GetNewTileIndByOldTileInd;
  published
    property Project: TObject read FProject write FProject;
  end;

  TXBridgeInfo = class
  public
    Position: TAffineVector;
    Direction: TAffineVector;
  private
    FRiverDecal: TXDecal;
    FNeedDecal: Boolean;
    FRiverSubsetIndex: Integer;
    FBridgeIndex: Integer;
  public
    constructor Create;
    property RiverDecal: TXDecal read FRiverDecal write FRiverDecal;
    property NeedDecal: Boolean read FNeedDecal write FNeedDecal;
    property RiverSubsetIndex: Integer read FRiverSubsetIndex write FRiverSubsetIndex;
    property BridgeIndex: Integer read FBridgeIndex write FBridgeIndex;
  end;

  TXBridgeInfoList = class(TPersistentObjectList)
  private
    function GetBridgeInfo(Index: Integer): TXBridgeInfo;
  public
    destructor Destroy; override;
    function AddBridgeInfo: TXBridgeInfo;
    function IsDecalInList(ADecal: TXDecal): Boolean;
    property BridgeInfo[Index: Integer]: TXBridgeInfo read GetBridgeInfo;
  end;

  TXGlobalMapGenerator = class
  private
    FProject: TObject;
    FTileCoverFileName: string;
    FHeightDataFileName: string;
    FSurfaceFileName: string;
    FDepthDataFileName: string;
    FTileSmoothListFileName: string;
    FTownTypesFileName: string;
    FFractionsFileName: string;
    FGlobalCoverFileName: string;
    FDecalPositionsFileName: string;
    FUnpreparedRiversFileName: string;
    FRiverMapFileName: string;
    FForestPatternsFileName: string;
    FForestMapFileName: string;
    FTileChallengeFileName: string;
    FForestTileChallengeFileName: string;
    FRiverKeyPointsFileName: string;
    FOutputDataFileName: string;
    FMinHeight: Single;
    FMaxHeight: Single;
    FMaxDepth: Single;
    FMapWidth: Integer;
    FMapHeight: Integer;
    FSharpFactor: Single;
    FSmoothPasses: Integer;
    FTileSmoothPasses: Integer;
    FTownFailCount: Integer;
    FTownPlayerName: string;
    FTownPlayerRace: string;
    FForestPlayerName: string;
    FForestPlayerRace: string;
    FBridgePlayerName: string;
    FBridgePlayerRace: string;
    FTownRoadName: string;
    FVillageRoadName: string;
    FIsAddWater: Boolean;
    FIsGenerateTerrain: Boolean;
    FIsAddPatterns: Boolean;
    FIsAddTowns: Boolean;
    FIsAddRoads: Boolean;
    FIsAddRivers: Boolean;
    FIsResetHeightField: Boolean;
    FIsAddForest: Boolean;
    FNoIntersect: Boolean;
    FUpdateTerrain: Boolean;
    FLoadRivers: Boolean;
    FGetRiverPoints: Boolean;
    FRoadFactor: Single;
    FWaterBlocks: Integer;
    FWaterOffset: Single;
    FWaterSmoothPasses: Integer;
    FWaterSmoothFactor: Single;
    FWaterSmoothRadius: Single;
    FRiverPointsDistance: Single;
    FWaterCollisionTag: Integer;
    FRiverMinPlateauRadius: Single;
    FRiverPlateauFactor: Single;
    FRiverDepthFactor: Single;
    FRiverSmRadiusFactor: Single;
    FRiverSmPassesFactor: Single;
    FTileChallengeFactor: Single;
    FFieldsRedColor: Integer;
    FTownSmoothRadiusFactor: Single;
    FTownSmoothFactor: Single;
    FTownSmoothPasses: Integer;
    FStraightRoadDistance: Single;
    FMinBridgeDistance: Single;
    FRoadFailCount: Integer;
    FBridgeCollapseDist: Single;
    FMinBridgeAngle: Single;
    FRiverDecalCurve: Single;
    FRoadWaterFactor: Single;
    FRoadTerrainMaxAngle: Single;
    FRandKey: Int64;
    FHeightMap: array of array of Single;
    FTileMap: TXTileMap;
    FDepthMap: array of array of Single;
    FWaterMask: array of array of Boolean;
    FVectorMap: array of array of TAffineVector;
    FRoadMask: array of array of Boolean;
    FIndexMap: array of array of Integer;
    FTownMask: array of array of Boolean;
    FTileMapSchemes: TXTileMapSchemesList;
    FTileSmoothList: TXTileSmoothList;
    FTownTypes: TXTownTypeCollection;
    FFractions: TXFractionList;
    FAllTowns: TXTownList;
    FGlobalCover: TXGlobalTileList;
    FTownTrackNodes: TXTrackNodeList;
    FForestPlayer: TXPlayer;
    FBridgePlayer: TXPlayer;
    FConnectedIndices: TIntegerList;
    FUnconnectedIndices: TIntegerList;
    FTownPositionsList: TAffineVectorList;
    FRiverPositionsList: TAffineVectorList;
    FTmpList: TPersistentObjectList;
    FRiverColor: Integer;
    FEndRiverColor: Integer;
    FBgColor: Integer;
    FUnrecognizedColor: Integer;
    FRiverColors: TXRiverColorList;
    FRiverKeyPoints: TXRiverKeyPointsList;
    FBridgeInfoList: TXBridgeInfoList;
    FLastBridgeIndex: Integer;
    FLastDecalIndex: Integer;
    FWaterMinY: Single;
    FWaterMaxY: Single;
    FRiverDecalFirstInd: Integer;
    FRiverDecalLastInd: Integer;
    FForestPatterns: TXColorPatternsList;
    FTileChallengeList: TXTileChallengeList;
    FForestTileChallengeList: TXTileChallengeList;
    FBitMap: TBitmap;
    FForestMask: array of array of Boolean;
    FSurfaceMap: array of array of Single;
    procedure SetProject(Value: TObject);
    function GetTerrain: TXTerrain;
    function GetDecalSetManager: TXDecalSetManager;
    function GetRiverMapValue(X, Y: Integer): Integer;
    procedure SetRiverMapValue(X, Y, Value: Integer);
    function GetHeightData(X, Y: Integer): Single;
    function GetWaterMapValue(X, Y: Integer): Boolean;
    function GetAngleMapValue(X, Y: Integer): Single;
  public
    constructor Create;
    procedure LoadFromFile(const S: string);
    procedure LoadFromStream(Stream: TStream);
    procedure SaveToFile(const S: string);
    procedure SaveToStream(Stream: TStream);
    procedure FindTileIndicesByNames;
    procedure FindPatternsByNames;
    procedure Initialize;
    procedure InitializePlayers;
    procedure Prepare;
    function LoadBMPFromFile(const S: string): Boolean;
    function GetPixelFromBitmap(ABitmap: TBitmap; X, Y: Single): Single;
    procedure LoadHeightMapFromImage;
    procedure LoadDepthMapFromImage;
    procedure LoadColormapFromImage;
    procedure CalcAngleMap;
    procedure SmoothHeightMap;
    procedure SmoothTiles;
    procedure LoadData;
    procedure GenerateTileMap(var ATileMap: TXTileMap; Step: Integer);
    procedure GenerateAngleTiles;
    procedure CopyHeightDataToTerrain;
    procedure CopyTileDataToTerrain;
    procedure GetTileDataFromTerrain;
    procedure SmoothFinalHeightMap(X, Y, Radius: Integer);
    procedure ImplementOffsetMap;
    procedure ResetHeightData;
    procedure AddForest;
    procedure ChallengeTiles;
    procedure RaycastTrackNodes;
    procedure GenerateMap;
    procedure FillPatternMap(X, Y: Integer; APattern: TXPattern; Angle: Single);
    procedure FillForestMap(X, Y: Integer; APattern: TXPattern; Angle: Single);
    function CheckNoIntersect(X, Y: Integer; APattern: TXPattern; Angle: Single): Boolean;
    function GetIntersectPercent(X, Y: Integer; APattern: TXPattern; Angle: Single): Single;
    function TryPatternStand(APlayer: TXPlayer; APattern: TXPattern; ADecal: TXDecal; X, Z, Angle: Single): Boolean;
    function TryForestPatternStand(APlayer: TXPlayer; APattern: TXPattern; ADecal: TXDecal; X, Z, Angle, Percent: Single): Boolean;
    function PutTown(ATown, AParent: TXTown; APlayer: TXPlayer; AStand: Boolean): Boolean;
    procedure AddTowns;
    procedure AddVillages;
    procedure CreateTownTrackNodes;
    procedure AddGlobalCover;
    procedure AddWater;
    procedure AddWaterCollision;
    procedure ClearBridgesCollision;
    procedure ReCalculateWaterMap;
    procedure AddBridges;
    procedure PrepareRiversTexture;
    function IsSinglePixel(X, Y: Integer; ABitmap: TBitmap): Boolean;
    function GetRiverPixelCount(X, Y: Integer): Integer;
    function GetPointSize(X, Y: Integer; ABitmap: TBitmap; var Dist: Single; var Finished: Boolean): Integer;
    function EmptyPointsCount(X, Y: Integer; ABitmap: TBitmap): Integer;
    function CheckedPointsCount(X, Y: Integer; ABitmap: TBitmap): Integer;
    function IsRiverPixel(X, Y: Integer): Boolean;
    function IsPixelInCorner(X, Y: Integer): Boolean;
    function IsDeadLockPixel(X, Y: Integer): Boolean;
    function IsRiverStart(X, Y: Integer): Boolean;
    function IsRiverDelta(X, Y: Integer): Boolean;
    function FindUnrecognizedRivers(ABitmap: TBitmap; var X, Y: Integer): Boolean;
    procedure FindRiverKeyPoints;
    procedure TIPRiverKeyPoints;
    procedure GenerateRivers;
    procedure SmoothPoint(X, Y: Integer; Factor, Radius: Single);
    procedure SmoothWaterLine;
    procedure BuildTownConnections;
    function CheckWater(V1, V2: TAffineVector): Boolean;
    procedure PutMainRoads;
    procedure PutAdditionalRoads;
    procedure AddVillageRoads;
    procedure AddRoads;
    procedure SaveAngleMapToBMP(S: string);
    procedure DeleteBridgesAndDecals(AFirstBridge, AFirstDecal: Integer);
    procedure PutRoadPatternMap;
    procedure PutRiverPatternMap;
    procedure SaveDataToOutputFile;
    procedure SaveDataToOutputStream(Stream: TStream);
    function Random: Single; overload;
    function Random(N: Integer): Integer; overload;
    property RiverMapValue[X, Y: Integer]: Integer read GetRiverMapValue write SetRiverMapValue;
    property HeightData[X, Y: Integer]: Single read GetHeightData;
    property WaterMapValue[X, Y: Integer]: Boolean read GetWaterMapValue;
    property AngleMapValue[X, Y: Integer]: Single read GetAngleMapValue;
  published
    property Terrain: TXTerrain read GetTerrain;
    property Project: TObject read FProject write SetProject;
    property TileCoverFileName: string read FTileCoverFileName write FTileCoverFileName;
    property HeightDataFileName: string read FHeightDataFileName write FHeightDataFileName;
    property SurfaceFileName: string read FSurfaceFileName write FSurfaceFileName;
    property DepthDataFileName: string read FDepthDataFileName write FDepthDataFileName;
    property TileSmoothListFileName: string read FTileSmoothListFileName write FTileSmoothListFileName;
    property TownTypesFileName: string read FTownTypesFileName write FTownTypesFileName;
    property FractionsFileName: string read FFractionsFileName write FFractionsFileName;
    property GlobalCoverFileName: string read FGlobalCoverFileName write FGlobalCoverFileName;
    property DecalPositionsFileName: string read FDecalPositionsFileName write FDecalPositionsFileName;
    property UnpreparedRiversFileName: string read FUnpreparedRiversFileName write FUnpreparedRiversFileName;
    property RiverMapFileName: string read FRiverMapFileName write FRiverMapFileName;
    property ForestPatternsFileName: string read FForestPatternsFileName write FForestPatternsFileName;
    property ForestMapFileName: string read FForestMapFileName write FForestMapFileName;
    property TileChallengeFileName: string read FTileChallengeFileName write FTileChallengeFileName;
    property ForestTileChallengeFileName: string read FForestTileChallengeFileName write FForestTileChallengeFileName;
    property RiverKeyPointsFileName: string read FRiverKeyPointsFileName write FRiverKeyPointsFileName;
    property OutputDataFileName: string read FOutputDataFileName write FOutputDataFileName;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property MaxDepth: Single read FMaxDepth write FMaxDepth;
    property MapWidth: Integer read FMapWidth write FMapWidth;
    property MapHeight: Integer read FMapHeight write FMapHeight;
    property SharpFactor: Single read FSharpFactor write FSharpFactor;
    property SmoothPasses: Integer read FSmoothPasses write FSmoothPasses;
    property TileSmoothPasses: Integer read FTileSmoothPasses write FTileSmoothPasses;
    property TownFailCount: Integer read FTownFailCount write FTownFailCount;
    property TownPlayerName: string read FTownPlayerName write FTownPlayerName;
    property TownPlayerRace: string read FTownPlayerRace write FTownPlayerRace;
    property ForestPlayerName: string read FForestPlayerName write FForestPlayerName;
    property ForestPlayerRace: string read FForestPlayerRace write FForestPlayerRace;
    property BridgePlayerName: string read FBridgePlayerName write FBridgePlayerName;
    property BridgePlayerRace: string read FBridgePlayerRace write FBridgePlayerRace;
    property TownRoadName: string read FTownRoadName write FTownRoadName;
    property VillageRoadName: string read FVillageRoadName write FVillageRoadName;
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
    property RandKey: Int64 read FRandKey write FRandKey;
    property TileMapSchemes: TXTileMapSchemesList read FTileMapSchemes write FTileMapSchemes;
    property TileSmoothList: TXTileSmoothList read FTileSmoothList write FTileSmoothList;
    property TownTypes: TXTownTypeCollection read FTownTypes write FTownTypes;
    property Fractions: TXFractionList read FFractions write FFractions;
    property AllTowns: TXTownList read FAllTowns write FAllTowns;
    property GlobalCover: TXGlobalTileList read FGlobalCover write FGlobalCover;
    property TownTrackNodes: TXTrackNodeList read FTownTrackNodes write FTownTrackNodes;
    property ForestPlayer: TXPlayer read FForestPlayer write FForestPlayer;
    property BridgePlayer: TXPlayer read FBridgePlayer write FBridgePlayer;
    property ConnectedIndices: TIntegerList read FConnectedIndices write FConnectedIndices;
    property UnconnectedIndices: TIntegerList read FUnconnectedIndices write FUnconnectedIndices;
    property TownPositionsList: TAffineVectorList read FTownPositionsList write FTownPositionsList;
    property RiverPositionsList: TAffineVectorList read FRiverPositionsList write FRiverPositionsList;
    property TmpList: TPersistentObjectList read FTmpList write FTmpList;
    property DecalSetManager: TXDecalSetManager read GetDecalSetManager;
    property RiverColor: Integer read FRiverColor write FRiverColor;
    property EndRiverColor: Integer read FEndRiverColor write FEndRiverColor;
    property BgColor: Integer read FBgColor write FBgColor;
    property UnrecognizedColor: Integer read FUnrecognizedColor write FUnrecognizedColor;
    property RiverColors: TXRiverColorList read FRiverColors write FRiverColors;
    property RiverKeyPoints: TXRiverKeyPointsList read FRiverKeyPoints write FRiverKeyPoints;
    property BridgeInfoList: TXBridgeInfoList read FBridgeInfoList write FBridgeInfoList;
    property LastBridgeIndex: Integer read FLastBridgeIndex write FLastBridgeIndex;
    property LastDecalIndex: Integer read FLastDecalIndex write FLastDecalIndex;
    property WaterMinY: Single read FWaterMinY write FWaterMinY;
    property WaterMaxY: Single read FWaterMaxY write FWaterMaxY;
    property RiverDecalFirstInd: Integer read FRiverDecalFirstInd write FRiverDecalFirstInd;
    property RiverDecalLastInd: Integer read FRiverDecalLastInd write FRiverDecalLastInd;
    property ForestPatterns: TXColorPatternsList read FForestPatterns write FForestPatterns;
    property TileChallengeList: TXTileChallengeList read FTileChallengeList write FTileChallengeList;
    property ForestTileChallengeList: TXTileChallengeList read FForestTileChallengeList write FForestTileChallengeList;
    property BitMap: TBitmap read FBitMap write FBitMap;
  end;

implementation

uses
  SysUtils, Forms, Math, JPEG, OSWGeometryBB, OSWApplicationFileIO, XWorld, XProject, XTerrainData, XSeason, XSeasonType, XWaterField, XMath, XGameObject, OSWGeometry, debug;

constructor TXBaseTileItem.Create;
begin
  inherited Create;
  FTileName := '';
  FTileIndex := -1;
  FFrequency := 0;
end;

procedure TXBaseTileItem.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    FFrequency := AParserStruct.ReadAsSingle('Freq', 0);
    FTileName := AParserStruct.ReadAsString('TileName', '');
  end;
end;

destructor TXBaseTilesList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXBaseTilesList.GetBaseTileItem(Index: Integer): TXBaseTileItem;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXBaseTileItem(Get(Index))
  else
    Result := nil;
end;

function TXBaseTilesList.AddBaseTileItem: TXBaseTileItem;
begin
  Result := TXBaseTileItem.Create;
  Add(Result);
end;

procedure TXBaseTilesList.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  BaseTileItem: TXBaseTileItem;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    Clean;
    for I := 0 to AParserStruct.Count - 1 do
    begin
      BaseTileItem := AddBaseTileItem;
      BaseTileItem.LoadFromStruct(AParserStruct.ChildByIndex[I]);
    end;
  end;
end;

constructor TXAngleTileItem.Create;
begin
  inherited Create;
  FAngleStart := 0;
  FAngleEnd := 0;
  FFrequency := 0;
  FTileName := '';
  FTileIndex := -1;
end;

procedure TXAngleTileItem.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    FAngleStart := AParserStruct.ReadAsSingle('AngleStart', 0);
    FAngleEnd := AParserStruct.ReadAsSingle('AngleEnd', 0);
    FTileName := AParserStruct.ReadAsString('TileName', '');
    FFrequency := AParserStruct.ReadAsSingle('Freq', 0);
  end;
end;

destructor TXAngleTilesList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXAngleTilesList.GetAngleTileItem(Index: Integer): TXAngleTileItem;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXAngleTileItem(Get(Index))
  else
    Result := nil;
end;

function TXAngleTilesList.AddAngleTileItem: TXAngleTileItem;
begin
  Result := TXAngleTileItem.Create;
  Add(Result);
end;

procedure TXAngleTilesList.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  AngleTileItem: TXAngleTileItem;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    Clean;
    for I := 0 to AParserStruct.Count - 1 do
    begin
      AngleTileItem := AddAngleTileItem;
      AngleTileItem.LoadFromStruct(AParserStruct.ChildByIndex[I]);
    end;
  end;
end;

constructor TXHeightZoneItem.Create;
begin
  inherited Create;
  FBaseTiles := TXBaseTilesList.Create;
  FAngleTiles := TXAngleTilesList.Create;
  FMinHeight := 0;
  FMaxHeight := 0;
end;

procedure TXHeightZoneItem.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    FMinHeight := AParserStruct.ReadAsSingle('MinHeight', FMinHeight);
    FMaxHeight := AParserStruct.ReadAsSingle('MaxHeight', FMaxHeight);
    FBaseTiles.LoadFromStruct(AParserStruct.Child['BaseTiles']);
    FAngleTiles.LoadFromStruct(AParserStruct.Child['AngleTiles']);
  end;
end;

destructor TXHeightZoneTilesList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXHeightZoneTilesList.GetHeightZoneItem(Index: Integer): TXHeightZoneItem;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXHeightZoneItem(Get(Index))
  else
    Result := nil;
end;

function TXHeightZoneTilesList.AddHeightZoneItem: TXHeightZoneItem;
begin
  Result := TXHeightZoneItem.Create;
  Add(Result);
end;

procedure TXHeightZoneTilesList.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  HeightZoneItem: TXHeightZoneItem;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    Clean;
    for I := 0 to AParserStruct.Count - 1 do
    begin
      HeightZoneItem := AddHeightZoneItem;
      HeightZoneItem.LoadFromStruct(AParserStruct.ChildByIndex[I]);
    end;
  end;
end;

constructor TXTileMapScheme.Create;
begin
  inherited Create;
  FHeightZoneTiles := TXHeightZoneTilesList.Create;
  FRedStart := 0;
  FGreenStart := 0;
  FBlueStart := 0;
  FRedEnd := 255;
  FGreenEnd := 255;
  FBlueEnd := 255;
end;

procedure TXTileMapScheme.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  S: string;
begin
  if AParserStruct <> nil then
  begin
    S := AParserStruct.ReadAsString('RGBStart', '');
    FRedStart := StrToInt(Copy(S, 1, Pos('.', S) - 1));
    Delete(S, 1, Pos('.', S));
    FGreenStart := StrToInt(Copy(S, 1, Pos('.', S) - 1));
    Delete(S, 1, Pos('.', S));
    FBlueStart := StrToInt(S);
    S := AParserStruct.ReadAsString('RGBEnd', '');
    FRedEnd := StrToInt(Copy(S, 1, Pos('.', S) - 1));
    Delete(S, 1, Pos('.', S));
    FGreenEnd := StrToInt(Copy(S, 1, Pos('.', S) - 1));
    Delete(S, 1, Pos('.', S));
    FBlueEnd := StrToInt(S);
    FHeightZoneTiles.LoadFromStruct(AParserStruct.Child['HeightTileZones']);
  end;
end;

destructor TXTileMapSchemesList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXTileMapSchemesList.GetTileMapSchemesItem(Index: Integer): TXTileMapScheme;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXTileMapScheme(Get(Index))
  else
    Result := nil;
end;

function TXTileMapSchemesList.AddTileMapSchemesItem: TXTileMapScheme;
begin
  Result := TXTileMapScheme.Create;
  Add(Result);
end;

function TXTileMapSchemesList.GetSchemeIndexByRGB(const V: TAffineVector): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if (TileMapSchemesItem[I].RedStart <= V[0]) and (TileMapSchemesItem[I].RedEnd >= V[0]) and
      (TileMapSchemesItem[I].GreenStart <= V[1]) and (TileMapSchemesItem[I].GreenEnd >= V[1]) and
      (TileMapSchemesItem[I].BlueStart <= V[2]) and (TileMapSchemesItem[I].BlueEnd >= V[2]) then
    begin
      Result := I;
      Break;
    end;
end;

procedure TXTileMapSchemesList.LoadFromFile(const S: string);
var
  Stream: TStream;
begin
  if FileStreamExists(S) then
  try
    Stream := CreateFileStream(S);
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXTileMapSchemesList.LoadFromStream(Stream: TStream);
var
  Struct: TOSWParserStruct;
  Parser: TOSWParserEx;
  I: Integer;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromStream(Stream);
    Clean;
    for I := 0 to Parser.Count - 1 do
    begin
      Struct := Parser.Section[I];
      AddTileMapSchemesItem.LoadFromStruct(Struct);
    end;
    Parser.Free;
  end;
end;

constructor TXRiverColor.Create;
begin
  inherited Create;
  FMinWidth := -1;
  FMaxWidth := -1;
  FColor := 0;
end;

procedure TXRiverColor.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  R, G, B: Integer;
begin
  if AParserStruct = nil then
    Exit;
  FMinWidth := AParserStruct.ReadAsInteger('MinWidth', FMinWidth);
  FMaxWidth := AParserStruct.ReadAsInteger('MaxWidth', FMaxWidth);
  R := AParserStruct.ReadAsInteger('Color.Red', 0);
  G := AParserStruct.ReadAsInteger('Color.Green', 0);
  B := AParserStruct.ReadAsInteger('Color.Blue', 0);
  FColor := R + G * 256 + B * 65536;
end;

destructor TXRiverColorList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXRiverColorList.GetRiverColor(Index: Integer): TXRiverColor;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXRiverColor(Get(Index))
  else
    Result := nil;
end;

function TXRiverColorList.AddRiverColor: TXRiverColor;
begin
  Result := TXRiverColor.Create;
  Add(Result);
end;

function TXRiverColorList.GetRiverColorByWidth(Index: Integer): TXRiverColor;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if (Index >= RiverColor[I].MinWidth) and (Index <= RiverColor[I].MaxWidth) then
    begin
      Result := RiverColor[I];
      Break;
    end;
end;

procedure TXRiverColorList.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  RiverColor: TXRiverColor;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    Clean;
    for I := 0 to AParserStruct.Count - 1 do
    begin
      RiverColor := AddRiverColor;
      RiverColor.LoadFromStruct(AParserStruct.ChildByIndex[I]);
    end;
  end;
end;

constructor TXPatternLayer.Create;
begin
  inherited Create;
  FPatternFreqs := TXPatternFreqs.Create;
end;

procedure TXPatternLayer.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
    FPatternFreqs.LoadFromStruct(AParserStruct);
end;

function TXPatternLayer.GetRandomPatternFreq: TXPatternFreq;
var
  R, S: Single;
  I: Integer;
begin
  S := 0;
  for I := 0 to FPatternFreqs.Count - 1 do
    S := S + FPatternFreqs.PatternFreq[I].Frequency;
  if S = 0 then
    Result := FPatternFreqs.PatternFreq[0]
  else
  begin
    R := System.Random * S;
    S := 0;
    for I := 0 to FPatternFreqs.Count - 1 do
    begin
      S := S + FPatternFreqs.PatternFreq[I].Frequency;
      if S > R then
        Break;
    end;
    Result := FPatternFreqs.PatternFreq[I];
  end;
end;

destructor TXPatternLayersList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXPatternLayersList.GetPatternLayer(Index: Integer): TXPatternLayer;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXPatternLayer(Get(Index))
  else
    Result := nil;
end;

function TXPatternLayersList.AddPatternLayer: TXPatternLayer;
begin
  Result := TXPatternLayer.Create;
  Add(Result);
end;

procedure TXPatternLayersList.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  PatternLayer: TXPatternLayer;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    Clean;
    for I := 0 to AParserStruct.Count - 1 do
    begin
      PatternLayer := AddPatternLayer;
      PatternLayer.LoadFromStruct(AParserStruct.ChildByIndex[I]);
    end;
  end;
end;

constructor TXColorPatternsItem.Create;
begin
  inherited Create;
  FGreen := 0;
  FPatternLayers := TXPatternLayersList.Create;
  FBorderPatterns := TXPatternFreqs.Create;
end;

procedure TXColorPatternsItem.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    FGreen := AParserStruct.ReadAsInteger('Green', FGreen);
    FPatternLayers.LoadFromStruct(AParserStruct.Child['PatternLayers']);
    FBorderPatterns.LoadFromStruct(AParserStruct.Child['BorderPatterns']);
  end;
end;

destructor TXColorPatternsList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXColorPatternsList.GetColorPatternsItem(Index: Integer): TXColorPatternsItem;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXColorPatternsItem(Get(Index))
  else
    Result := nil;
end;

function TXColorPatternsList.AddColorPatternsItem: TXColorPatternsItem;
begin
  Result := TXColorPatternsItem.Create;
  Add(Result);
end;

function TXColorPatternsList.GetColorPatternsItemByColor(Index: Integer): TXColorPatternsItem;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Index = ColorPatternsItem[I].Green then
    begin
      Result := ColorPatternsItem[I];
      Exit;
    end;
  Result := nil;
end;

procedure TXColorPatternsList.LoadFromFile(const S: string);
var
  Stream: TStream;
begin
  if FileStreamExists(S) then
  try
    Stream := CreateFileStream(S);
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXColorPatternsList.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Struct, Child: TOSWParserStruct;
  I: Integer;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromStream(Stream);
    Clean;
    Struct := Parser.Section[0];
    Struct := Struct.Child['ForestPatterns'];
    for I := 0 to Struct.Count - 1 do
    begin
      Child := Struct.ChildByIndex[I];
      AddColorPatternsItem.LoadFromStruct(Child);
    end;
    Parser.Free;
  end;
end;

constructor TXTileChallenge.Create;
begin
  inherited Create;
  FOldTileName := '';
  FOldTile := nil;
  FOldTileIndex := -1;
  FNewTileName := '';
  FNewTile := nil;
  FNewTileIndex := -1;
end;

procedure TXTileChallenge.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    FOldTileName := AParserStruct.ReadAsString('OldTile', FOldTileName);
    FNewTileName := AParserStruct.ReadAsString('NewTile', FNewTileName);
  end;
end;

constructor TXTileChallengeList.Create;
begin
  inherited Create;
  FProject := nil;
end;

destructor TXTileChallengeList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXTileChallengeList.GetTileChallenge(Index: Integer): TXTileChallenge;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXTileChallenge(Get(Index))
  else
    Result := nil;
end;

function TXTileChallengeList.AddTileChallenge: TXTileChallenge;
begin
  Result := TXTileChallenge.Create;
  Add(Result);
end;

function TXTileChallengeList.GetNewTileIndByOldTileInd(Index: Integer): Integer;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Index = TileChallenge[I].OldTileIndex then
    begin
      Result := TileChallenge[I].NewTileIndex;
      Exit;
    end;
  Result := -1;
end;

procedure TXTileChallengeList.AfterLoad;
var
  Item: TXTileChallenge;
  I: Integer;
begin
  for I := 0 to Count - 1 do
  begin
    Item := TileChallenge[I];
    Item.OldTile := TXProject(FProject).Resource.TileBlockLibrary.GetTileBlock(Item.OldTileName);
    Item.OldTileIndex := TXProject(FProject).Map.SeasonSet.DefaultSeason.FindTileBlock(Item.OldTileName);
    Item.NewTile := TXProject(FProject).Resource.TileBlockLibrary.GetTileBlock(Item.NewTileName);
    Item.NewTileIndex := TXProject(FProject).Map.SeasonSet.DefaultSeason.FindTileBlock(Item.NewTileName);
  end;
end;

procedure TXTileChallengeList.LoadFromFile(const S: string);
var
  Stream: TStream;
begin
  if FileStreamExists(S) then
  try
    Stream := CreateFileStream(S);
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXTileChallengeList.LoadFromStream(Stream: TStream);
var
  Item: TXTileChallenge;
  Parser: TOSWParserEx;
  Struct: TOSWParserStruct;
  I: Integer;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Struct := Parser.Section[0];
  if Struct <> nil then
  begin
    Struct := Struct.Child['TileChallengeList'];
    if Struct <> nil then
    begin
      Clean;
      for I := 0 to Struct.Count - 1 do
      begin
        Item := AddTileChallenge;
        Item.LoadFromStruct(Struct.ChildByIndex[I]);
      end;
    end;
  end;
  AfterLoad;
  Parser.Free;
end;

constructor TXBridgeInfo.Create;
begin
  inherited Create;
  Position := NullVector;
  Direction := XVector;
  FRiverDecal := nil;
  FNeedDecal := False;
  FRiverSubsetIndex := -1;
  FBridgeIndex := -1;
end;

destructor TXBridgeInfoList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXBridgeInfoList.GetBridgeInfo(Index: Integer): TXBridgeInfo;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXBridgeInfo(Get(Index))
  else
    Result := nil;
end;

function TXBridgeInfoList.AddBridgeInfo: TXBridgeInfo;
begin
  Result := TXBridgeInfo.Create;
  Add(Result);
end;

function TXBridgeInfoList.IsDecalInList(ADecal: TXDecal): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to Count - 1 do
    if ADecal = BridgeInfo[I].RiverDecal then
    begin
      Result := True;
      Break;
    end;
end;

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
  FRoadFactor := 3.4E38;
  FWaterBlocks := 1;
  FWaterOffset := 0;
  FWaterSmoothPasses := 0;
  FWaterSmoothFactor := 0;
  FWaterSmoothRadius := 0;
  FRiverPointsDistance := 3.4E38;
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
  FMinBridgeDistance := 3.4E38;
  FRoadFailCount := 0;
  FBridgeCollapseDist := 0;
  FMinBridgeAngle := 0;
  FRiverDecalCurve := 3.4E38;
  FRoadWaterFactor := 0;
  FRoadTerrainMaxAngle := 90;
  FRandKey := System.Random(MaxInt);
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

procedure TXGlobalMapGenerator.SetProject(Value: TObject);
begin
  FProject := Value;
  FTileSmoothList.Project := Value;
  FTownTypes.Project := Value;
  FFractions.Project := Value;
  FGlobalCover.Project := Value;
  FTileChallengeList.Project := Value;
  FForestTileChallengeList.Project := Value;
  with TXProject(FProject) do
  begin
    DecalSetManager.GlobalMapGen := Self;
    FTownTrackNodes := Map.World.TrackNodes.ActiveTrackNodeList;
  end;
end;

function TXGlobalMapGenerator.GetTerrain: TXTerrain;
begin
  if FProject <> nil then
    Result := TXProject(FProject).Terrain
  else
    Result := nil;
end;

function TXGlobalMapGenerator.GetDecalSetManager: TXDecalSetManager;
begin
  Result := TXProject(FProject).DecalSetManager;
end;

procedure TXGlobalMapGenerator.LoadFromFile(const S: string);
var
  Stream: TStream;
begin
  if FileStreamExists(S) then
  try
    Stream := CreateFileStream(S);
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXGlobalMapGenerator.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Struct: TOSWParserStruct;
  R, G, B: Integer;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  if Parser.Count > 0 then
  begin
    Struct := Parser.Section[0];
    FTileCoverFileName := Struct.ReadAsString('TileCoverFileName', '');
    FHeightDataFileName := Struct.ReadAsString('HeightDataFileName', '');
    FSurfaceFileName := Struct.ReadAsString('SurfaceFileName', '');
    FDepthDataFileName := Struct.ReadAsString('DepthDataFileName', '');
    FTileSmoothListFileName := Struct.ReadAsString('TileSmoothListFileName', '');
    FTownTypesFileName := Struct.ReadAsString('TownTypesFileName', '');
    FFractionsFileName := Struct.ReadAsString('FractionsFileName', '');
    FGlobalCoverFileName := Struct.ReadAsString('GlobalCoverFileName', '');
    FDecalPositionsFileName := Struct.ReadAsString('DecalPositionsFileName', '');
    FUnpreparedRiversFileName := Struct.ReadAsString('UnpreparedRiversFileName', '');
    FRiverMapFileName := Struct.ReadAsString('RiverMapFileName', '');
    FForestPatternsFileName := Struct.ReadAsString('ForestPatternsFileName', '');
    FForestMapFileName := Struct.ReadAsString('ForestMapFileName', '');
    FTileChallengeFileName := Struct.ReadAsString('TileChallengeFileName', '');
    FForestTileChallengeFileName := Struct.ReadAsString('ForestTileChallengeFileName', '');
    FRiverKeyPointsFileName := Struct.ReadAsString('RiverKeyPointsFileName', '');
    FOutputDataFileName := Struct.ReadAsString('OutputDataFileName', '');
    FMinHeight := Struct.ReadAsSingle('MinHeight', 0);
    FMaxHeight := Struct.ReadAsSingle('MaxHeight', 0);
    FMaxDepth := Struct.ReadAsSingle('MaxDepth', 0);
    FMapWidth := Struct.ReadAsInteger('MapWidth', 0);
    FMapHeight := Struct.ReadAsInteger('MapHeight', 0);
    FSharpFactor := Struct.ReadAsSingle('SharpFactor', FSharpFactor);
    FSmoothPasses := Struct.ReadAsInteger('SmoothPasses', FSmoothPasses);
    FTileSmoothPasses := Struct.ReadAsInteger('TileSmoothPasses', FTileSmoothPasses);
    FTownFailCount := Struct.ReadAsInteger('TownFailCount', FTownFailCount);
    FTownPlayerName := Struct.ReadAsString('TownPlayerName', FTownPlayerName);
    FTownPlayerRace := Struct.ReadAsString('TownPlayerRace', FTownPlayerRace);
    FForestPlayerName := Struct.ReadAsString('ForestPlayerName', FForestPlayerName);
    FForestPlayerRace := Struct.ReadAsString('ForestPlayerRace', FForestPlayerRace);
    FBridgePlayerName := Struct.ReadAsString('BridgePlayerName', FBridgePlayerName);
    FBridgePlayerRace := Struct.ReadAsString('BridgePlayerRace', FBridgePlayerRace);
    FTownRoadName := Struct.ReadAsString('TownRoadName', FTownRoadName);
    FVillageRoadName := Struct.ReadAsString('VillageRoadName', FVillageRoadName);
    FIsAddWater := Struct.ReadAsBoolean('IsAddWater', FIsAddWater);
    FIsGenerateTerrain := Struct.ReadAsBoolean('IsGenerateTerrain', FIsGenerateTerrain);
    FIsAddPatterns := Struct.ReadAsBoolean('IsAddPatterns', FIsAddPatterns);
    FIsAddTowns := Struct.ReadAsBoolean('IsAddTowns', FIsAddTowns);
    FIsAddRoads := Struct.ReadAsBoolean('IsAddRoads', FIsAddRoads);
    FIsAddRivers := Struct.ReadAsBoolean('IsAddRivers', FIsAddRivers);
    FIsResetHeightField := Struct.ReadAsBoolean('IsResetHeightField', FIsResetHeightField);
    FIsAddForest := Struct.ReadAsBoolean('IsAddForest', FIsAddForest);
    FNoIntersect := Struct.ReadAsBoolean('NoIntersect', FNoIntersect);
    FUpdateTerrain := Struct.ReadAsBoolean('UpdateTerrain', FUpdateTerrain);
    FLoadRivers := Struct.ReadAsBoolean('LoadRivers', FLoadRivers);
    FGetRiverPoints := Struct.ReadAsBoolean('GetRiverPoints', FGetRiverPoints);
    FRoadFactor := Struct.ReadAsSingle('RoadFactor', FRoadFactor);
    FWaterBlocks := Struct.ReadAsInteger('WaterBlocks', FWaterBlocks);
    FWaterOffset := Struct.ReadAsSingle('WaterOffset', FWaterOffset);
    FWaterSmoothPasses := Struct.ReadAsInteger('WaterSmoothPasses', FWaterSmoothPasses);
    FWaterSmoothFactor := Struct.ReadAsSingle('WaterSmoothFactor', FWaterSmoothFactor);
    FWaterSmoothRadius := Struct.ReadAsSingle('WaterSmoothRadius', FWaterSmoothRadius);
    FRiverPointsDistance := Struct.ReadAsSingle('RiverPointsDistance', FRiverPointsDistance);
    FWaterCollisionTag := Struct.ReadAsInteger('WaterCollisionTag', FWaterCollisionTag);
    FRiverMinPlateauRadius := Struct.ReadAsSingle('RiverMinPlateauRadius', FRiverMinPlateauRadius);
    FRiverPlateauFactor := Struct.ReadAsSingle('RiverPlateauFactor', FRiverPlateauFactor);
    FRiverDepthFactor := Struct.ReadAsSingle('RiverDepthFactor', FRiverDepthFactor);
    FRiverSmRadiusFactor := Struct.ReadAsSingle('RiverSmRadiusFactor', FRiverSmRadiusFactor);
    FRiverSmPassesFactor := Struct.ReadAsSingle('RiverSmPassesFactor', FRiverSmPassesFactor);
    FTileChallengeFactor := Struct.ReadAsSingle('TileChallengeFactor', FTileChallengeFactor);
    FFieldsRedColor := Struct.ReadAsInteger('FieldsRedColor', FFieldsRedColor);
    FTownSmoothRadiusFactor := Struct.ReadAsSingle('TownSmoothRadiusFactor', FTownSmoothRadiusFactor);
    FTownSmoothFactor := Struct.ReadAsSingle('TownSmoothFactor', FTownSmoothFactor);
    FTownSmoothPasses := Struct.ReadAsInteger('TownSmoothPasses', FTownSmoothPasses);
    FStraightRoadDistance := Struct.ReadAsSingle('StraightRoadDistance', FStraightRoadDistance);
    FMinBridgeDistance := Struct.ReadAsSingle('MinBridgeDistance', FMinBridgeDistance);
    FRoadFailCount := Struct.ReadAsInteger('RoadFailCount', FRoadFailCount);
    FBridgeCollapseDist := Struct.ReadAsSingle('BridgeCollapseDist', FBridgeCollapseDist);
    FMinBridgeAngle := Struct.ReadAsSingle('MinBridgeAngle', FMinBridgeAngle);
    FRiverDecalCurve := Struct.ReadAsSingle('RiverDecalCurve', FRiverDecalCurve);
    FRoadWaterFactor := Struct.ReadAsSingle('RoadWaterFactor', FRoadWaterFactor);
    FRoadTerrainMaxAngle := Struct.ReadAsSingle('RoadTerrainMaxAngle', FRoadTerrainMaxAngle);
    R := Struct.ReadAsInteger('RiverColor.Red', 0);
    G := Struct.ReadAsInteger('RiverColor.Green', 0);
    B := Struct.ReadAsInteger('RiverColor.Blue', 0);
    FRiverColor := R + (G shl 8) + (B shl 16);
    R := Struct.ReadAsInteger('EndRiverColor.Red', 0);
    G := Struct.ReadAsInteger('EndRiverColor.Green', 0);
    B := Struct.ReadAsInteger('EndRiverColor.Blue', 0);
    FEndRiverColor := R + (G shl 8) + (B shl 16);
    R := Struct.ReadAsInteger('BgColor.Red', 0);
    G := Struct.ReadAsInteger('BgColor.Green', 0);
    B := Struct.ReadAsInteger('BgColor.Blue', 0);
    FBgColor := R + (G shl 8) + (B shl 16);
    R := Struct.ReadAsInteger('UnrecognizedColor.Red', 0);
    G := Struct.ReadAsInteger('UnrecognizedColor.Green', 0);
    B := Struct.ReadAsInteger('UnrecognizedColor.Blue', 0);
    FUnrecognizedColor := R + (G shl 8) + (B shl 16);
    FRiverColors.Clean;
    Struct := Struct.Child['RiverColors'];
    if Struct <> nil then
      FRiverColors.LoadFromStruct(Struct);
  end;
  Parser.Free;
end;

procedure TXGlobalMapGenerator.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(S, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXGlobalMapGenerator.SaveToStream(Stream: TStream);
var
  I, R, G, B: Integer;
  Parser: TOSWParserEx;
  Struct, Child: TOSWParserStruct;
  Color: TXRiverColor;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Struct := Parser.AddSection(nil, '', '', '');
    Struct.WriteAsString('TileCoverFileName', FTileCoverFileName);
    Struct.WriteAsString('HeightDataFileName', FHeightDataFileName);
    Struct.WriteAsString('SurfaceFileName', FSurfaceFileName);
    Struct.WriteAsString('DepthDataFileName', FDepthDataFileName);
    Struct.WriteAsString('TileSmoothListFileName', FTileSmoothListFileName);
    Struct.WriteAsString('TownTypesFileName', FTownTypesFileName);
    Struct.WriteAsString('FractionsFileName', FFractionsFileName);
    Struct.WriteAsString('GlobalCoverFileName', FGlobalCoverFileName);
    Struct.WriteAsString('DecalPositionsFileName', FDecalPositionsFileName);
    Struct.WriteAsString('UnpreparedRiversFileName', FUnpreparedRiversFileName);
    Struct.WriteAsString('RiverMapFileName', FRiverMapFileName);
    Struct.WriteAsString('ForestPatternsFileName', FForestPatternsFileName);
    Struct.WriteAsString('ForestMapFileName', FForestMapFileName);
    Struct.WriteAsString('TileChallengeFileName', FTileChallengeFileName);
    Struct.WriteAsString('ForestTileChallengeFileName', FForestTileChallengeFileName);
    Struct.WriteAsString('RiverKeyPointsFileName', FRiverKeyPointsFileName);
    Struct.WriteAsString('OutputDataFileName', FOutputDataFileName);
    Struct.WriteAsSingle('MinHeight', FMinHeight);
    Struct.WriteAsSingle('MaxHeight', FMaxHeight);
    Struct.WriteAsSingle('MaxDepth', FMaxDepth);
    Struct.WriteAsInteger('MapWidth', FMapWidth);
    Struct.WriteAsInteger('MapHeight', FMapHeight);
    Struct.WriteAsSingle('SharpFactor', FSharpFactor);
    Struct.WriteAsInteger('SmoothPasses', FSmoothPasses);
    Struct.WriteAsInteger('TileSmoothPasses', FTileSmoothPasses);
    Struct.WriteAsInteger('TownFailCount', FTownFailCount);
    Struct.WriteAsString('TownPlayerName', FTownPlayerName);
    Struct.WriteAsString('TownPlayerRace', FTownPlayerRace);
    Struct.WriteAsString('ForestPlayerName', FForestPlayerName);
    Struct.WriteAsString('ForestPlayerRace', FForestPlayerRace);
    Struct.WriteAsString('BridgePlayerName', FBridgePlayerName);
    Struct.WriteAsString('BridgePlayerRace', FBridgePlayerRace);
    Struct.WriteAsString('TownRoadName', FTownRoadName);
    Struct.WriteAsString('VillageRoadName', FVillageRoadName);
    Struct.WriteAsBoolean('IsAddWater', FIsAddWater);
    Struct.WriteAsBoolean('IsGenerateTerrain', FIsGenerateTerrain);
    Struct.WriteAsBoolean('IsAddPatterns', FIsAddPatterns);
    Struct.WriteAsBoolean('IsAddTowns', FIsAddTowns);
    Struct.WriteAsBoolean('IsAddRoads', FIsAddRoads);
    Struct.WriteAsBoolean('IsAddRivers', FIsAddRivers);
    Struct.WriteAsBoolean('IsResetHeightField', FIsResetHeightField);
    Struct.WriteAsBoolean('IsAddForest', FIsAddForest);
    Struct.WriteAsBoolean('NoIntersect', FNoIntersect);
    Struct.WriteAsBoolean('UpdateTerrain', FUpdateTerrain);
    Struct.WriteAsBoolean('LoadRivers', FLoadRivers);
    Struct.WriteAsBoolean('GetRiverPoints', FGetRiverPoints);
    Struct.WriteAsSingle('RoadFactor', FRoadFactor);
    Struct.WriteAsInteger('WaterBlocks', FWaterBlocks);
    Struct.WriteAsSingle('WaterOffset', FWaterOffset);
    Struct.WriteAsInteger('WaterSmoothPasses', FWaterSmoothPasses);
    Struct.WriteAsSingle('WaterSmoothFactor', FWaterSmoothFactor);
    Struct.WriteAsSingle('WaterSmoothRadius', FWaterSmoothRadius);
    Struct.WriteAsSingle('RiverPointsDistance', FRiverPointsDistance);
    Struct.WriteAsInteger('WaterCollisionTag', FWaterCollisionTag);
    Struct.WriteAsSingle('RiverMinPlateauRadius', FRiverMinPlateauRadius);
    Struct.WriteAsSingle('RiverPlateauFactor', FRiverPlateauFactor);
    Struct.WriteAsSingle('RiverDepthFactor', FRiverDepthFactor);
    Struct.WriteAsSingle('RiverSmRadiusFactor', FRiverSmRadiusFactor);
    Struct.WriteAsSingle('RiverSmPassesFactor', FRiverSmPassesFactor);
    Struct.WriteAsSingle('TileChallengeFactor', FTileChallengeFactor);
    Struct.WriteAsInteger('FieldsRedColor', FFieldsRedColor);
    Struct.WriteAsSingle('TownSmoothRadiusFactor', FTownSmoothRadiusFactor);
    Struct.WriteAsSingle('TownSmoothFactor', FTownSmoothFactor);
    Struct.WriteAsSingle('TownSmoothPasses', FTownSmoothPasses);
    Struct.WriteAsSingle('StraightRoadDistance', FStraightRoadDistance);
    Struct.WriteAsSingle('MinBridgeDistance', FMinBridgeDistance);
    Struct.WriteAsInteger('RoadFailCount', FRoadFailCount);
    Struct.WriteAsSingle('BridgeCollapseDist', FBridgeCollapseDist);
    Struct.WriteAsSingle('MinBridgeAngle', FMinBridgeAngle);
    Struct.WriteAsSingle('RiverDecalCurve', FRiverDecalCurve);
    Struct.WriteAsSingle('RoadWaterFactor', FRoadWaterFactor);
    Struct.WriteAsSingle('RoadTerrainMaxAngle', FRoadTerrainMaxAngle);
    R := FRiverColor mod 256;
    G := FRiverColor mod 65536 div 256;
    B := FRiverColor div 65536;
    Struct.WriteAsInteger('RiverColor.Red', R);
    Struct.WriteAsInteger('RiverColor.Green', G);
    Struct.WriteAsInteger('RiverColor.Blue', B);
    R := FEndRiverColor mod 256;
    G := FEndRiverColor mod 65536 div 256;
    B := FEndRiverColor div 65536;
    Struct.WriteAsInteger('EndRiverColor.Red', R);
    Struct.WriteAsInteger('EndRiverColor.Green', G);
    Struct.WriteAsInteger('EndRiverColor.Blue', B);
    R := FBgColor mod 256;
    G := FBgColor mod 65536 div 256;
    B := FBgColor div 65536;
    Struct.WriteAsInteger('BgColor.Red', R);
    Struct.WriteAsInteger('BgColor.Green', G);
    Struct.WriteAsInteger('BgColor.Blue', B);
    R := FUnrecognizedColor mod 256;
    G := FUnrecognizedColor mod 65536 div 256;
    B := FUnrecognizedColor div 65536;
    Struct.WriteAsInteger('UnrecognizedColor.Red', R);
    Struct.WriteAsInteger('UnrecognizedColor.Green', G);
    Struct.WriteAsInteger('UnrecognizedColor.Blue', B);
    Struct := Struct.AddChild('RiverColors');
    for I := 0 to FRiverColors.Count - 1 do
    begin
      Color := FRiverColors.RiverColor[I];
      Child := Struct.AddChild('*');
      Child.WriteAsInteger('MinWidth', Color.MinWidth);
      Child.WriteAsInteger('MaxWidth', Color.MaxWidth);
      R := Color.Color mod 256;
      G := Color.Color mod 65536 div 256;
      B := Color.Color div 65536;
      Child.WriteAsInteger('Color.Red', R);
      Child.WriteAsInteger('Color.Green', G);
      Child.WriteAsInteger('Color.Blue', B);
    end;
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

function TXGlobalMapGenerator.GetRiverMapValue(X, Y: Integer): Integer;
begin
  if IsInRange(X, 0, FMapWidth - 1) and IsInRange(Y, 0, FMapHeight - 1) then
    Result := FIndexMap[X, Y]
  else
    Result := -1;
end;

procedure TXGlobalMapGenerator.SetRiverMapValue(X, Y, Value: Integer);
begin
  if IsInRange(X, 0, FMapWidth - 1) and IsInRange(Y, 0, FMapHeight - 1) then
    FIndexMap[X, Y] := Value;
end;

function TXGlobalMapGenerator.GetHeightData(X, Y: Integer): Single;
begin
  if IsInRange(X, 0, FMapWidth) and IsInRange(Y, 0, FMapHeight) then
    Result := FHeightMap[X, Y]
  else
    Result := 0;
end;

function TXGlobalMapGenerator.GetWaterMapValue(X, Y: Integer): Boolean;
begin
  if IsInRange(X, 0, FMapWidth) and IsInRange(Y, 0, FMapHeight) then
    Result := FWaterMask[X, Y]
  else
    Result := True;
end;

function TXGlobalMapGenerator.GetAngleMapValue(X, Y: Integer): Single;
begin
  if IsInRange(X, 0, FMapWidth) and IsInRange(Y, 0, FMapHeight) then
    Result := FDepthMap[X, Y]
  else
    Result := 0;
end;

procedure TXGlobalMapGenerator.FindTileIndicesByNames;
var
  I, J, K: Integer;
  SeasonType: TXSeasonType;
  BaseTiles: TXBaseTilesList;
  AngleTiles: TXAngleTilesList;
begin
  SeasonType := TXProject(FProject).Map.SeasonSet.SeasonIndex;
  for I := 0 to FTileMapSchemes.Count - 1 do
    for J := 0 to FTileMapSchemes.TileMapSchemesItem[I].HeightZoneTiles.Count - 1 do
    begin
      BaseTiles := FTileMapSchemes.TileMapSchemesItem[I].HeightZoneTiles.HeightZoneItem[J].BaseTiles;
      for K := 0 to BaseTiles.Count - 1 do
        BaseTiles.BaseTileItem[K].TileIndex :=
          TXProject(FProject).Map.SeasonSet.Season[SeasonType].FindTileBlock(BaseTiles.BaseTileItem[K].TileName);
      AngleTiles := FTileMapSchemes.TileMapSchemesItem[I].HeightZoneTiles.HeightZoneItem[J].AngleTiles;
      for K := 0 to AngleTiles.Count - 1 do
        AngleTiles.AngleTileItem[K].TileIndex :=
          TXProject(FProject).Map.SeasonSet.Season[SeasonType].FindTileBlock(AngleTiles.AngleTileItem[K].TileName);
    end;
end;

procedure TXGlobalMapGenerator.FindPatternsByNames;
var
  Freq: TXPatternFreq;
  I, J, K: Integer;
begin
  for I := 0 to FForestPatterns.Count - 1 do
  begin
    for J := 0 to FForestPatterns.ColorPatternsItem[I].PatternLayers.Count - 1 do
      for K := 0 to FForestPatterns.ColorPatternsItem[I].PatternLayers.PatternLayer[J].PatternFreqs.Count - 1 do
      begin
        Freq := FForestPatterns.ColorPatternsItem[I].PatternLayers.PatternLayer[J].PatternFreqs.PatternFreq[K];
        Freq.Pattern := TXProject(FProject).Resource.PatternCollection.PatternByName[Freq.PatternName];
      end;
    for J := 0 to FForestPatterns.ColorPatternsItem[I].BorderPatterns.Count - 1 do
    begin
      with FForestPatterns.ColorPatternsItem[I].BorderPatterns.PatternFreq[J] do
        Pattern := TXProject(FProject).Resource.PatternCollection.PatternByName[PatternName];
    end;
  end;
end;

procedure TXGlobalMapGenerator.Initialize;
begin
  FindTileIndicesByNames;
  FindPatternsByNames;
end;

procedure TXGlobalMapGenerator.InitializePlayers;
var
  APlayer: TXPlayer;
  I: Integer;
begin
  if FIsAddTowns then
    for I := 0 to FFractions.Count - 1 do
    begin
      APlayer := TXProject(FProject).Players.PlayerByName[FFractions.Fraction[I].PlayerName];
      if APlayer = nil then
        with TXProject(FProject).Players do
        begin
          APlayer := Add;
          APlayer.Name := FFractions.Fraction[I].PlayerName;
          APlayer.SetPlayerRace(Races.FindRaceByName(FTownPlayerRace));
        end
      else
        APlayer.DestroyGameObjects;
    end;
  FForestPlayer := TXProject(FProject).Players.PlayerByName[FForestPlayerName];
  if FForestPlayer = nil then
    with TXProject(FProject).Players do
    begin
      FForestPlayer := Add;
      FForestPlayer.Name := FForestPlayerName;
      FForestPlayer.SetPlayerRace(Races.FindRaceByName(FForestPlayerRace));
    end
  else
    FForestPlayer.DestroyGameObjects;
  FBridgePlayer := TXProject(FProject).Players.PlayerByName[FBridgePlayerName];
  if FBridgePlayer = nil then
    with TXProject(FProject).Players do
    begin
      FBridgePlayer := Add;
      FBridgePlayer.Name := FBridgePlayerName;
      FBridgePlayer.SetPlayerRace(Races.FindRaceByName(FBridgePlayerRace));
    end
  else
    FBridgePlayer.DestroyGameObjects;
end;

procedure TXGlobalMapGenerator.Prepare;
var
  I, J: Integer;
begin
  TLog('Initialization...');
  if FProject <> nil then
  begin
    with TXProject(FProject) do
    begin
      EditManager.FPickedObjects.ClearPickedObjects;
      Terrain.Borders.Enabled := False;
      if FIsAddRoads or FIsAddRivers then
        DecalManager.Clear;
      RenderTree.PatternMask.Clear;
      Map.World.ClearTags;
    end;
    if (TXProject(FProject).Terrain.Width <> FMapWidth) or (TXProject(FProject).Terrain.Height <> FMapHeight) then
      TXProject(FProject).NewGameMap(FMapWidth, FMapHeight, 0, 0);
    if High(FHeightMap) <> FMapWidth then
      SetLength(FHeightMap, FMapWidth + 1, FMapHeight + 1);
    if High(FTileMap) <> FMapWidth then
      SetLength(FTileMap, FMapWidth + 1, FMapHeight + 1);
    if High(FDepthMap) <> FMapWidth then
      SetLength(FDepthMap, FMapWidth + 1, FMapHeight + 1);
    if High(FWaterMask) <> FMapWidth then
      SetLength(FWaterMask, FMapWidth + 1, FMapHeight + 1);
    if High(FVectorMap) <> FMapWidth then
      SetLength(FVectorMap, FMapWidth, FMapHeight);
    if High(FRoadMask) <> FMapWidth then
      SetLength(FRoadMask, FMapWidth, FMapHeight);
    if High(FIndexMap) <> FMapWidth then
      SetLength(FIndexMap, FMapWidth, FMapHeight);
    if High(FTownMask) <> FMapWidth then
      SetLength(FTownMask, FMapWidth, FMapHeight);
    if High(FForestMask) <> FMapWidth then
      SetLength(FForestMask, FMapWidth, FMapHeight);
    if High(FSurfaceMap) <> FMapWidth then
      SetLength(FSurfaceMap, FMapWidth + 1, FMapHeight + 1);
    if FIsGenerateTerrain then
    begin
      for I := 0 to High(FHeightMap) - 1 do
        for J := 0 to High(FHeightMap[0]) - 1 do
          FHeightMap[I, J] := 0;
      for I := 0 to High(FTileMap) - 1 do
        for J := 0 to High(FTileMap[0]) - 1 do
          FTileMap[I, J] := 0;
      for I := 0 to High(FDepthMap) - 1 do
        for J := 0 to High(FDepthMap[0]) - 1 do
          FDepthMap[I, J] := 0;
    end;
    for I := 0 to High(FWaterMask) - 1 do
      for J := 0 to High(FWaterMask[0]) - 1 do
        FWaterMask[I, J] := False;
    for I := 0 to High(FVectorMap) - 1 do
      for J := 0 to High(FVectorMap[0]) - 1 do
        FVectorMap[I, J] := NullVector;
    if FIsAddRivers or FIsAddTowns or FIsAddRoads or FIsAddForest then
      for I := 0 to High(FTownMask) - 1 do
        for J := 0 to High(FTownMask[0]) - 1 do
          FTownMask[I, J] := False;
    if FIsAddForest then
      for I := 0 to High(FRoadMask) - 1 do
        for J := 0 to High(FRoadMask[0]) - 1 do
          FRoadMask[I, J] := False;
    if FIsAddRivers or FIsAddTowns then
      for I := 0 to High(FIndexMap) - 1 do
        for J := 0 to High(FIndexMap[0]) - 1 do
          FIndexMap[I, J] := -1;
    for I := 0 to High(FForestMask) - 1 do
      for J := 0 to High(FForestMask[0]) - 1 do
        FForestMask[I, J] := False;
    for I := 0 to High(FSurfaceMap) - 1 do
      for J := 0 to High(FSurfaceMap[0]) - 1 do
        FSurfaceMap[I, J] := 0;
  end;
  LoadData;
  Initialize;
  InitializePlayers;
  if FIsAddTowns then
    FAllTowns.Clean;
  if FIsAddRoads then
    FTownTrackNodes.Clean;
  TXProject(FProject).Map.WaterFields.Reset;
  FBridgeInfoList.Clean;
  FRiverKeyPoints.Clean;
  FRiverDecalFirstInd := -1;
  FRiverDecalLastInd := -1;
end;

function TXGlobalMapGenerator.LoadBMPFromFile(const S: string): Boolean;
var
  Jpeg: TJPEGImage;
begin
  Jpeg := TJPEGImage.Create;
  FBitMap.Width := 0;
  FBitMap.Height := 0;
  if ExtractFileExt(S) = '.bmp' then
  begin
    if FileStreamExists(ExtractFilePath(Application.ExeName) + S) then
      FBitMap.LoadFromFile(ExtractFilePath(Application.ExeName) + S)
    else
    begin
      Jpeg.Destroy;
      Result := False;
      Exit;
    end;
  end
  else if FileStreamExists(ExtractFilePath(Application.ExeName) + S) then
  begin
    Jpeg.LoadFromFile(ExtractFilePath(Application.ExeName) + S);
    FBitMap.Assign(Jpeg);
  end
  else
  begin
    Jpeg.Destroy;
    Result := False;
    Exit;
  end;
  Result := True;
  Jpeg.Destroy;
end;

function TXGlobalMapGenerator.GetPixelFromBitmap(ABitmap: TBitmap; X, Y: Single): Single;
var
  V1, V2, A, B: Single;
  X1, Y1, X2, Y2: Integer;
begin
  X1 := Floor(X);
  X2 := X1 + 1;
  Y1 := Floor(Y);
  Y2 := Y1 + 1;
  A := ABitmap.Canvas.Pixels[X1, Y1];
  B := ABitmap.Canvas.Pixels[X1, Y2];
  V1 := (B - A) * (Y - Y1) + A;
  A := ABitmap.Canvas.Pixels[X2, Y1];
  B := ABitmap.Canvas.Pixels[X2, Y2];
  V2 := (B - A) * (Y - Y1) + A;
  Result := (V2 - V1) * (X - X1) + V1;
end;

procedure TXGlobalMapGenerator.LoadHeightMapFromImage;
var
  Sum, X1, Y1, X2, Y2: Single;
  I, J, K, L, Count, Max: Integer;
begin
  if LoadBMPFromFile(FHeightDataFileName) then
  begin
    Max := -10000;
    with FBitMap do
      for I := 0 to Width - 1 do
        for J := 0 to Height - 1 do
          if Canvas.Pixels[I, J] div $10101 > Max then
            Max := Canvas.Pixels[I, J] div $10101;
    for I := 0 to FMapWidth - 1 do
      for J := 0 to FMapHeight - 1 do
      begin
        X1 := FBitMap.Width * I / FMapWidth;
        Y1 := FBitMap.Height * J / FMapHeight;
        X2 := FBitMap.Width / FMapWidth + X1;
        Y2 := FBitMap.Height / FMapHeight + Y1;
        Sum := 0;
        Count := 0;
        for K := Floor(X1) to Floor(X2) - 1 do
          for L := Floor(Y1) to Floor(Y2) - 1 do
          begin
            Sum := Sum + FBitMap.Canvas.Pixels[K, L] div $10101;
            Inc(Count);
          end;
        if Count > 0 then
          Sum := Sum / Count
        else
        begin
          Sum := Sum + GetPixelFromBitmap(FBitMap, X1, Y1) + GetPixelFromBitmap(FBitMap, X1, Y2) +
            GetPixelFromBitmap(FBitMap, X2, Y1) + GetPixelFromBitmap(FBitMap, X2, Y2);
          Sum := Sum / (4 * $10101);
        end;
        FHeightMap[I, J] := (FMaxHeight - FMinHeight) * Sum / Max + FMinHeight;
        if Sum = 0 then
          ;
      end;
    for I := 0 to FMapWidth do
      FHeightMap[I, FMapHeight] := FHeightMap[I, FMapHeight - 1];
    for J := 0 to FMapHeight do
      FHeightMap[FMapWidth, J] := FHeightMap[FMapWidth - 1, J];
  end;
end;

procedure TXGlobalMapGenerator.LoadDepthMapFromImage;
var
  Sum, X1, Y1, X2, Y2: Single;
  I, J, K, L, Count, Min: Integer;
  IsWater: Boolean;
begin
  if LoadBMPFromFile(FDepthDataFileName) then
  begin
    Min := 256;
    with FBitMap do
      for I := 0 to Width - 1 do
        for J := 0 to Height - 1 do
          if (Canvas.Pixels[I, J] > 0) and (Canvas.Pixels[I, J] div $10101 < Min) then
            Min := Canvas.Pixels[I, J] div $10101;
    for I := 0 to FMapWidth - 1 do
      for J := 0 to FMapHeight - 1 do
      begin
        X1 := FBitMap.Width * I / FMapWidth;
        Y1 := FBitMap.Height * J / FMapHeight;
        X2 := FBitMap.Width / FMapWidth + X1;
        Y2 := FBitMap.Height / FMapHeight + Y1;
        Sum := 0;
        Count := 0;
        IsWater := True;
        for K := Floor(X1) to Floor(X2) - 1 do
          for L := Floor(Y1) to Floor(Y2) - 1 do
          begin
            Sum := Sum + FBitMap.Canvas.Pixels[K, L] div $10101;
            if FBitMap.Canvas.Pixels[K, L] = 0 then
              IsWater := False;
            Inc(Count);
          end;
        if Count > 0 then
          Sum := Sum / Count
        else
        begin
          Sum := Sum + GetPixelFromBitmap(FBitMap, X1, Y1) + GetPixelFromBitmap(FBitMap, X1, Y2) +
            GetPixelFromBitmap(FBitMap, X2, Y1) + GetPixelFromBitmap(FBitMap, X2, Y2);
          Sum := Sum / (4 * $10101);
        end;
        if IsWater then
        begin
          FHeightMap[I, J] := (255 - Sum) * (FMaxDepth - FMinHeight) / (255 - Min) + FMinHeight;
          if FMapWidth - 1 = I then
            FHeightMap[FMapWidth, J] := (255 - Sum) * (FMaxDepth - FMinHeight) / (255 - Min) + FMinHeight;
          if FMapHeight - 1 = J then
            FHeightMap[I, FMapHeight] := (255 - Sum) * (FMaxDepth - FMinHeight) / (255 - Min) + FMinHeight;
          FWaterMask[I, J] := True;
          FTownMask[I, J] := True;
        end;
      end;
  end;
end;

procedure TXGlobalMapGenerator.LoadColormapFromImage;

  function GetPixel(X, Y: Single): TAffineVector;
  var
    V1, V2, A, B: TAffineVector;
    X1, Y1, X2, Y2: Integer;
  begin
    X1 := Floor(X);
    X2 := X1 + 1;
    Y1 := Floor(Y);
    Y2 := Y1 + 1;
    A[2] := FBitMap.Canvas.Pixels[X1, Y1] div 65536;
    A[1] := FBitMap.Canvas.Pixels[X1, Y1] div 256 mod 256;
    A[0] := FBitMap.Canvas.Pixels[X1, Y1] mod 256;
    B[2] := FBitMap.Canvas.Pixels[X1, Y2] div 65536;
    B[1] := FBitMap.Canvas.Pixels[X1, Y2] div 256 mod 256;
    B[0] := FBitMap.Canvas.Pixels[X1, Y2] mod 256;
    V1 := VectorAdd(A, VectorScale(VectorSubtract(B, A), Y - Y1));
    A[2] := FBitMap.Canvas.Pixels[X2, Y1] div 65536;
    A[1] := FBitMap.Canvas.Pixels[X2, Y1] div 256 mod 256;
    A[0] := FBitMap.Canvas.Pixels[X2, Y1] mod 256;
    B[2] := FBitMap.Canvas.Pixels[X2, Y2] div 65536;
    B[1] := FBitMap.Canvas.Pixels[X2, Y2] div 256 mod 256;
    B[0] := FBitMap.Canvas.Pixels[X2, Y2] mod 256;
    V2 := VectorAdd(A, VectorScale(VectorSubtract(B, A), Y - Y1));
    Result := VectorAdd(V1, VectorScale(VectorSubtract(V2, V1), X - X1));
  end;

var
  X, Y: Single;
  V: TAffineVector;
  I, J: Integer;
begin
  if LoadBMPFromFile(FSurfaceFileName) then
    for I := 0 to FMapWidth - 1 do
      for J := 0 to FMapHeight - 1 do
      begin
        X := FBitMap.Width * I / FMapWidth;
        Y := FBitMap.Height * J / FMapHeight;
        V[2] := FBitMap.Canvas.Pixels[Floor(X), Floor(Y)] div 65536;
        V[1] := FBitMap.Canvas.Pixels[Floor(X), Floor(Y)] div 256 mod 256;
        V[0] := FBitMap.Canvas.Pixels[Floor(X), Floor(Y)] mod 256;
        FVectorMap[I, J] := V;
      end;
end;

procedure TXGlobalMapGenerator.CalcAngleMap;
var
  S, C, A1, A2: Single;
  I, J: Integer;
  V1, V2, V3, N, D1, D2: TAffineVector;
begin
  for I := 0 to FMapWidth - 1 do
    for J := 0 to FMapHeight - 1 do
    begin
      V1 := AffineVectorMake(I, FHeightMap[I, J], J);
      V2 := AffineVectorMake(I + 1, FHeightMap[I + 1, J + 1], J + 1);
      V3 := AffineVectorMake(I, FHeightMap[I, J + 1], J + 1);
      D1 := VectorNormalize(VectorSubtract(V3, V1));
      D2 := VectorNormalize(VectorSubtract(V3, V2));
      N := VectorNormalize(VectorCrossProduct(D2, D1));
      S := VectorLength(VectorCrossProduct(N, YVector));
      C := VectorDotProduct(N, YVector);
      A1 := RadToDeg(AngleBySinCos(S, C));
      if A1 > 90 then
        A1 := 180 - A1;
      V1 := AffineVectorMake(I, FHeightMap[I, J], J);
      V2 := AffineVectorMake(I + 1, FHeightMap[I + 1, J + 1], J + 1);
      V3 := AffineVectorMake(I + 1, FHeightMap[I + 1, J], J);
      D1 := VectorNormalize(VectorSubtract(V3, V1));
      D2 := VectorNormalize(VectorSubtract(V3, V2));
      N := VectorNormalize(VectorCrossProduct(D2, D1));
      S := VectorLength(VectorCrossProduct(N, YVector));
      C := VectorDotProduct(N, YVector);
      A2 := RadToDeg(AngleBySinCos(S, C));
      if A2 > 90 then
        A2 := 180 - A2;
      FDepthMap[I, J] := MaxFloat(A1, A2);
      if FDepthMap[I, J] < 0 then
        FDepthMap[I, J] := -FDepthMap[I, J];
    end;
end;

procedure TXGlobalMapGenerator.SmoothHeightMap;
var
  V: Single;
  I, J, K: Integer;
begin
  for K := 0 to FSmoothPasses - 1 do
    for I := 1 to FMapWidth - 2 do
      for J := 1 to FMapHeight - 2 do
      begin
        V := MaxFloat(Abs(FHeightMap[I, J] - FHeightMap[I - 1, J]), Abs(FHeightMap[I, J] - FHeightMap[I + 1, J]));
        V := MaxFloat(V, Abs(FHeightMap[I, J] - FHeightMap[I, J - 1]), Abs(FHeightMap[I, J] - FHeightMap[I, J + 1]));
        if V > FSharpFactor then
          FHeightMap[I, J] := (FHeightMap[I, J] + FHeightMap[I - 1, J] + FHeightMap[I + 1, J] + FHeightMap[I, J - 1] +
            FHeightMap[I, J + 1]) / 5;
      end;
end;

procedure TXGlobalMapGenerator.SmoothTiles;
begin
  FTileSmoothList.SmoothTileMap(0, 0, FMapWidth, FMapHeight, FTileMap, FTileSmoothPasses);
end;

procedure TXGlobalMapGenerator.LoadData;
begin
  if FIsGenerateTerrain then
  begin
    LoadHeightMapFromImage;
    LoadColormapFromImage;
    FTileMapSchemes.LoadFromFile(FTileCoverFileName);
    FTileSmoothList.LoadFromFile(FTileSmoothListFileName);
  end;
  if FIsAddWater then
    LoadDepthMapFromImage;
  DecalSetManager.DecalSetList.LoadFromFile(TXProject(FProject).Resource.DecalSetListFileName);
  DecalSetManager.RiverDecalSetList.LoadFromFile(TXProject(FProject).Resource.RiverDecalManagerFileName);
  FTownTypes.LoadFromFile(FTownTypesFileName);
  FFractions.LoadFromFile(FFractionsFileName);
  FGlobalCover.LoadFromFile(FGlobalCoverFileName);
  FForestPatterns.LoadFromFile(FForestPatternsFileName);
  FTileChallengeList.LoadFromFile(FTileChallengeFileName);
  FForestTileChallengeList.LoadFromFile(FForestTileChallengeFileName);
end;

procedure TXGlobalMapGenerator.GenerateTileMap(var ATileMap: TXTileMap; Step: Integer);
var
  K, L, M: Integer;
  I, J, N, Scheme: Integer;
  Sum, R, S, H: Single;
begin
  if Step <> 0 then
    for I := 0 to FMapWidth div Step - 1 do
      for J := 0 to FMapHeight div Step - 1 do
      begin
        Scheme := FTileMapSchemes.SchemeIndexByRGB[FVectorMap[I, J]];
        if Scheme > -1 then
        begin
          H := 0;
          for K := 0 to Step - 1 do
            for L := 0 to Step - 1 do
              if IsInRange(I * Step + K, 0, FMapWidth) and IsInRange(J * Step + L, 0, FMapHeight) then
                H := H + FHeightMap[I * Step + K, J * Step + L];
          H := H / Sqr(Step);
          with FTileMapSchemes.TileMapSchemesItem[Scheme].HeightZoneTiles do
            for N := 0 to Count - 1 do
              if (HeightZoneItem[N].MinHeight <= H - FMinHeight) and (HeightZoneItem[N].MaxHeight > H - FMinHeight) then
              begin
                Sum := 0;
                for M := 0 to HeightZoneItem[N].BaseTiles.Count - 1 do
                  if HeightZoneItem[N].BaseTiles.BaseTileItem[M].TileIndex > -1 then
                    Sum := Sum + HeightZoneItem[N].BaseTiles.BaseTileItem[M].Frequency;
                R := Random * Sum;
                S := 0;
                M := 0;
                while (S < R) and (M < HeightZoneItem[N].BaseTiles.Count) do
                begin
                  if HeightZoneItem[N].BaseTiles.BaseTileItem[M].TileIndex > -1 then
                    S := S + HeightZoneItem[N].BaseTiles.BaseTileItem[M].Frequency;
                  Inc(M);
                end;
                M := MaxInteger(0, M - 1);
                if HeightZoneItem[N].BaseTiles.BaseTileItem[M].TileIndex > -1 then
                  for K := 0 to Step - 1 do
                    for L := 0 to Step - 1 do
                      if IsInRange(I * Step + K, 0, FMapWidth) and IsInRange(J * Step + L, 0, FMapHeight) then
                        ATileMap[I * Step + K, J * Step + L] := HeightZoneItem[N].BaseTiles.BaseTileItem[M].TileIndex;
              end;
        end;
      end;
end;

procedure TXGlobalMapGenerator.GenerateAngleTiles;
var
  Zone: TXHeightZoneItem;
  Sum, Angle: Single;
  I, J, K, L, Scheme: Integer;
begin
  for I := 0 to FMapWidth - 1 do
    for J := 0 to FMapHeight - 1 do
    begin
      Angle := FDepthMap[I, J];
      Scheme := FTileMapSchemes.SchemeIndexByRGB[FVectorMap[I, J]];
      if Scheme > -1 then
        for K := 0 to FTileMapSchemes.TileMapSchemesItem[Scheme].HeightZoneTiles.Count - 1 do
          if (FTileMapSchemes.TileMapSchemesItem[Scheme].HeightZoneTiles.HeightZoneItem[K].MinHeight <= FHeightMap[I, J]) and
            (FTileMapSchemes.TileMapSchemesItem[Scheme].HeightZoneTiles.HeightZoneItem[K].MaxHeight > FHeightMap[I, J]) then
          begin
            Zone := FTileMapSchemes.TileMapSchemesItem[Scheme].HeightZoneTiles.HeightZoneItem[K];
            Sum := 0;
            for L := 0 to Zone.AngleTiles.Count - 1 do
              if (Zone.AngleTiles.AngleTileItem[L].AngleStart < Angle) and
                (Zone.AngleTiles.AngleTileItem[L].AngleEnd > Angle) then
                Sum := Sum + Zone.AngleTiles.AngleTileItem[L].Frequency;
            if Sum > 0 then
              for L := 0 to Zone.AngleTiles.Count - 1 do
                if (Zone.AngleTiles.AngleTileItem[L].AngleStart < Angle) and
                  (Zone.AngleTiles.AngleTileItem[L].AngleEnd > Angle) then
                  if (Zone.AngleTiles.AngleTileItem[L].TileIndex > -1) and
                    (Zone.AngleTiles.AngleTileItem[L].Frequency > Random) then
                    FTileMap[I, J] := Zone.AngleTiles.AngleTileItem[L].TileIndex;
          end;
    end;
end;

procedure TXGlobalMapGenerator.CopyHeightDataToTerrain;
var
  I, J: Integer;
begin
  for I := 0 to FMapWidth do
    for J := 0 to FMapHeight do
      TXProject(FProject).Terrain.TerrainData.SetHeightData(I, FMapHeight - J, FHeightMap[I, J]);
end;

procedure TXGlobalMapGenerator.CopyTileDataToTerrain;
var
  Data: TXTerrainData;
  Inf: TXTileInf;
  I, J, W, H: Integer;
begin
  W := FMapWidth;
  H := FMapHeight;
  Data := TXProject(FProject).Terrain.TerrainData;
  for I := W * 2 - 1 downto 0 do
    for J := H * 2 - 1 downto 0 do
    begin
      Inf := Data.GetTileInf(I div 2, J div 2);
      Inf.Tiles[I mod 2, J mod 2] := FTileMap[(I + 1) div 2, (J + 1) div 2];
      Data.SetTileInf(I div 2, J div 2, Inf);
    end;
end;

procedure TXGlobalMapGenerator.GetTileDataFromTerrain;
var
  X, Y: Integer;
  Data: TXTerrainData;
  I, J: Integer;
begin
  Data := TXProject(FProject).Terrain.TerrainData;
  for I := 0 to FMapWidth do
    for J := 0 to FMapHeight do
    begin
      if I < FMapWidth then
        X := 0
      else
        X := 1;
      if J < FMapHeight then
        Y := 0
      else
        Y := 1;
      FTileMap[I, J] := Data.GetTileInf(I, J).Tiles[X, Y];
    end;
end;

procedure TXGlobalMapGenerator.SmoothFinalHeightMap(X, Y, Radius: Integer);
var
  I, J: Integer;
begin
  for I := -Radius to Radius do
    for J := -Radius to Radius do
      if Sqr(I) + Sqr(J) <= Radius then
        if IsInRange(X + I, 1, FMapWidth - 1) and IsInRange(Y + J, 1, FMapHeight - 1) then
          FSurfaceMap[X + I, Y + J] := (FSurfaceMap[X + I - 1, Y + J] + FHeightMap[X + I - 1, Y + J] +
            FSurfaceMap[X + I + 1, Y + J] + FHeightMap[X + I + 1, Y + J] + FSurfaceMap[X + I, Y + J] +
            FHeightMap[X + I, Y + J] + FSurfaceMap[X + I, Y + J - 1] + FHeightMap[X + I, Y + J - 1] +
            FSurfaceMap[X + I, Y + J + 1] + FHeightMap[X + I, Y + J + 1]) / 5 - FHeightMap[X + I, Y + J];
end;

procedure TXGlobalMapGenerator.ImplementOffsetMap;
var
  I, J: Integer;
begin
  for I := 0 to FMapWidth do
    for J := 0 to FMapHeight do
      FHeightMap[I, J] := FHeightMap[I, J] + FSurfaceMap[I, J];
end;

procedure TXGlobalMapGenerator.ResetHeightData;
var
  I, J: Integer;
begin
  for I := 0 to High(FHeightMap) - 1 do
    for J := 0 to High(FHeightMap[0]) - 1 do
      FHeightMap[I, J] := 0;
  for I := 0 to High(FTileMap) - 1 do
    for J := 0 to High(FTileMap[0]) - 1 do
      FTileMap[I, J] := 0;
end;

procedure TXGlobalMapGenerator.AddForest;
var
  Item: TXColorPatternsItem;
  X1, Y1, X2, Y2: Single;
  Pattern: TXPattern;
  I, J, Layer, K, L, M, N: Integer;
  IsBorder: Boolean;
  Color, MaxCount: Integer;
begin
  TLog('Adding forest...');
  if FForestPatterns.Count > 0 then
  begin
    FBitMap.LoadFromFile(FForestMapFileName);
    for I := 0 to FMapWidth - 1 do
      for J := 0 to FMapHeight - 1 do
      begin
        X1 := FBitMap.Width * I / FMapWidth;
        Y1 := FBitMap.Height * J / FMapHeight;
        X2 := FBitMap.Width / FMapWidth + X1;
        Y2 := FBitMap.Height / FMapHeight + Y1;
        IsBorder := False;
        for K := Floor(X1) to Floor(X2) - 1 do
          for L := Floor(Y1) to Floor(Y2) - 1 do
            if not IsBorder then
            begin
              Color := FBitMap.Canvas.Pixels[K, L] mod 65536 div 256;
              Item := FForestPatterns.ColorPatternsItemByColor[Color];
              if (Item <> nil) and (Item.BorderPatterns.Count > 0) then
                for M := -1 to 1 do
                  for N := -1 to 1 do
                    if ((K <> 0) or (L <> 0)) and not IsBorder then
                      if FBitMap.Canvas.Pixels[K + M, L + N] mod 65536 div 256 = 0 then
                        IsBorder := True;
            end;
        if IsBorder then
          FForestMask[I, J] := True;
      end;
    for I := 0 to FMapWidth - 1 do
      for J := 0 to FMapHeight - 1 do
        if FTownMask[I, J] then
          for K := -1 to 1 do
            for L := -1 to 1 do
              if (K <> 0) or (L <> 0) and not FTownMask[I + K, J + L] then
              begin
                X1 := FBitMap.Width * (I + K) / FMapWidth;
                Y1 := FBitMap.Height * (J + L) / FMapHeight;
                X2 := FBitMap.Width / FMapWidth + X1;
                Y2 := FBitMap.Height / FMapHeight + Y1;
                for M := Floor(X1) to Floor(X2) - 1 do
                  for N := Floor(Y1) to Floor(Y2) - 1 do
                  begin
                    Color := FBitMap.Canvas.Pixels[M, N] mod 65536 div 256;
                    Item := FForestPatterns.ColorPatternsItemByColor[Color];
                    if (Item <> nil) and (Item.BorderPatterns.Count > 0) then
                      FForestMask[I + K, J + L] := True;
                  end;
              end;
    for I := 0 to FMapWidth - 1 do
      for J := 0 to FMapHeight - 1 do
        if FForestMask[I, J] then
        begin
          X1 := FBitMap.Width * I / FMapWidth;
          Y1 := FBitMap.Height * J / FMapHeight;
          X2 := FBitMap.Width / FMapWidth + X1;
          Y2 := FBitMap.Height / FMapHeight + Y1;
          Pattern := nil;
          for K := Floor(X1) to Floor(X2) - 1 do
            for L := Floor(Y1) to Floor(Y2) - 1 do
              if Pattern = nil then
              begin
                Color := FBitMap.Canvas.Pixels[K, L] mod 65536 div 256;
                Item := FForestPatterns.ColorPatternsItemByColor[Color];
                if (Item <> nil) and (Item.BorderPatterns.Count > 0) then
                  Pattern := Item.BorderPatterns.RandomPatternFreq.Pattern;
              end;
          if Pattern <> nil then
            TryForestPatternStand(FForestPlayer, Pattern, nil, I - FMapWidth div 2, J - FMapHeight div 2,
              Random(4) * (Pi / 2), 0);
        end;
    MaxCount := 0;
    for I := 0 to FForestPatterns.Count - 1 do
      if FForestPatterns.ColorPatternsItem[I].PatternLayers.Count > MaxCount then
        MaxCount := FForestPatterns.ColorPatternsItem[I].PatternLayers.Count;
    for Layer := 0 to MaxCount - 1 do
      for I := 0 to FMapWidth - 1 do
        for J := 0 to FMapHeight - 1 do
          if not FForestMask[I, J] then
          begin
            X1 := FBitMap.Width * I / FMapWidth;
            Y1 := FBitMap.Height * J / FMapHeight;
            X2 := FBitMap.Width / FMapWidth + X1;
            Y2 := FBitMap.Height / FMapHeight + Y1;
            Pattern := nil;
            for K := Floor(X1) to Floor(X2) - 1 do
              for L := Floor(Y1) to Floor(Y2) - 1 do
                if Pattern = nil then
                begin
                  Color := FBitMap.Canvas.Pixels[K, L] mod 65536 div 256;
                  Item := FForestPatterns.ColorPatternsItemByColor[Color];
                  if (Item <> nil) and (Item.PatternLayers.Count > Layer) then
                    Pattern := Item.PatternLayers.PatternLayer[Layer].RandomPatternFreq.Pattern;
                end;
            if Pattern <> nil then
              TryForestPatternStand(FForestPlayer, Pattern, nil, I - FMapWidth div 2, J - FMapHeight div 2,
                Random(4) * (Pi / 2), 0);
          end;
  end;
end;

procedure TXGlobalMapGenerator.ChallengeTiles;
var
  I, J: Integer;
  X1, Y1, X2, Y2: Single;
  Found: Boolean;
  K, L, Color, Index: Integer;
begin
  TLog('Tiles challenging...');
  if FTileChallengeList.Count > 0 then
  begin
    FBitMap.LoadFromFile(FForestMapFileName);
    for I := 0 to FMapWidth - 1 do
      for J := 0 to FMapHeight - 1 do
        if not FTownMask[I, J] then
        begin
          X1 := FBitMap.Width * I / FMapWidth;
          Y1 := FBitMap.Height * J / FMapHeight;
          X2 := FBitMap.Width / FMapWidth + X1;
          Y2 := FBitMap.Height / FMapHeight + Y1;
          Found := False;
          for K := Floor(X1) to Floor(X2) - 1 do
            for L := Floor(Y1) to Floor(Y2) - 1 do
            begin
              Color := FBitMap.Canvas.Pixels[I, J];
              if Color mod 256 = FFieldsRedColor then
                Found := True;
            end;
          if Found and (Random < FTileChallengeFactor) then
          begin
            Index := FTileMap[I, J];
            Index := FTileChallengeList.NewTileIndByOldTileInd[Index];
            if Index > -1 then
              FTileMap[I, J] := Index;
          end;
        end;
  end;
  if FForestTileChallengeList.Count > 0 then
  begin
    FBitMap.LoadFromFile(FForestMapFileName);
    for I := 1 to FMapWidth - 1 do
      for J := 1 to FMapHeight - 1 do
        if FRoadMask[I, J] and (Random < FTileChallengeFactor) then
        begin
          Index := FTileMap[I, J];
          Index := FForestTileChallengeList.NewTileIndByOldTileInd[Index];
          if Index > -1 then
            FTileMap[I, J] := Index;
        end;
  end;
end;

procedure TXGlobalMapGenerator.RaycastTrackNodes;
var
  P: TAffineVector;
  I: Integer;
begin
  for I := 0 to FTownTrackNodes.Count - 1 do
  begin
    P := FTownTrackNodes.TrackNode[I].Position;
    P[1] := TXProject(FProject).Terrain.RaycastIntersect(P[0], -P[2]) + 1;
    FTownTrackNodes.TrackNode[I].Position := P;
  end;
end;

procedure TXGlobalMapGenerator.GenerateMap;
begin
  Prepare;
  TLog('Pattern library loading ...');
  if FIsAddTowns or FIsAddForest or FIsAddPatterns then
    TXProject(FProject).Resource.PatternCollection.LoadPatterns(True, True);
  if FIsGenerateTerrain and not FIsResetHeightField then
  begin
    TLog('Generating terrain...');
    SmoothHeightMap;
    CalcAngleMap;
    GenerateTileMap(FTileMap, 1);
    GenerateAngleTiles;
    SmoothTiles;
  end;
  if FIsAddWater then
  begin
    AddWater;
    SmoothWaterLine;
    ReCalculateWaterMap;
  end;
  if FIsResetHeightField then
  begin
    ResetHeightData;
    CopyTileDataToTerrain;
  end;
  if FIsAddRivers then
    GenerateRivers;
  ImplementOffsetMap;
  CalcAngleMap;
  if FIsAddTowns then
    AddTowns;
  if FIsAddRoads then
    AddRoads;
  if FIsAddTowns then
    AddVillages;
  if FIsAddRoads then
    AddVillageRoads;
  if FIsAddPatterns then
    AddGlobalCover;
  AddBridges;
  if FIsAddForest then
    AddForest;
  if FIsGenerateTerrain then
  begin
    ChallengeTiles;
    CopyTileDataToTerrain;
  end;
  if FIsGenerateTerrain or FIsAddWater or FIsResetHeightField then
    CopyHeightDataToTerrain;
  RaycastTrackNodes;
  AddWaterCollision;
  ClearBridgesCollision;
  SaveDataToOutputFile;
  if FUpdateTerrain then
  begin
    TLog('Updating horizon...');
    Terrain.Update;
    if TXProject(FProject).RenderTree.HorizonRender.Enabled then
      TXProject(FProject).RenderTree.HorizonRender.UpdateHorizonTexture;
  end;
  TLog('Generation finished');
end;

procedure TXGlobalMapGenerator.FillPatternMap(X, Y: Integer; APattern: TXPattern; Angle: Single);
var
  I, J, K, L: Integer;
  V: TAffineVector;
begin
  for I := X - (APattern.Width - 1) div 2 to X + (APattern.Width - 1) div 2 do
    for J := Y - (APattern.Height - 1) div 2 to Y + (APattern.Height - 1) div 2 do
    begin
      SetVector(V, I - X, 0, J - Y);
      RotateVectorAroundY(V, 2 * Pi - Angle);
      K := Round(X + V[0]);
      L := Round(Y + V[2]);
      if IsInRange(K, 0, FMapWidth - 1) and IsInRange(L, 0, FMapHeight - 1) then
        if not APattern.GetMaskValue(J - Y + (APattern.Height - 1) div 2, I - X + (APattern.Width - 1) div 2) then
          FTownMask[K, L] := True;
    end;
end;

procedure TXGlobalMapGenerator.FillForestMap(X, Y: Integer; APattern: TXPattern; Angle: Single);
var
  I, J, K, L: Integer;
  V: TAffineVector;
begin
  for I := X - (APattern.Width - 1) div 2 to X + (APattern.Width - 1) div 2 do
    for J := Y - (APattern.Height - 1) div 2 to Y + (APattern.Height - 1) div 2 do
    begin
      SetVector(V, I - X, 0, J - Y);
      RotateVectorAroundY(V, 2 * Pi - Angle);
      K := Round(X + V[0]);
      L := Round(Y + V[2]);
      if IsInRange(K, 0, FMapWidth - 1) and IsInRange(L, 0, FMapHeight - 1) then
        if not APattern.GetMaskValue(J - Y + (APattern.Height - 1) div 2, I - X + (APattern.Width - 1) div 2) then
          FRoadMask[K, L] := True;
    end;
end;

function TXGlobalMapGenerator.CheckNoIntersect(X, Y: Integer; APattern: TXPattern; Angle: Single): Boolean;
var
  I, J, K, L: Integer;
  V: TAffineVector;
begin
  for I := X - (APattern.Width - 1) div 2 to X + (APattern.Width - 1) div 2 do
    for J := Y - (APattern.Height - 1) div 2 to Y + (APattern.Height - 1) div 2 do
    begin
      SetVector(V, I - X, 0, J - Y);
      RotateVectorAroundY(V, Angle);
      K := Round(X + V[0]);
      L := Round(Y + V[2]);
      if IsInRange(K, 0, FMapWidth - 1) and IsInRange(L, 0, FMapHeight - 1) then
      begin
        if not APattern.GetMaskValue(L - Y + (APattern.Height - 1) div 2, K - X + (APattern.Width - 1) div 2) then
          if FTownMask[K, L] then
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
  Result := True;
end;

function TXGlobalMapGenerator.GetIntersectPercent(X, Y: Integer; APattern: TXPattern; Angle: Single): Single;
var
  I, J, K, L, Count: Integer;
  V: TAffineVector;
begin
  Count := 0;
  Result := 0;
  for I := X - (APattern.Width - 1) div 2 to X + (APattern.Width - 1) div 2 do
    for J := Y - (APattern.Height - 1) div 2 to Y + (APattern.Height - 1) div 2 do
    begin
      SetVector(V, I - X, 0, J - Y);
      RotateVectorAroundY(V, 2 * Pi - Angle);
      K := Round(X + V[0]);
      L := Round(Y + V[2]);
      if IsInRange(K, 0, FMapWidth - 1) and IsInRange(L, 0, FMapHeight - 1) then
        if not APattern.GetMaskValue(J - Y + (APattern.Height - 1) div 2, I - X + (APattern.Width - 1) div 2) then
        begin
          Inc(Count);
          if FTownMask[K, L] then
            Result := Result + 1;
        end;
    end;
  Result := Result / Count * 100;
end;

function TXGlobalMapGenerator.TryPatternStand(APlayer: TXPlayer; APattern: TXPattern; ADecal: TXDecal; X, Z, Angle: Single): Boolean;
var
  Decal: TXDecal;
begin
  if CheckNoIntersect(Floor(X) + FMapWidth div 2, Floor(Z) + FMapHeight div 2, APattern, Angle) then
  begin
    APattern.Stand(APlayer, X, Z, Angle, False);
    if ADecal <> nil then
    begin
      Decal := TXProject(FProject).Resource.DecalManager.AddNewDecal(ADecal.Name);
      Decal.Position.AsAffineVector := AffineVectorMake(X, 0, Z);
      Decal.TexRollAngle := -RadToDeg(Angle);
    end;
    FillPatternMap(Floor(X) + FMapWidth div 2, Floor(Z) + FMapHeight div 2, APattern, Angle);
    Result := True;
  end
  else
    Result := False;
end;

function TXGlobalMapGenerator.TryForestPatternStand(APlayer: TXPlayer; APattern: TXPattern; ADecal: TXDecal; X, Z, Angle, Percent: Single): Boolean;
var
  Decal: TXDecal;
begin
  if GetIntersectPercent(Floor(X) + FMapWidth div 2, Floor(Z) + FMapHeight div 2, APattern, Angle) <= Percent then
  begin
    APattern.Stand(APlayer, X, Z, Angle, False);
    if ADecal <> nil then
    begin
      Decal := TXProject(FProject).Resource.DecalManager.AddNewDecal(ADecal.Name);
      Decal.Position.AsAffineVector := AffineVectorMake(X, 0, Z);
      Decal.TexRollAngle := -RadToDeg(Angle);
    end;
    FillPatternMap(Floor(X) + FMapWidth div 2, Floor(Z) + FMapHeight div 2, APattern, Angle);
    FillForestMap(Floor(X) + FMapWidth div 2, Floor(Z) + FMapHeight div 2, APattern, Angle);
    Result := True;
  end
  else
    Result := False;
end;

function TXGlobalMapGenerator.PutTown(ATown, AParent: TXTown; APlayer: TXPlayer; AStand: Boolean): Boolean;
var
  Pattern: TXPattern;
  Decal: TXDecal;
  Angle, Height, Factor: Single;
  I, J, Radius, MX, MY, X0, Y0, ObjCount: Integer;
  CanPut: Boolean;
  DecalSet: TXDecalSet;
  NewDecal: TXDecal;
  V1, V2, Pos, Offset: TAffineVector;
  Node: TXTrackNode;
  Patterns: TXGlobalPatternList;
  PatternOfMap: TXGlobalPattern;
  K, L, Pass, Passes: Integer;
begin
  Result := False;
  CanPut := True;
  if AParent <> nil then
  begin
    DecalSet := DecalSetManager.DecalSetList.DecalSetByName[FVillageRoadName];
    if DecalSet <> nil then
    begin
      Node := nil;
      for I := 0 to FTownTrackNodes.Count - 1 do
        if VectorDistance(FTownTrackNodes.TrackNode[I].Position, AParent.Position) < 1E-6 then
        begin
          Node := FTownTrackNodes.TrackNode[I];
          Break;
        end;
      if Node <> nil then
      begin
        V1 := VectorSubtract(ATown.Position, Node.Position);
        for I := 0 to Node.Neighbours.Count - 1 do
        begin
          V2 := VectorSubtract(TXTrackNode(Node.Neighbours.Items[I]).Position, Node.Position);
          if Abs(GetAngleBetweenVectors(V1, V2)) < DecalSet.MaxConnectAngle then
          begin
            CanPut := False;
            Break;
          end;
        end;
      end;
    end;
  end;
  if CanPut and (ATown.TownType <> nil) then
  begin
    Patterns := ATown.TownType.GlobalPatterns;
    PatternOfMap := Patterns.PatternOfMap[Random(Patterns.Count)];
    Pattern := nil;
    if PatternOfMap <> nil then
    begin
      Pattern := PatternOfMap.Pattern;
      Decal := PatternOfMap.Decal;
    end;
    if Pattern <> nil then
    begin
      Pos := ATown.Position;
      Offset := NullVector;
      Pos := AffineVectorMake(Floor(Pos[0]) + 0.5, Pos[1], Floor(Pos[2]) + 0.5);
      if Pattern.Width mod 2 = 1 then
        Offset[0] := -0.49;
      if Pattern.Height mod 2 = 1 then
        Offset[2] := -0.49;
      ATown.Position := Pos;
      Angle := Random(4) * (Pi / 2);
      RotateVectorAroundY(Offset, -Angle);
      ATown.Position := VectorAdd(Pos, Offset);
      ObjCount := APlayer.CountOfGameObject;
      if (AParent <> nil) and AStand then
        Result := TryPatternStand(APlayer, Pattern, Decal, ATown.Position[0], ATown.Position[2], Angle)
      else
      begin
        Pattern.Stand(APlayer, ATown.Position[0], ATown.Position[2], Angle, False);
        FillPatternMap(Floor(ATown.Position[0]) + FMapWidth div 2, Floor(ATown.Position[2]) + FMapHeight div 2,
          Pattern, Angle);
        if PatternOfMap.Decal <> nil then
        begin
          NewDecal := TXProject(FProject).Resource.DecalManager.AddNewDecal(PatternOfMap.Decal.Name);
          NewDecal.Position.AsAffineVector := ATown.Position;
          NewDecal.TexRollAngle := -RadToDeg(Angle);
        end;
        Result := True;
      end;
      for I := APlayer.CountOfGameObject - 1 downto ObjCount do
        if APlayer.GameObject[I].PlayableObject then
        begin
          ATown.CustomName := APlayer.GameObject[I].CustomName;
          Break;
        end;
    end;
  end;
  if Result then
  begin
    X0 := Floor(FMapWidth div 2 + ATown.Position[0]);
    Y0 := Floor(FMapHeight div 2 + ATown.Position[2]);
    Height := 3.4E38;
    Radius := Round(ATown.TownType.Size);
    for I := X0 - (Pattern.Width - 1) div 2 to X0 + (Pattern.Width - 1) div 2 do
      for J := Y0 - (Pattern.Height - 1) div 2 to Y0 + (Pattern.Height - 1) div 2 do
      begin
        SetVector(V1, I - X0, 0, J - Y0);
        RotateVectorAroundY(V1, 2 * Pi - Angle);
        K := Round(X0 + V1[0]);
        L := Round(Y0 + V1[2]);
        if IsInRange(K, 1, FMapWidth - 1) and IsInRange(L, 1, FMapHeight - 1) then
        begin
          MX := I - X0 + (Pattern.Width - 1) div 2;
          MY := J - Y0 + (Pattern.Height - 1) div 2;
          if not Pattern.GetMaskValue(MY, MX) or
            not Pattern.GetMaskValue(MY - 1, MX) or
            not Pattern.GetMaskValue(MY + 1, MX) or
            not Pattern.GetMaskValue(MY, MX - 1) or
            not Pattern.GetMaskValue(MY - 1, MX - 1) or
            not Pattern.GetMaskValue(MY + 1, MX - 1) or
            not Pattern.GetMaskValue(MY, MX + 1) or
            not Pattern.GetMaskValue(MY - 1, MX + 1) or
            not Pattern.GetMaskValue(MY + 1, MX + 1) then
            if FHeightMap[K, L] < Height then
              Height := FHeightMap[K, L];
        end;
      end;
    if IsInRange(FMapWidth div 2 + ATown.Position[0], 0, FMapWidth) and
      IsInRange(FMapHeight div 2 + ATown.Position[2], 0, FMapHeight) then
      Height := FHeightMap[Round(FMapWidth div 2 + ATown.Position[0]), Round(FMapHeight div 2 + ATown.Position[2])]
    else
      Height := 0;
    for I := X0 - (Pattern.Width - 1) div 2 to X0 + (Pattern.Width - 1) div 2 do
      for J := Y0 - (Pattern.Height - 1) div 2 to Y0 + (Pattern.Height - 1) div 2 do
      begin
        SetVector(V1, I - X0, 0, J - Y0);
        RotateVectorAroundY(V1, 2 * Pi - Angle);
        K := Round(X0 + V1[0]);
        L := Round(Y0 + V1[2]);
        if IsInRange(K, 1, FMapWidth - 1) and IsInRange(L, 1, FMapHeight - 1) then
        begin
          MX := I - X0 + (Pattern.Width - 1) div 2;
          MY := J - Y0 + (Pattern.Height - 1) div 2;
          if not Pattern.GetMaskValue(MY, MX) or
            not Pattern.GetMaskValue(MY - 1, MX) or
            not Pattern.GetMaskValue(MY + 1, MX) or
            not Pattern.GetMaskValue(MY, MX - 1) or
            not Pattern.GetMaskValue(MY - 1, MX - 1) or
            not Pattern.GetMaskValue(MY + 1, MX - 1) or
            not Pattern.GetMaskValue(MY, MX + 1) or
            not Pattern.GetMaskValue(MY - 1, MX + 1) or
            not Pattern.GetMaskValue(MY + 1, MX + 1) then
            FHeightMap[K, L] := Height;
        end;
      end;
    Passes := Round(FTownSmoothPasses * ATown.TownType.Size);
    Radius := Round(ATown.TownType.Size * FTownSmoothRadiusFactor);
    Factor := FTownSmoothFactor;
    for Pass := 0 to Passes - 1 do
      for I := X0 - Radius to X0 + Radius do
        for J := Y0 - Radius to Y0 + Radius do
        begin
          SetVector(V1, I - X0, 0, J - Y0);
          RotateVectorAroundY(V1, 2 * Pi - Angle);
          K := Round(X0 + V1[0]);
          L := Round(Y0 + V1[2]);
          if IsInRange(K, 1, FMapWidth - 1) and IsInRange(L, 1, FMapHeight - 1) then
            FHeightMap[K, L] := (1 - Factor) * FHeightMap[K, L] + Factor * FHeightMap[K - 1, L] / 4 +
              Factor * FHeightMap[K + 1, L] / 4 + Factor * FHeightMap[K, L - 1] / 4 +
              Factor * FHeightMap[K, L + 1] / 4;
        end;
  end;
end;

procedure TXGlobalMapGenerator.AddTowns;
var
  APlayer: TXPlayer;
  I, J, K: Integer;
  Town, NewTown: TXTown;
begin
  TLog('Adding towns...');
  for I := 0 to FFractions.Count - 1 do
    for J := FFractions.Fraction[I].Towns.Count - 1 downto 0 do
    begin
      Town := FFractions.Fraction[I].Towns.Town[J];
      if Town.TownType <> nil then
      begin
        APlayer := TXProject(FProject).Players.PlayerByName[FFractions.Fraction[I].PlayerName];
        if APlayer <> nil then
        begin
          PutTown(FFractions.Fraction[I].Towns.Town[J], nil, APlayer, False);
          FAllTowns.Add(FFractions.Fraction[I].Towns.Town[J]);
          for K := 0 to Town.CustomVillages.Count - 1 do
          begin
            PutTown(Town.CustomVillages.Town[K], FFractions.Fraction[I].Towns.Town[J], APlayer, False);
            NewTown := FAllTowns.AddTown(Town.CustomVillages.Town[K].TownType);
            NewTown.AddRoad := Town.CustomVillages.Town[K].AddRoad;
            NewTown.Position := Town.CustomVillages.Town[K].Position;
            NewTown.CustomName := Town.CustomVillages.Town[K].CustomName;
            NewTown.RootTown := FFractions.Fraction[I].Towns.Town[J];
            NewTown.PlayerName := Town.PlayerName;
            NewTown.Parent := FFractions.Fraction[I].Towns.Town[J];
            NewTown.AddedChilds := True;
          end;
          for K := 0 to Town.CustomCastles.Count - 1 do
          begin
            PutTown(Town.CustomCastles.Town[K], FFractions.Fraction[I].Towns.Town[J], APlayer, False);
            NewTown := FAllTowns.AddTown(Town.CustomCastles.Town[K].TownType);
            NewTown.AddRoad := Town.CustomCastles.Town[K].AddRoad;
            NewTown.Position := Town.CustomCastles.Town[K].Position;
            NewTown.CustomName := Town.CustomCastles.Town[K].CustomName;
            NewTown.RootTown := FFractions.Fraction[I].Towns.Town[J];
            NewTown.PlayerName := Town.PlayerName;
            NewTown.Parent := FFractions.Fraction[I].Towns.Town[J];
            NewTown.AddedChilds := True;
          end;
          if (Town.CustomVillages.Count > 0) or (Town.CustomCastles.Count > 0) then
            Town.AddedChilds := True;
        end;
      end;
    end;
end;

procedure TXGlobalMapGenerator.AddVillages;
var
  I, J, Tries: Integer;
  Bad, Found: Boolean;
  APlayer: TXPlayer;
  V, Pos: TAffineVector;
  Town, NewTown: TXTown;
  K, L: Integer;
begin
  APlayer := nil;
  Found := False;
  for I := FAllTowns.Count - 1 downto 0 do
    if not FAllTowns.Town[I].AddedChilds then
    begin
      Found := True;
      Break;
    end;
  while Found do
  begin
    Found := False;
    for I := FAllTowns.Count - 1 downto 0 do
    begin
      Town := FAllTowns.Town[I];
      if not Town.AddedChilds then
      begin
        if (APlayer = nil) or (APlayer.Name <> FAllTowns.Town[I].PlayerName) then
          APlayer := TXProject(FProject).Players.PlayerByName[FAllTowns.Town[I].PlayerName];
        for J := 0 to Town.TownType.Childs.Count - 1 do
          if Town.TownType.Childs.TownChild[J].TownType <> nil then
          begin
            K := Round((Town.TownType.Childs.TownChild[J].MaxCount -
              Town.TownType.Childs.TownChild[J].MinCount) * Random) + Town.TownType.Childs.TownChild[J].MinCount;
            for K := 0 to K - 1 do
            begin
              Tries := 0;
              while Tries <= FTownFailCount do
              begin
                V := XVector;
                ScaleVector(V, Random * (Town.TownType.ChildRadius - Town.TownType.Size) + Town.TownType.Size);
                RotateVectorAroundY(V, Random * 2 * Pi);
                Pos := VectorAdd(Town.Position, V);
                Bad := False;
                for L := 0 to FAllTowns.Count - 1 do
                  if Sqr(Town.TownType.Childs.TownChild[J].TownType.Size + FAllTowns.Town[L].TownType.Size) >
                    VectorDistance2(Pos, FAllTowns.Town[L].Position) then
                  begin
                    Bad := True;
                    Break;
                  end;
                if not Bad then
                begin
                  NewTown := FAllTowns.Town[I].Childs.AddTown(Town.TownType.Childs.TownChild[J].TownType);
                  NewTown.Position := Pos;
                  NewTown.PlayerName := APlayer.Name;
                  NewTown.Parent := FAllTowns.Town[I];
                  if FAllTowns.Town[I].RootTown = nil then
                    NewTown.RootTown := FAllTowns.Town[I]
                  else
                    NewTown.RootTown := FAllTowns.Town[I].RootTown;
                  FAllTowns.Add(NewTown);
                  if PutTown(NewTown, FAllTowns.Town[I], APlayer, True) then
                    Break;
                  FAllTowns.Delete(FAllTowns.Count - 1);
                  with FAllTowns.Town[I].Childs do
                    DeleteAndFree(Count - 1);
                end;
                Inc(Tries);
              end;
            end;
          end;
        Town.AddedChilds := True;
        Found := True;
      end;
    end;
  end;
end;

procedure TXGlobalMapGenerator.CreateTownTrackNodes;
var
  I, J: Integer;
  Town: TXTown;
  Node: TXTrackNode;
begin
  for I := 0 to FFractions.Count - 1 do
    for J := FFractions.Fraction[I].Towns.Count - 1 downto 0 do
    begin
      Town := FFractions.Fraction[I].Towns.Town[J];
      if Town.TownType.MakeRoad then
      begin
        Node := FTownTrackNodes.AddTrackNode;
        Node.Position := Town.Position;
        Node.Name := Town.Name;
      end;
    end;
  BuildTownConnections;
end;

procedure TXGlobalMapGenerator.AddGlobalCover;
var
  NewDecal, Decal: TXDecal;
  I, J, K, L, M, Index: Integer;
  Pattern: TXPattern;
  R, DX, DZ: Single;
  V: TAffineVector;
  Tile: TXGlobalTile;
begin
  TLog('Adding patterns...');
  for I := 0 to FMapWidth - 1 do
    for J := 0 to FMapHeight - 1 do
      for K := 0 to FGlobalCover.Count - 1 do
      begin
        Tile := FGlobalCover.GlobalTile[K];
        if FTileMap[I, J] = Tile.TileIndex then
          for L := 0 to Tile.AngleRangeList.Count - 1 do
            if IsInRange(FDepthMap[I, J], Tile.AngleRangeList.AngleRange[L].MinAngle, Tile.AngleRangeList.AngleRange[L].MaxAngle) then
              for M := 0 to Tile.AngleRangeList.AngleRange[L].GlobalPatternList.Count - 1 do
              begin
                Index := Random(Tile.AngleRangeList.AngleRange[L].GlobalPatternList.Count);
                R := Random;
                if Tile.AngleRangeList.AngleRange[L].GlobalPatternList.PatternOfMap[Index].Frequency > R then
                begin
                  Pattern := Tile.AngleRangeList.AngleRange[L].GlobalPatternList.PatternOfMap[Index].Pattern;
                  Decal := Tile.AngleRangeList.AngleRange[L].GlobalPatternList.PatternOfMap[Index].Decal;
                  if Pattern <> nil then
                  begin
                    DX := Random;
                    DZ := Random;
                    if FNoIntersect then
                    begin
                      if TryPatternStand(FForestPlayer, Pattern, Decal, I - FMapWidth div 2 + DX,
                        J - FMapHeight div 2 + DZ, Random(4) * (Pi / 2)) then
                    end
                    else
                    begin
                      R := Random(4) * (Pi / 2);
                      V := AffineVectorMake(I - FMapWidth div 2 + DX, 0, J - FMapHeight div 2 + DZ);
                      Pattern.Stand(FForestPlayer, V[0], V[2], R, False);
                      if Decal <> nil then
                      begin
                        NewDecal := TXProject(FProject).Resource.DecalManager.AddNewDecal(Decal.Name);
                        NewDecal.Position.AsAffineVector := V;
                        NewDecal.TexRollAngle := -RadToDeg(R);
                      end;
                    end;
                  end;
                end;
              end;
      end;
end;

procedure TXGlobalMapGenerator.AddWater;
var
  X1, Y1, X2, Y2, StepX, StepY: Single;
  I, J, K, L: Integer;
  Found: Boolean;
  WaterField: TXWaterField;
begin
  StepX := FMapWidth / FWaterBlocks;
  StepY := FMapHeight / FWaterBlocks;
  for I := 0 to FWaterBlocks - 1 do
    for J := 0 to FWaterBlocks - 1 do
    begin
      X1 := I * StepX;
      Y1 := J * StepY;
      X2 := X1 + StepX;
      Y2 := Y1 + StepY;
      Found := False;
      for K := Floor(X1) to Math.Ceil(X2) do
        for L := Floor(Y1) to Math.Ceil(Y2) do
          if FWaterMask[K, L] then
          begin
            Found := True;
            Break;
          end;
      if Found then
      begin
        X1 := X1 - FMapWidth div 2;
        Y1 := Y1 - FMapHeight div 2;
        X2 := X2 - FMapWidth div 2;
        Y2 := Y2 - FMapHeight div 2;
        WaterField := TXProject(FProject).Map.WaterFields.AddWaterField;
        WaterField.SetRectangle(X1, Y1, X2, Y2);
        WaterField.OffsetY := FWaterOffset;
        FWaterMinY := WaterField.AbsoluteY;
        FWaterMaxY := FWaterMinY;
        FWaterMinY := FWaterMinY - WaterField.WaterManager.Shader.WaveAmp;
        FWaterMaxY := FWaterMaxY + WaterField.WaterManager.Shader.WaveAmp;
      end;
    end;
end;

procedure TXGlobalMapGenerator.AddWaterCollision;
var
  I, J, K, L: Integer;
begin
  for I := 0 to FMapWidth - 1 do
    for J := 0 to FMapHeight - 1 do
    begin
      if (FHeightMap[I, J] < FWaterMinY) or (FHeightMap[I + 1, J] < FWaterMinY) or
        (FHeightMap[I + 1, J + 1] < FWaterMinY) or (FHeightMap[I, J + 1] < FWaterMinY) then
        for K := 0 to 1 do
          for L := 0 to 1 do
            TXProject(FProject).Map.World.Cells[J * 2 + L, I * 2 + K].Tag := FWaterCollisionTag;
      if FIndexMap[I, J] > -1 then
        for K := 0 to 1 do
          for L := 0 to 1 do
            TXProject(FProject).Map.World.Cells[J * 2 + L, I * 2 + K].Tag := FWaterCollisionTag;
    end;
end;

procedure TXGlobalMapGenerator.ClearBridgesCollision;
var
  MinX, MaxX, MinZ, MaxZ: Single;
  I, J, K: Integer;
  World: TXWorld;
  Offset: TAffineVector;
  Box: THmgBoundingBox;
  P, Q: array[0..3] of TAffineVector;
begin
  for I := FBridgePlayer.CountOfGameObject - 1 downto 0 do
  begin
    Box := FBridgePlayer.GameObject[I].BoundingBoxUnscaled;
    for J := 0 to 7 do
      Box[J] := VectorTransform(Box[J], FBridgePlayer.GameObject[I].AbsoluteMatrix);
    Offset := AffineVectorMake(VectorSubtract(Box[1], Box[0]));
    P[0] := VectorAdd(AffineVectorMake(Box[1]), Offset);
    P[1] := VectorSubtract(AffineVectorMake(Box[0]), Offset);
    P[2] := VectorSubtract(AffineVectorMake(Box[4]), Offset);
    P[3] := VectorAdd(AffineVectorMake(Box[5]), Offset);
    MinX := 3.4E38;
    MaxX := -3.4E38;
    MinZ := 3.4E38;
    MaxZ := -3.4E38;
    for J := 0 to 3 do
    begin
      if P[J][0] < MinX then
        MinX := P[J][0];
      if P[J][0] > MaxX then
        MaxX := P[J][0];
      if P[J][2] < MinZ then
        MinZ := P[J][2];
      if P[J][2] > MaxZ then
        MaxZ := P[J][2];
    end;
    World := TXProject(FProject).Map.World;
    for J := Floor(2 * MinX) to Floor(2 * MaxX) do
      for K := Floor(2 * MinZ) to Floor(2 * MaxZ) do
      begin
        Q[0] := AffineVectorMake(J / 2, 0, K / 2);
        Q[1] := AffineVectorMake((J + 1) / 2, 0, K / 2);
        Q[2] := AffineVectorMake((J + 1) / 2, 0, (K + 1) / 2);
        Q[3] := AffineVectorMake(J / 2, 0, (K + 1) / 2);
        if QuadrangleRectangleIntersect(P[0], P[1], P[2], P[3], J / 2, (J + 1) / 2, K / 2, (K + 1) / 2) then
          World.Cells[FMapHeight + K, FMapWidth + J].Tag := 1;
      end;
  end;
end;

procedure TXGlobalMapGenerator.ReCalculateWaterMap;
var
  I, J: Integer;
  WaterY: Single;
begin
  if TXProject(FProject).Map.WaterFields.WaterFieldCount > 0 then
  begin
    WaterY := TXProject(FProject).Map.WaterFields.ByIndex[0].AbsoluteY;
    for I := 1 to FMapWidth - 2 do
      for J := 1 to FMapHeight - 2 do
        FWaterMask[I, J] := (FHeightMap[I, J] < WaterY) or (FHeightMap[I + 1, J] < WaterY) or
          (FHeightMap[I + 1, J + 1] < WaterY) or (FHeightMap[I, J + 1] < WaterY);
  end;
end;

procedure TXGlobalMapGenerator.AddBridges;
var
  Angle: Single;
  PatternName, DecalName: string;
  Size: Single;
  I, Color, Index: Integer;
  DecalSet: TXDecalSet;
  Pos: TAffineVector;
  Subset: TXRiverDecalSubset;
  Pattern: TXPattern;
  Decal: TXDecal;
begin
  for I := 0 to FBridgeInfoList.Count - 1 do
  begin
    Pos := FBridgeInfoList.BridgeInfo[I].Position;
    Color := Round(Pos[1]);
    Pos[1] := 0;
    if TXProject(FProject).Resource.DecalSetManager.RiverDecalSetList.Count > 0 then
      Subset := TXProject(FProject).Resource.DecalSetManager.RiverDecalSetList.RiverDecalSet[0].RiverDecalSubSetByRiverColor[Color]
    else
      Subset := nil;
    if Subset <> nil then
    begin
      Index := FBridgeInfoList.BridgeInfo[I].BridgeIndex;
      if Index < Subset.Bridges.Count then
      begin
        PatternName := Subset.Bridges.BridgePatternFreq[Index].PatternName;
        Size := Subset.Bridges.BridgePatternFreq[Index].Size;
      end;
    end;
    Pattern := TXProject(FProject).Resource.PatternCollection.PatternByName[PatternName];
    if Pattern <> nil then
    begin
      Angle := GetAngleBetweenVectors(XVector, FBridgeInfoList.BridgeInfo[I].Direction);
      Angle := DegToRad(Angle);
      Pattern.Stand(FBridgePlayer, Pos[0], Pos[2], Angle, False);
      DecalSet := DecalSetManager.DecalSetList.DecalSetByName[FTownRoadName];
      DecalName := DecalSet.EndDecalInfo.Name;
      if FBridgeInfoList.BridgeInfo[I].NeedDecal then
      begin
        Decal := TXProject(FProject).DecalManager.AddNewDecal(DecalName);
        if Decal <> nil then
        begin
          Decal.ScaleFactor := AffineVectorMake(DecalSet.Scale, DecalSet.Scale, 0);
          Decal.Position.AsAffineVector := VectorAdd(Pos, VectorScale(FBridgeInfoList.BridgeInfo[I].Direction, Size / 2));
          Decal.TexRollAngle := -90 - RadToDeg(Angle);
        end;
        Decal := TXProject(FProject).DecalManager.AddNewDecal(DecalName);
        if Decal <> nil then
        begin
          Decal.ScaleFactor := AffineVectorMake(DecalSet.Scale, DecalSet.Scale, 0);
          Decal.Position.AsAffineVector := VectorAdd(Pos, VectorScale(FBridgeInfoList.BridgeInfo[I].Direction, -Size / 2));
          Decal.TexRollAngle := 90 - RadToDeg(Angle);
        end;
      end;
    end;
  end;
end;

procedure TXGlobalMapGenerator.PrepareRiversTexture;
var
  PrevX, PrevY, NextX, FollowingY, X, Y, BestX, BestY, Size, MaxSize: Integer;
  MinDist: Single;
  Found, Finished, PointFinished, Stepped: Boolean;
  Source: TBitmap;
  Dist: Single;
  I, J, FreeCells: Integer;
  Dest: TBitmap;
begin
  TLog('Preparing rivers...');
  Source := TBitmap.Create;
  Dest := TBitmap.Create;
  if FileStreamExists(FUnpreparedRiversFileName) then
  begin
    Source.LoadFromFile(FUnpreparedRiversFileName);
    Dest.Width := Source.Width;
    Dest.Height := Source.Height;
    for I := 0 to Source.Width - 1 do
      for J := 0 to Source.Height - 1 do
        Dest.Canvas.Pixels[I, J] := Source.Canvas.Pixels[I, J];
    Found := True;
    while Found do
    begin
      Found := False;
      for I := 1 to Dest.Width - 2 do
        for J := 1 to Dest.Height - 2 do
          if (Dest.Canvas.Pixels[I, J] = FRiverColor) and not Found and IsSinglePixel(I, J, Dest) then
          begin
            Dest.Canvas.Pixels[I, J] := FRiverColors.RiverColorByWidth[1].Color;
            Found := True;
            X := I;
            Y := J;
          end;
      if not Found then
      begin
        Found := FindUnrecognizedRivers(Dest, X, Y);
        if Found then
          Dest.Canvas.Pixels[X, Y] := FRiverColors.RiverColorByWidth[1].Color;
      end;
      if not Found then
        Break;
      Finished := False;
      PrevX := 0;
      PrevY := 0;
      NextX := 0;
      FollowingY := 0;
      while not Finished do
      begin
        Finished := True;
        MaxSize := 0;
        BestX := -1;
        BestY := -1;
        PointFinished := False;
        MinDist := 3.4E38;
        Stepped := False;
        if Abs(PrevX) + Abs(PrevY) > 0 then
          for I := -1 to 1 do
            for J := -1 to 1 do
              if (Sqr(I) + Sqr(J) > 0) and (Dest.Canvas.Pixels[X + I, Y + J] = FRiverColor) and not Stepped and
                (Abs(I - PrevX) + Abs(J - PrevY) < 2) and (CheckedPointsCount(X + I, Y + J, Dest) > 1) then
              begin
                Dest.Canvas.Pixels[X + I, Y + J] := Dest.Canvas.Pixels[X, Y];
                Stepped := True;
              end;
        if not Stepped then
          for I := -1 to 1 do
            for J := -1 to 1 do
              if (Sqr(I) + Sqr(J) > 0) and (Dest.Canvas.Pixels[X + I, Y + J] = FRiverColor) then
              begin
                Size := GetPointSize(X + I, Y + J, Dest, Dist, PointFinished);
                FreeCells := EmptyPointsCount(X + I, Y + J, Dest);
                if (Size <= 3) or (Size = 3) and (FreeCells < 2) or (FreeCells < 1) then
                  if not PointFinished and (Size > MaxSize) then
                  begin
                    if Abs(I - PrevX) + Abs(J - PrevY) < 3 then
                    begin
                      BestX := X + I;
                      BestY := Y + J;
                      NextX := I;
                      FollowingY := J;
                      MinDist := Dist;
                      MaxSize := Size;
                      Finished := False;
                    end;
                  end
                  else if (Size = MaxSize) and (Dist < MinDist) and (Abs(I - PrevX) + Abs(J - PrevY) < 3) then
                  begin
                    MinDist := Dist;
                    BestX := X + I;
                    BestY := Y + J;
                    NextX := I;
                    FollowingY := J;
                    MaxSize := Size;
                    Finished := False;
                  end;
              end;
        if (MaxSize = 0) or Stepped then
          Finished := True
        else
        begin
          Dest.Canvas.Pixels[BestX, BestY] := FRiverColors.RiverColorByWidth[MaxSize].Color;
          X := BestX;
          Y := BestY;
          PrevX := NextX;
          PrevY := FollowingY;
        end;
      end;
    end;
    Dest.SaveToFile(FRiverMapFileName);
  end;
  Source.Destroy;
  Dest.Destroy;
  TLog('Preparing rivers finished...');
end;

function TXGlobalMapGenerator.IsSinglePixel(X, Y: Integer; ABitmap: TBitmap): Boolean;
var
  Count, I, J: Integer;
begin
  Count := 0;
  Result := False;
  with TXProject(FProject).GlobalMapGen do
  begin
    if ABitmap.Canvas.Pixels[X, Y] = FRiverColor then
      for I := -1 to 1 do
        for J := -1 to 1 do
          if Sqr(I) + Sqr(J) > 0 then
          begin
            if ABitmap.Canvas.Pixels[X + I, Y + J] = FRiverColor then
              Inc(Count);
            if (ABitmap.Canvas.Pixels[X + I, Y + J] <> FRiverColor) and
              (ABitmap.Canvas.Pixels[X + I, Y + J] <> FBgColor) then
              Exit;
          end;
    Result := Count = 1;
  end;
end;

function TXGlobalMapGenerator.GetRiverPixelCount(X, Y: Integer): Integer;
var
  Color, I, J, K: Integer;
begin
  Result := 0;
  if (X > -1) and (X < FBitMap.Width) and (Y > -1) and (Y < FBitMap.Height) then
    for I := -1 to 1 do
      for J := -1 to 1 do
        if (I <> 0) or (J <> 0) then
        begin
          Color := FBitMap.Canvas.Pixels[X + I, Y + J];
          for K := 0 to FRiverColors.Count - 1 do
            if FRiverColors.RiverColor[K].Color = Color then
            begin
              Inc(Result);
              Break;
            end;
        end;
end;

function TXGlobalMapGenerator.GetPointSize(X, Y: Integer; ABitmap: TBitmap; var Dist: Single; var Finished: Boolean): Integer;
var
  I, J, K, L, MinX, MaxX, MinY, MaxY, Size, Count: Integer;
  Found, Filled: Boolean;
  MinDist: Single;
begin
  Result := 0;
  Finished := False;
  if ABitmap.Canvas.Pixels[X, Y] = FRiverColor then
  begin
    Found := True;
    Size := 1;
    MinDist := 0;
    while Found do
    begin
      Found := False;
      Dist := MinDist;
      MinDist := 3.4E38;
      for I := -Size + 1 to 0 do
        for J := -Size + 1 to 0 do
        begin
          Filled := True;
          for K := 0 to Size - 1 do
            for L := 0 to Size - 1 do
              if ABitmap.Canvas.Pixels[X + I + K, Y + J + L] <> FRiverColor then
                Filled := False;
          if Filled then
          begin
            if Sqrt(Sqr(I + (Size - 1) / 2) + Sqr(J + (Size - 1) / 2)) < MinDist then
              MinDist := Sqrt(Sqr(I + (Size - 1) / 2) + Sqr(J + (Size - 1) / 2));
            Found := True;
          end;
        end;
      if Found then
        Inc(Size);
    end;
    Count := 0;
    MinX := MaxInt;
    MinY := MaxInt;
    MaxX := -MaxInt;
    MaxY := -MaxInt;
    for I := -1 to 1 do
      for J := -1 to 1 do
        if Sqr(I) + Sqr(J) > 0 then
          if (ABitmap.Canvas.Pixels[X + I, Y + J] <> FRiverColor) and
            (ABitmap.Canvas.Pixels[X + I, Y + J] <> FBgColor) then
          begin
            if I > MaxX then
              MaxX := I;
            if J > MaxY then
              MaxY := J;
            if I < MinX then
              MinX := I;
            if J < MinY then
              MinY := J;
            Inc(Count);
          end;
    if Count >= 3 then
      Finished := True;
    if (Abs(MaxX - MinX) = 2) or (Abs(MaxY - MinY) = 2) then
      Finished := True;
    Result := Size - 1;
  end;
end;

function TXGlobalMapGenerator.EmptyPointsCount(X, Y: Integer; ABitmap: TBitmap): Integer;
var
  I, J: Integer;
begin
  Result := 0;
  for I := -1 to 1 do
    for J := -1 to 1 do
      if (Sqr(I) + Sqr(J) > 0) and (ABitmap.Canvas.Pixels[X + I, Y + J] = FBgColor) then
        Inc(Result);
end;

function TXGlobalMapGenerator.CheckedPointsCount(X, Y: Integer; ABitmap: TBitmap): Integer;
var
  I, J, Color: Integer;
begin
  Result := 0;
  for I := -1 to 1 do
    for J := -1 to 1 do
      if Sqr(I) + Sqr(J) > 0 then
      begin
        Color := ABitmap.Canvas.Pixels[X + I, Y + J];
        if (Color <> FBgColor) and (Color <> FRiverColor) and (Color <> FUnrecognizedColor) then
          Inc(Result);
      end;
end;

function TXGlobalMapGenerator.IsRiverPixel(X, Y: Integer): Boolean;
var
  I, Color: Integer;
begin
  Color := FBitMap.Canvas.Pixels[X, Y];
  if Color = FBgColor then
  begin
    Result := False;
    Exit;
  end;
  for I := 0 to FRiverColors.Count - 1 do
    if Color = FRiverColors.RiverColor[I].Color then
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
    if IsRiverPixel(X - 1, Y) and (IsRiverPixel(X - 1, Y - 1) or IsRiverPixel(X - 1, Y + 1)) or
      IsRiverPixel(X + 1, Y) and (IsRiverPixel(X + 1, Y - 1) or IsRiverPixel(X + 1, Y + 1)) or
      IsRiverPixel(X, Y - 1) and (IsRiverPixel(X - 1, Y - 1) or IsRiverPixel(X + 1, Y - 1)) or
      IsRiverPixel(X, Y + 1) and (IsRiverPixel(X - 1, Y + 1) or IsRiverPixel(X + 1, Y + 1)) then
      Result := True;
end;

function TXGlobalMapGenerator.IsDeadLockPixel(X, Y: Integer): Boolean;
var
  I, J, X1, Y1, X2, Y2: Integer;
begin
  X1 := -1;
  Y1 := -1;
  X2 := -1;
  Y2 := -1;
  if IsRiverPixel(X, Y) then
    for I := -1 to 1 do
      for J := -1 to 1 do
        if ((I <> 0) or (J <> 0)) and IsRiverPixel(X + I, Y + J) then
          if X1 = -1 then
          begin
            X1 := X + I;
            Y1 := Y + J;
          end
          else
          begin
            if X + I <> X1 then
              X2 := X + I;
            if Y + J <> Y1 then
              Y2 := Y + J;
          end;
  Result := (X2 = -1) or (Y2 = -1);
end;

function TXGlobalMapGenerator.IsRiverStart(X, Y: Integer): Boolean;
var
  I, J, K, Color: Integer;
  Subset: TXRiverDecalSubset;
begin
  Result := False;
  Color := FBitMap.Canvas.Pixels[X, Y];
  for I := 0 to FRiverColors.Count - 1 do
    if FRiverColors.RiverColor[I].Color = Color then
    begin
      Subset := TXProject(FProject).Resource.DecalSetManager.RiverDecalSetList.RiverDecalSet[0].RiverDecalSubSetByRiverColor[Color];
      if (Subset <> nil) and (Subset.StartRiverColor > -1) then
        for J := -1 to 1 do
          for K := -1 to 1 do
            if not Result and ((J <> 0) or (K <> 0)) and
              (FBitMap.Canvas.Pixels[X + J, Y + K] = Subset.StartRiverColor) then
              Result := True;
      Exit;
    end;
end;

function TXGlobalMapGenerator.IsRiverDelta(X, Y: Integer): Boolean;
var
  I, J, K, Color: Integer;
  Subset: TXRiverDecalSubset;
begin
  Result := False;
  Color := FBitMap.Canvas.Pixels[X, Y];
  for I := 0 to FRiverColors.Count - 1 do
    if FRiverColors.RiverColor[I].Color = Color then
    begin
      Subset := TXProject(FProject).Resource.DecalSetManager.RiverDecalSetList.RiverDecalSet[0].RiverDecalSubSetByRiverColor[Color];
      if (Subset <> nil) and (Subset.DeltaRiverColor > -1) then
        for J := -1 to 1 do
          for K := -1 to 1 do
            if not Result and ((J <> 0) or (K <> 0)) and
              (FBitMap.Canvas.Pixels[X + J, Y + K] = Subset.DeltaRiverColor) then
              Result := True;
      Exit;
    end;
end;

function TXGlobalMapGenerator.FindUnrecognizedRivers(ABitmap: TBitmap; var X, Y: Integer): Boolean;
var
  K, L, X1, X2, Y1, Count: Integer;
  Horizontal, Vertical: Boolean;
  I, J, Y2: Integer;
begin
  Result := False;
  X := -1;
  Y := -1;
  with ABitmap.Canvas do
    for I := 0 to ABitmap.Width - 1 do
      for J := 0 to ABitmap.Height - 1 do
        if Pixels[I, J] = FRiverColor then
        begin
            K := 0;
            L := 0;
            Horizontal := True;
            Vertical := True;
            while (Pixels[I + K, J] = FRiverColor) or (Pixels[I + K, J] = FUnrecognizedColor) do
              Dec(K);
            if Pixels[I + K, J] <> FBgColor then
              Horizontal := False;
            Inc(K);
            X1 := I + K;
            while (Pixels[I + K, J] = FRiverColor) or (Pixels[I + K, J] = FUnrecognizedColor) do
              Inc(K);
            if Pixels[I + K, J] <> FBgColor then
              Horizontal := False;
            X2 := I + K - 1;
            while (Pixels[I, J + L] = FRiverColor) or (Pixels[I, J + L] = FUnrecognizedColor) do
              Dec(L);
            if Pixels[I, J + L] <> FBgColor then
              Vertical := False;
            Inc(L);
            Y1 := J + L;
            while (Pixels[I, J + L] = FRiverColor) or (Pixels[I, J + L] = FUnrecognizedColor) do
              Inc(L);
            if Pixels[I, J + L] <> FBgColor then
              Vertical := False;
            Y2 := J + L - 1;
          if Horizontal and (X2 - X1 <= Y2 - Y1) or Vertical and (X2 - X1 >= Y2 - Y1) then
          begin
            Pixels[I, J] := FUnrecognizedColor;
            Result := True;
          end;
        end;
  if Result then
    with ABitmap.Canvas do
    begin
      for I := 0 to ABitmap.Width - 1 do
        for J := 0 to ABitmap.Height - 1 do
          if (X = -1) and (Y = -1) and (Pixels[I, J] = FUnrecognizedColor) and
            (EmptyPointsCount(I, J, ABitmap) = 0) and (CheckedPointsCount(I, J, ABitmap) > 0) then
          begin
            X := I;
            Y := J;
          end;
      for I := 0 to ABitmap.Width - 1 do
        for J := 0 to ABitmap.Height - 1 do
          if (X = -1) and (Y = -1) and (EmptyPointsCount(I, J, ABitmap) = 0) and
            (Pixels[I, J] = FUnrecognizedColor) then
            if (X = -1) and (Y = -1) then
            begin
              Count := 0;
              for K := -1 to 1 do
                for L := -1 to 1 do
                  if Pixels[I + K, J + L] = FUnrecognizedColor then
                    Inc(Count);
              if Count = 2 then
              begin
                X := I;
                Y := J;
              end;
            end;
      for I := 0 to ABitmap.Width - 1 do
        for J := 0 to ABitmap.Height - 1 do
          if Pixels[I, J] = FUnrecognizedColor then
            Pixels[I, J] := FRiverColor;
    end;
  Result := Result and (X > -1) and (Y > -1);
end;

procedure TXGlobalMapGenerator.FindRiverKeyPoints;
var
  // The unused variables are unused in the original too; their names and types are inferred from the frame.
  Index: Integer;
  Found, Merge, Stepped, Finished: Boolean;
  Index2, K, M, Attempts, X, Y, PrevY, WidthOfTerrain, TerrainHeight, Count, Count2, EndCount, Radius, PointOne, PointsCount: Integer;
  Color, StartColor: Integer;
  Dist: Single;
  RiverCells: TXRiverDecalSet;
  Node, NewNode, PrevNode: TXRiverKeyPoint;
  Manager: TXDecalSetManager;
  V: TAffineVector;
  I, J, L, N, Y1, X1: Integer;
begin
  Radius := 3;
  PointOne := FRiverKeyPoints.Count;
  FBitMap.LoadFromFile(FRiverMapFileName);
  Manager := TXProject(FProject).Resource.DecalSetManager;
  if Manager.RiverDecalSetList.Count > 0 then
  begin
    WidthOfTerrain := Terrain.Width;
    TerrainHeight := Terrain.Height;
    RiverCells := Manager.RiverDecalSetList.RiverDecalSet[0];
    if not FGetRiverPoints then
      FRiverKeyPoints.Clean;
    for I := 0 to FBitMap.Width - 1 do
      for J := 0 to FBitMap.Height - 1 do
        if IsRiverPixel(I, J) and (GetRiverPixelCount(I, J) > 2) and not IsPixelInCorner(I, J) then
        begin
          Found := True;
          if Found then
          begin
            Node := FRiverKeyPoints.AddRiverKeyPoint;
            Node.Position := AffineVectorMake(I * FMapWidth / FBitMap.Width, FBitMap.Canvas.Pixels[I, J],
              J * FMapHeight / FBitMap.Height);
          end;
        end;
    for I := 0 to FBitMap.Width - 1 do
      for J := 0 to FBitMap.Height - 1 do
        if IsRiverPixel(I, J) and (GetRiverPixelCount(I, J) = 1) then
        begin
          Node := FRiverKeyPoints.AddRiverKeyPoint;
          Node.Position := AffineVectorMake(I * FMapWidth / FBitMap.Width, FBitMap.Canvas.Pixels[I, J],
            J * FMapHeight / FBitMap.Height);
        end;
    PointsCount := FRiverKeyPoints.Count;
    Found := True;
    Attempts := 0;
    while Found do
    begin
      Merge := True;
      while Merge do
      begin
        Merge := False;
        for K := 0 to PointsCount - 1 do
          if not Merge then
          begin
            L := Round(FBitMap.Width * FRiverKeyPoints.RiverKeyPoint[K].Position[0] / FMapWidth);
            M := Round(FBitMap.Height * FRiverKeyPoints.RiverKeyPoint[K].Position[2] / FMapHeight);
            if IsRiverPixel(L, M) then
            begin
              EndCount := 0;
              for I := -Radius to Radius do
                for J := -Radius to Radius do
                  if ((I <> 0) or (J <> 0)) and IsRiverPixel(L + I, M + J) then
                  begin
                    Count := GetRiverPixelCount(L + I, M + J);
                    if (Count = 1) or (Count = 2) and IsPixelInCorner(L + I, M + J) then
                      Inc(EndCount);
                  end;
              Merge := (EndCount > 1) or (EndCount = 1) and (GetRiverPixelCount(L, M) = 2);
            end;
          end;
        if Merge then
          for I := -Radius to Radius do
            for J := -Radius to Radius do
              if ((I <> 0) or (J <> 0)) and IsRiverPixel(L + I, M + J) then
              begin
                Count := GetRiverPixelCount(L + I, M + J);
                if (Count = 1) or (Count = 2) and IsPixelInCorner(L + I, M + J) then
                  FBitMap.Canvas.Pixels[L + I, M + J] := FBgColor;
              end;
      end;
      Found := False;
      X := -1;
      Y := -1;
      Color := -1;
      for K := 0 to FRiverKeyPoints.Count - 1 do
      begin
        X1 := Round(FBitMap.Width * FRiverKeyPoints.RiverKeyPoint[K].Position[0] / FMapWidth);
        Y1 := Round(FBitMap.Height * FRiverKeyPoints.RiverKeyPoint[K].Position[2] / FMapHeight);
        if not Found and IsRiverPixel(X1, Y1) and (GetRiverPixelCount(X1, Y1) = 1) then
        begin
          Node := FRiverKeyPoints.RiverKeyPoint[K];
          if IsRiverStart(X1, Y1) then
            Node.Start := True;
          if IsRiverDelta(X1, Y1) then
            Node.Delta := True;
          X := X1;
          Y := Y1;
          Color := FBitMap.Canvas.Pixels[X1, Y1];
          Found := True;
          Break;
        end;
      end;
      if Found then
      begin
        I := X;
        PrevY := Y;
        StartColor := Color;
        Finished := False;
        Dist := 0;
        while not Finished do
        begin
          Stepped := False;
          Finished := False;
          for K := -1 to 1 do
            for N := -1 to 1 do
              if not Stepped and not Finished and ((K <> 0) or (N <> 0) and
                ((I <> X + K) or (Y + N <> PrevY))) and IsRiverPixel(X + K, Y + N) then
              begin
                Count := GetRiverPixelCount(X + K, Y + N);
                if (Count = 2) or (Count = 3) and IsPixelInCorner(X + K, Y + N) then
                begin
                  I := X;
                  PrevY := Y;
                  X := X + K;
                  Y := Y + N;
                  Stepped := True;
                  Dist := Dist + Sqrt(Sqr(K * FMapWidth / FBitMap.Width) + Sqr(N * FMapHeight / FBitMap.Height));
                  if (FBitMap.Canvas.Pixels[X, Y] <> Color) or (Dist >= FRiverPointsDistance) then
                  begin
                    NewNode := FRiverKeyPoints.AddRiverKeyPoint;
                    NewNode.Position := AffineVectorMake(X * FMapWidth / FBitMap.Width, Color,
                      Y * FMapHeight / FBitMap.Height);
                    Color := FBitMap.Canvas.Pixels[X, Y];
                    Node.LinkNames.Add(NewNode.Name);
                    Node.Neighbours.Add(NewNode);
                    NewNode.LinkNames.Add(Node.Name);
                    NewNode.Neighbours.Add(Node);
                    Node := NewNode;
                    Dist := 0;
                  end;
                  FBitMap.Canvas.Pixels[I, PrevY] := FBgColor;
                end
                else if (Count > 3) or (Count = 1) or (Count = 3) and not IsPixelInCorner(X + K, Y + N) then
                begin
                  NewNode := nil;
                  for L := 0 to FRiverKeyPoints.Count - 1 do
                    if VectorDistance2D(AffineVectorMake((X + K) * FMapWidth / FBitMap.Width, 0,
                      (Y + N) * FMapHeight / FBitMap.Height),
                      FRiverKeyPoints.RiverKeyPoint[L].Position) < Radius * FMapWidth / FBitMap.Width then
                    begin
                      NewNode := FRiverKeyPoints.RiverKeyPoint[L];
                      Break;
                    end;
                  if NewNode = nil then
                  begin
                    NewNode := FRiverKeyPoints.AddRiverKeyPoint;
                    NewNode.Position := AffineVectorMake((X + K) * FMapWidth / FBitMap.Width, FBitMap.Canvas.Pixels[X + K, Y + N],
                      (Y + N) * FMapHeight / FBitMap.Height);
                    if IsRiverStart(X + K, Y + N) then
                      NewNode.Start := True;
                    if IsRiverDelta(X + K, Y + N) then
                      NewNode.Delta := True;
                  end
                  else if NewNode.Neighbours.Count > 0 then
                    for L := -1 to 1 do
                      for M := -1 to 1 do
                        if ((L <> 0) or (M <> 0)) and IsRiverPixel(X + K + L, Y + N + M) then
                        begin
                          Count := GetRiverPixelCount(X + K + L, Y + N + M);
                          if IsDeadLockPixel(X + K + L, Y + N + M) then
                            FBitMap.Canvas.Pixels[X + K + L, Y + N + M] := FBgColor;
                        end;
                  Node.LinkNames.Add(NewNode.Name);
                  Node.Neighbours.Add(NewNode);
                  NewNode.LinkNames.Add(Node.Name);
                  NewNode.Neighbours.Add(Node);
                  Finished := True;
                end;
              end;
        end;
      end
      else
        Break;
    end;
    V := AffineVectorMake(-WidthOfTerrain / 2, 0, -TerrainHeight / 2);
    for I := PointOne to FRiverKeyPoints.Count - 1 do
      FRiverKeyPoints.RiverKeyPoint[I].Position := VectorAdd(FRiverKeyPoints.RiverKeyPoint[I].Position, V);
    for I := FRiverKeyPoints.Count - 1 downto 0 do
      FRiverKeyPoints.RiverKeyPoint[I].DeleteNeighbourNode(FRiverKeyPoints.RiverKeyPoint[I]);
    FRiverKeyPoints.MergeTrackNodes(1);
  end;
end;

procedure TXGlobalMapGenerator.TIPRiverKeyPoints;
var
  I: Integer;
  GameObject: TXGameObject;
begin
  FForestPlayer := TXProject(FProject).Players.PlayerByName[FForestPlayerName];
  if FForestPlayer = nil then
    with TXProject(FProject).Players do
    begin
      FForestPlayer := Add;
      FForestPlayer.Name := FForestPlayerName;
      FForestPlayer.PlayerRace := Races.FindRaceByName(FForestPlayerRace);
    end
  else
    FForestPlayer.DestroyGameObjects;
  for I := 0 to FRiverKeyPoints.Count - 1 do
  begin
    GameObject := FForestPlayer.AddNewGameObject('forest', 'pine.trunk', FRiverKeyPoints.RiverKeyPoint[I].Position);
    GameObject.Scale.Scale(0.3);
  end;
end;

procedure TXGlobalMapGenerator.GenerateRivers;
var
  // The unused variables are unused in the original too; their names and types are inferred from the frame.
  StartStart, StartDelta, EndStart, EndDelta: Boolean;
  J: Integer;
  Found, NextFound: Boolean;
  K, M, X, Y, PrevY, WidthOfTerrain, TerrainHeight, Count, EndCount, Radius, PointOne, PointsCount, Color: Integer;
  MinAngle: Single;
  RiverCells: TXRiverDecalSet;
  Prev, Node, First: TXRiverKeyPoint;
  MaxIndex: Integer;
  Manager: TXDecalSetManager;
  V, V1, V2: TAffineVector;
  I, Index: Integer;
begin
  TLog('Adding rivers...');
  Radius := 3;
  FBitMap.LoadFromFile(FRiverMapFileName);
  Manager := TXProject(FProject).Resource.DecalSetManager;
  if Manager.RiverDecalSetList.Count > 0 then
  begin
    FRiverKeyPoints.Clean;
    FRiverDecalFirstInd := TXProject(Manager.Project).Resource.DecalManager.DecalCount;
    if FLoadRivers then
      FRiverKeyPoints.LoadFromFile(FRiverKeyPointsFileName);
    if FGetRiverPoints then
      FindRiverKeyPoints;
    RiverCells := Manager.RiverDecalSetList.RiverDecalSet[0];
    Found := True;
    while Found do
    begin
      Found := False;
      Prev := nil;
      for I := 0 to FRiverKeyPoints.Count - 1 do
        if not Found and (FRiverKeyPoints.RiverKeyPoint[I].Decal <> nil) then
          for J := 0 to FRiverKeyPoints.RiverKeyPoint[I].Neighbours.Count - 1 do
            if FRiverKeyPoints.RiverKeyPoint[I].NeighbourNode[J].Decal = nil then
            begin
              Prev := FRiverKeyPoints.RiverKeyPoint[I];
              Found := True;
              Break;
            end;
      MaxIndex := -1;
      if Prev = nil then
        for I := 0 to FRiverKeyPoints.Count - 1 do
          if (FRiverKeyPoints.RiverKeyPoint[I].Decal = nil) and (FRiverKeyPoints.RiverKeyPoint[I].Neighbours.Count = 1) then
          begin
            Index := DecalSetManager.RiverDecalSetList.RiverDecalSet[0].SubSetIndexByRiverColor[Round(FRiverKeyPoints.RiverKeyPoint[I].Position[1])];
            if (Prev = nil) or (Index > MaxIndex) then
            begin
              if Index > MaxIndex then
                MaxIndex := Index;
              Prev := FRiverKeyPoints.RiverKeyPoint[I];
              Found := True;
            end;
          end;
      if Prev <> nil then
      begin
        FRiverPositionsList.Clear;
        FConnectedIndices.Clear;
        FTmpList.Clear;
        StartStart := False;
        StartDelta := False;
        EndStart := False;
        EndDelta := False;
        First := Prev;
        StartStart := First.Start;
        StartDelta := First.Delta;
        Node := Prev;
        FRiverPositionsList.Add(Prev.Position);
        FTmpList.Add(Prev);
        NextFound := True;
        while NextFound do
        begin
          NextFound := False;
          MinAngle := 3.4E38;
          MaxIndex := -1;
          for I := 0 to Node.Neighbours.Count - 1 do
            if (Node.NeighbourNode[I] <> Prev) and (Node.NeighbourNode[I].Decal = nil) then
              if Prev <> Node then
              begin
                Index := DecalSetManager.RiverDecalSetList.RiverDecalSet[0].SubSetIndexByRiverColor[Round(Node.NeighbourNode[I].Position[1])];
                if Index > MaxIndex then
                begin
                  MinAngle := 3.4E38;
                  MaxIndex := Index;
                end;
                V1 := VectorSubtract(Node.Position, Prev.Position);
                V2 := VectorSubtract(Node.NeighbourNode[I].Position, Node.Position);
                if Abs(GetAngleBetweenVectors(V1, V2)) < MinAngle then
                begin
                  MinAngle := Abs(GetAngleBetweenVectors(V1, V2));
                  J := I;
                  NextFound := True;
                end;
              end
              else
              begin
                J := I;
                NextFound := True;
                Break;
              end;
          if NextFound then
          begin
            Prev := Node;
            FRiverPositionsList.Add(Node.NeighbourNode[J].Position);
            FTmpList.Add(Prev.NeighbourNode[J]);
            Node := Prev.NeighbourNode[J];
            EndStart := Node.Start;
            EndDelta := Node.Delta;
          end;
        end;
        Manager.BuildRiverConnections(RiverCells.Name, FRiverPositionsList, TXDecal(First.Decal), TXRiverDecalInfo(First.RiverDecalInfo),
          StartStart, StartDelta, EndStart, EndDelta, First.SwitchedDecal, True);
        if Manager.DecalList.Count = FTmpList.Count then
          for K := 0 to Manager.DecalList.Count - 1 do
          begin
            Prev := TXRiverKeyPoint(FTmpList.Get(K));
            if Prev.Decal = nil then
            begin
              Prev.Decal := Manager.DecalList.Get(K);
              Prev.RiverDecalInfo := Manager.RiverDecalInfoList.Get(K);
              Prev.SwitchedDecal := Boolean(Manager.SwitchedList.Get(K));
            end;
          end;
      end;
    end;
    FRiverDecalLastInd := TXProject(Manager.Project).Resource.DecalManager.DecalCount - 1;
  end;
  PutRiverPatternMap;
end;

procedure TXGlobalMapGenerator.SmoothPoint(X, Y: Integer; Factor, Radius: Single);
var
  I, J: Integer;
begin
  for I := -Floor(Radius) to Floor(Radius) do
    for J := -Floor(Radius) to Floor(Radius) do
      if IsInRange(X + I, 1, FMapWidth - 1) and IsInRange(Y + J, 1, FMapHeight - 1) and
        (Sqr(I) + Sqr(J) < Sqr(Radius)) then
        FHeightMap[X + I, Y + J] := (1 - Factor) * FHeightMap[X + I, Y + J] + (FHeightMap[X + I - 1, Y + J] +
          FHeightMap[X + I + 1, Y + J] + FHeightMap[X + I, Y + J - 1] + FHeightMap[X + I, Y + J + 1]) * Factor / 4;
end;

procedure TXGlobalMapGenerator.SmoothWaterLine;
var
  I, J, Pass: Integer;
begin
  for Pass := 0 to FWaterSmoothPasses - 1 do
    for I := 1 to FMapWidth - 2 do
      for J := 1 to FMapHeight - 2 do
        if not FWaterMask[I, J] and (FWaterMask[I - 1, J] or FWaterMask[I + 1, J] or FWaterMask[I, J - 1] or
          FWaterMask[I, J + 1] or FWaterMask[I - 1, J - 1] or FWaterMask[I + 1, J - 1] or
          FWaterMask[I - 1, J + 1] or FWaterMask[I + 1, J + 1]) then
          SmoothPoint(I, J, FWaterSmoothFactor, FWaterSmoothRadius);
end;

procedure TXGlobalMapGenerator.BuildTownConnections;
var
  Index1, Index2, Best1, Best2: Integer;
  MinDist: Single;
  I, J: Integer;
begin
  if FTownTrackNodes.Count >= 2 then
  begin
    FConnectedIndices.Clear;
    FUnconnectedIndices.Clear;
    for I := 0 to FTownTrackNodes.Count - 1 do
      FUnconnectedIndices.Add(I);
    MinDist := 3.4E38;
    Best1 := -1;
    Best2 := -1;
    Index1 := -1;
    Index2 := -1;
    for I := 0 to FUnconnectedIndices.Count - 1 do
      for J := I + 1 to FUnconnectedIndices.Count - 1 do
        if VectorDistance2D(FTownTrackNodes.TrackNode[FUnconnectedIndices.Get(I)].Position,
          FTownTrackNodes.TrackNode[FUnconnectedIndices.Get(J)].Position) < MinDist then
        begin
          Best1 := I;
          Best2 := J;
          Index1 := FUnconnectedIndices.Get(Best1);
          Index2 := FUnconnectedIndices.Get(Best2);
          MinDist := VectorDistance(FTownTrackNodes.TrackNode[FUnconnectedIndices.Get(I)].Position,
            FTownTrackNodes.TrackNode[FUnconnectedIndices.Get(J)].Position);
        end;
    FConnectedIndices.Add(Index1);
    FConnectedIndices.Add(Index2);
    FUnconnectedIndices.Delete(Best2);
    FUnconnectedIndices.Delete(Best1);
    if not CheckWater(FTownTrackNodes.TrackNode[Index1].Position, FTownTrackNodes.TrackNode[Index2].Position) then
    begin
      FTownTrackNodes.TrackNode[Index1].LinkNames.Add(FTownTrackNodes.TrackNode[Index2].Name);
      FTownTrackNodes.TrackNode[Index1].Neighbours.Add(FTownTrackNodes.TrackNode[Index2]);
    end;
    while FUnconnectedIndices.Count > 0 do
    begin
      MinDist := 3.4E38;
      Best2 := -1;
      Index1 := -1;
      Index2 := -1;
      for I := 0 to FConnectedIndices.Count - 1 do
        for J := 0 to FUnconnectedIndices.Count - 1 do
          if VectorDistance(FTownTrackNodes.TrackNode[FConnectedIndices.Get(I)].Position,
            FTownTrackNodes.TrackNode[FUnconnectedIndices.Get(J)].Position) < MinDist then
          begin
            Best1 := I;
            Best2 := J;
            Index1 := FConnectedIndices.Get(Best1);
            Index2 := FUnconnectedIndices.Get(Best2);
            MinDist := VectorDistance(FTownTrackNodes.TrackNode[FConnectedIndices.Get(I)].Position,
              FTownTrackNodes.TrackNode[FUnconnectedIndices.Get(J)].Position);
          end;
      FConnectedIndices.Add(FUnconnectedIndices.Get(Best2));
      FUnconnectedIndices.Delete(Best2);
      if not CheckWater(FTownTrackNodes.TrackNode[Index1].Position, FTownTrackNodes.TrackNode[Index2].Position) then
      begin
        FTownTrackNodes.TrackNode[Index1].LinkNames.Add(FTownTrackNodes.TrackNode[Index2].Name);
        FTownTrackNodes.TrackNode[Index1].Neighbours.Add(FTownTrackNodes.TrackNode[Index2]);
      end;
    end;
  end;
end;

function TXGlobalMapGenerator.CheckWater(V1, V2: TAffineVector): Boolean;
const
  Step = 0.05;
var
  P1, P2, P3, Offset1, Offset2, Offset3, Start1, Start2, Start3: TTexPoint;
  Value: Single;
  Parallel: Boolean;
  WaterCount, Count: Integer;
  SignX, SignZ: Single;
  Candidate, Point, Pos, StepVector, Dir: TAffineVector;
  I, J: Integer;

  function MySign(Value: Single): Single;
  begin
    if Value < 0 then
      Result := -1
    else
      Result := 1;
  end;

begin
  WaterCount := 0;
  Count := 0;
  Dir := VectorNormalize(VectorSubtract(V2, V1));
  Pos := V1;
  Point := V1;
  StepVector := VectorScale(Dir, Step);
  SignX := MySign(Dir[0]);
  SignZ := MySign(Dir[2]);
  Offset1.S := -SignX * 0.5;
  Offset1.T := 0.5 * SignZ;
  Offset2.S := 0.5 * SignX;
  Offset2.T := 0.5 * SignZ;
  Offset3.S := 0.5 * SignX;
  Offset3.T := -SignZ * 0.5;
  Start1 := Offset1;
  Start2 := Offset2;
  Start3 := Offset3;
  while VectorDistance(Point, V1) < VectorDistance(V2, V1) do
  begin
    Candidate := Pos;
    Value := Pos[0];
    if Abs(Round(Value) - Value) < 0.000001 then
      if Dir[0] < 0 then
        Candidate[0] := Candidate[0] - Step
      else
        Candidate[0] := Candidate[0] + Step;
    Value := Pos[2];
    if Abs(Round(Value) - Value) < 0.000001 then
      if Dir[2] < 0 then
        Candidate[2] := Candidate[2] - Step
      else
        Candidate[2] := Candidate[2] + Step;
    P1.S := Candidate[0] + Offset1.S;
    P1.T := Candidate[2] + Offset1.T;
    P2.S := Candidate[0] + Offset2.S;
    P2.T := Candidate[2] + Offset2.T;
    P3.S := Candidate[0] + Offset3.S;
    P3.T := Candidate[2] + Offset3.T;
    Parallel := not LightInfiniteLineIntersection(Point[0], Point[2], P1.S, P1.T, P2.S, P2.T,
      V1[0], V1[2], V2[0], V2[2]);
    if LightInfiniteLineIntersection(Candidate[0], Candidate[2], P2.S, P2.T, P3.S, P3.T, V1[0], V1[2], V2[0], V2[2]) and
      (Parallel or (VectorDistance2D(Candidate, V1) < VectorDistance2D(Point, V1))) then
      Point := Candidate;
    Pos := VectorAdd(Point, StepVector);
    I := Floor(Pos[0]) + FMapWidth div 2;
    J := Floor(Pos[2]) + FMapHeight div 2;
    if IsInRange(I, 0, FMapWidth) and IsInRange(J, 0, FMapHeight) and FWaterMask[I, J] then
      Inc(WaterCount);
    Inc(Count);
  end;
  Result := WaterCount / Count > FRoadWaterFactor;
end;

procedure TXGlobalMapGenerator.PutMainRoads;
var
  Node2: TXTrackNode;
  I, J: Integer;
  DecalSet: TXDecalSet;
  Connected, Finished: Boolean;
  Bridge: TXBridgeInfo;
  Subset: TXRiverDecalSubset;
  Direction, Pos: TAffineVector;
  Attempt: Integer;
  Node: TXTrackNode;
begin
  TLog('Generating main roads...');
  DecalSet := DecalSetManager.DecalSetList.DecalSetByName[FTownRoadName];
  if DecalSet <> nil then
    for I := FTownTrackNodes.Count - 1 downto 0 do
      for J := FTownTrackNodes.TrackNode[I].Neighbours.Count - 1 downto 0 do
      begin
        Node := FTownTrackNodes.TrackNode[I];
        Node2 := Node.NeighbourNode[J];
        FLastBridgeIndex := FBridgeInfoList.Count - 1;
        FLastDecalIndex := TXProject(FProject).Resource.DecalManager.DecalCount - 1;
        Attempt := 0;
        while Attempt <= FRoadFailCount do
        begin
          FTownPositionsList.Clear;
          FTownPositionsList.Add(Node.Position);
          FTownPositionsList.Add(Node2.Position);
          if DecalSetManager.BuildConnectionsAndBridges(FTownRoadName, FTownPositionsList, nil, nil, NullVector,
            False, True, FStraightRoadDistance, True) then
          begin
            if DecalSetManager.BridgeAdded then
            begin
              DeleteBridgesAndDecals(FLastBridgeIndex + 2, FLastDecalIndex + 1);
              Bridge := TXBridgeInfo(DecalSetManager.BridgeInfo);
              Bridge.NeedDecal := False;
              Direction := FBridgeInfoList.BridgeInfo[FBridgeInfoList.Count - 1].Direction;
              if VectorDotProduct(Direction, VectorSubtract(Node.Position, Bridge.Position)) < 0 then
                NegateVector(Direction);
              Subset := DecalSetManager.RiverDecalSetList.RiverDecalSet[0].RiverDecalSubSet[Bridge.RiverSubsetIndex];
              FTownPositionsList.Clear;
              Pos := VectorAdd(Bridge.Position, VectorScale(Direction,
                Subset.Bridges.BridgePatternFreq[Bridge.BridgeIndex].Size / 2 -
                DecalSet.EndDecalInfo.Tag.Height * DecalSet.Scale / 2));
              FTownPositionsList.Add(Pos);
              FTownPositionsList.Add(Node.Position);
              Connected := DecalSetManager.BuildConnectionsAndBridges(FTownRoadName, FTownPositionsList, nil, nil, Direction,
                False, True, FStraightRoadDistance, False);
              NegateVector(Direction);
              FTownPositionsList.Clear;
              Pos := VectorAdd(Bridge.Position, VectorScale(Direction,
                Subset.Bridges.BridgePatternFreq[Bridge.BridgeIndex].Size / 2 -
                DecalSet.EndDecalInfo.Tag.Height * DecalSet.Scale / 2));
              FTownPositionsList.Add(Pos);
              FTownPositionsList.Add(Node2.Position);
              Finished := DecalSetManager.BuildConnectionsAndBridges(FTownRoadName, FTownPositionsList, nil, nil, Direction,
                False, True, FStraightRoadDistance, False);
              if Connected and Finished then
                Break;
            end
            else
              Break;
          end;
          DeleteBridgesAndDecals(FLastBridgeIndex + 1, FLastDecalIndex + 1);
          Inc(Attempt);
        end;
        if Attempt > FRoadFailCount then
        begin
          Node2.DeleteNeighbourNode(Node);
          Node.DeleteNeighbourNode(Node2);
        end;
      end;
end;

procedure TXGlobalMapGenerator.PutAdditionalRoads;
var
  I, J, K: Integer;
  Dist, X, Y: Single;
  DecalSet: TXDecalSet;
  Allowed, Connected, Found, Finished: Boolean;
  Subset: TXRiverDecalSubset;
  V1, V2, V3, V4, Direction, Pos: TAffineVector;
  L: Integer;
  Bridge: TXBridgeInfo;
begin
  TLog('Generating additional roads...');
  DecalSet := DecalSetManager.DecalSetList.DecalSetByName[FTownRoadName];
  if DecalSet <> nil then
    for I := 0 to FTownTrackNodes.Count - 1 do
      for J := I + 1 to FTownTrackNodes.Count - 1 do
      begin
        Found := FTownTrackNodes.GetTrackNodePath(I, J, True);
        Dist := 0;
        for L := 0 to FTownTrackNodes.TrackPoints.Count - 2 do
          Dist := Dist + VectorDistance(FTownTrackNodes.TrackPoints.Get(L), FTownTrackNodes.TrackPoints.Get(L + 1));
        if (not Found or (VectorDistance(FTownTrackNodes.TrackNode[I].Position,
          FTownTrackNodes.TrackNode[J].Position) * FRoadFactor < Dist)) and
          not CheckWater(FTownTrackNodes.TrackNode[I].Position, FTownTrackNodes.TrackNode[J].Position) then
        begin
          V1 := FTownTrackNodes.TrackNode[I].Position;
          V2 := FTownTrackNodes.TrackNode[J].Position;
          Allowed := True;
          for L := 0 to FTownTrackNodes.Count - 1 do
            if (L <> I) and (L <> J) then
            begin
              for K := 0 to FTownTrackNodes.TrackNode[L].Neighbours.Count - 1 do
                if (FTownTrackNodes.TrackNode[L].Neighbours[K] <> FTownTrackNodes.TrackNode[I]) and
                  (FTownTrackNodes.TrackNode[L].Neighbours[K] <> FTownTrackNodes.TrackNode[J]) then
                begin
                  V3 := FTownTrackNodes.TrackNode[L].Position;
                  V4 := TXTrackNode(FTownTrackNodes.TrackNode[L].Neighbours[K]).Position;
                  if LineIntersection(X, Y, V1[0], V1[2], V2[0], V2[2], V3[0], V3[2], V4[0], V4[2]) then
                  begin
                    Allowed := False;
                    Break;
                  end;
                end;
              if not Allowed then
                Break;
            end;
          if Allowed then
          begin
            V1 := FTownTrackNodes.TrackNode[I].Position;
            V2 := FTownTrackNodes.TrackNode[J].Position;
            for L := 0 to FTownTrackNodes.TrackNode[I].Neighbours.Count - 1 do
            begin
              V3 := TXTrackNode(FTownTrackNodes.TrackNode[I].Neighbours[L]).Position;
              if Abs(GetAngleBetweenVectors(VectorSubtract(V2, V1), VectorSubtract(V3, V1))) < DecalSet.MaxConnectAngle then
              begin
                Allowed := False;
                Break;
              end;
            end;
            if Allowed then
              for L := 0 to FTownTrackNodes.TrackNode[J].Neighbours.Count - 1 do
              begin
                V3 := TXTrackNode(FTownTrackNodes.TrackNode[J].Neighbours[L]).Position;
                if Abs(GetAngleBetweenVectors(VectorSubtract(V1, V2), VectorSubtract(V3, V2))) < DecalSet.MaxConnectAngle then
                begin
                  Allowed := False;
                  Break;
                end;
              end;
          end;
          if Allowed and (FTownTrackNodes.TrackNode[I].Neighbours.IndexOf(FTownTrackNodes.TrackNode[J]) = -1) and
            (FTownTrackNodes.TrackNode[J].Neighbours.IndexOf(FTownTrackNodes.TrackNode[I]) = -1) then
          begin
            FLastBridgeIndex := FBridgeInfoList.Count - 1;
            FLastDecalIndex := TXProject(FProject).Resource.DecalManager.DecalCount - 1;
            L := 0;
            while L <= FRoadFailCount do
            begin
              FTownPositionsList.Clear;
              FTownPositionsList.Add(FTownTrackNodes.TrackNode[I].Position);
              FTownPositionsList.Add(FTownTrackNodes.TrackNode[J].Position);
              if DecalSetManager.BuildConnectionsAndBridges(FTownRoadName, FTownPositionsList, nil, nil, NullVector,
                False, True, FStraightRoadDistance, True) then
              begin
                if not DecalSetManager.BridgeAdded then
                  Break;
                DeleteBridgesAndDecals(FLastBridgeIndex + 2, FLastDecalIndex + 1);
                Bridge := TXBridgeInfo(DecalSetManager.BridgeInfo);
                Bridge.NeedDecal := False;
                Direction := FBridgeInfoList.BridgeInfo[FBridgeInfoList.Count - 1].Direction;
                if VectorDotProduct(Direction, VectorSubtract(FTownTrackNodes.TrackNode[I].Position, Bridge.Position)) < 0 then
                  NegateVector(Direction);
                Subset := DecalSetManager.RiverDecalSetList.RiverDecalSet[0].RiverDecalSubSet[Bridge.RiverSubsetIndex];
                FTownPositionsList.Clear;
                Pos := VectorAdd(Bridge.Position, VectorScale(Direction,
                  Subset.Bridges.BridgePatternFreq[Bridge.BridgeIndex].Size / 2 -
                  DecalSet.EndDecalInfo.Tag.Height * DecalSet.Scale / 2));
                FTownPositionsList.Add(Pos);
                FTownPositionsList.Add(FTownTrackNodes.TrackNode[I].Position);
                Connected := DecalSetManager.BuildConnectionsAndBridges(FTownRoadName, FTownPositionsList, nil, nil, Direction,
                  False, True, FStraightRoadDistance, False);
                RotateVectorAroundY(Direction, Pi);
                FTownPositionsList.Clear;
                Pos := VectorAdd(Bridge.Position, VectorScale(Direction,
                  Subset.Bridges.BridgePatternFreq[Bridge.BridgeIndex].Size / 2 -
                  DecalSet.EndDecalInfo.Tag.Height * DecalSet.Scale / 2));
                FTownPositionsList.Add(Pos);
                FTownPositionsList.Add(FTownTrackNodes.TrackNode[J].Position);
                Finished := DecalSetManager.BuildConnectionsAndBridges(FTownRoadName, FTownPositionsList, nil, nil, Direction,
                  False, True, FStraightRoadDistance, False);
                if Connected and Finished then
                  Break;
              end;
              DeleteBridgesAndDecals(FLastBridgeIndex + 1, FLastDecalIndex + 1);
              Inc(L);
            end;
            if L <= FRoadFailCount then
            begin
              FTownTrackNodes.TrackNode[I].LinkNames.Add(FTownTrackNodes.TrackNode[J].Name);
              FTownTrackNodes.TrackNode[I].Neighbours.Add(FTownTrackNodes.TrackNode[J]);
              FTownTrackNodes.TrackNode[J].LinkNames.Add(FTownTrackNodes.TrackNode[I].Name);
              FTownTrackNodes.TrackNode[J].Neighbours.Add(FTownTrackNodes.TrackNode[I]);
            end;
          end;
        end;
      end;
end;

procedure TXGlobalMapGenerator.AddVillageRoads;
var
  J, First, Index1, Index2: Integer;
  ParentTown: TXTown;
  DecalSet: TXDecalSet;
  V1, V2: TAffineVector;
  I: Integer;
begin
  TLog('Adding village roads...');
  DecalSet := DecalSetManager.DecalSetList.DecalSetByName[FVillageRoadName];
  if DecalSet <> nil then
  begin
    FConnectedIndices.Clear;
    for I := 0 to FAllTowns.Count - 1 do
      if (FAllTowns.Town[I].Parent <> nil) and FAllTowns.Town[I].AddRoad then
        FConnectedIndices.Add(I);
    if FConnectedIndices.Count >= 1 then
      while FConnectedIndices.Count > 0 do
      begin
        ParentTown := FAllTowns.Town[FConnectedIndices.Get(0)].Parent;
        FUnconnectedIndices.Clear;
        for I := FConnectedIndices.Count - 1 downto 0 do
          if FAllTowns.Town[FConnectedIndices.Get(I)].Parent = ParentTown then
          begin
            FUnconnectedIndices.Add(FConnectedIndices.Get(I));
            FConnectedIndices.Delete(I);
          end;
        if FUnconnectedIndices.Count > 0 then
        begin
          for I := 0 to FUnconnectedIndices.Count - 1 do
            for J := I + 1 to FUnconnectedIndices.Count - 1 do
            begin
              V1 := VectorSubtract(FAllTowns.Town[FUnconnectedIndices.Get(I)].Position, ParentTown.Position);
              V2 := VectorSubtract(FAllTowns.Town[FUnconnectedIndices.Get(J)].Position, ParentTown.Position);
              if GetAngleBetweenVectors(V1, XVector) > GetAngleBetweenVectors(V2, XVector) then
                FUnconnectedIndices.Exchange(I, J);
            end;
          while FUnconnectedIndices.Count > 0 do
          begin
            FTownPositionsList.Clear;
            First := 0;
            for I := 0 to FUnconnectedIndices.Count - 1 do
            begin
              J := (FUnconnectedIndices.Count + I - 1) mod FUnconnectedIndices.Count;
              V1 := VectorSubtract(FAllTowns.Town[FUnconnectedIndices.Get(I)].Position, ParentTown.Position);
              V2 := VectorSubtract(FAllTowns.Town[FUnconnectedIndices.Get(J)].Position, ParentTown.Position);
              if Abs(GetAngleBetweenVectors(V1, V2)) > DecalSet.MaxConnectAngle then
              begin
                First := I;
                Break;
              end;
            end;
            FTownPositionsList.Add(FAllTowns.Town[FUnconnectedIndices.Get(First)].Position);
            for I := First to FUnconnectedIndices.Count + First - 2 do
            begin
              Index1 := FUnconnectedIndices.Get(I mod FUnconnectedIndices.Count);
              V1 := VectorSubtract(FAllTowns.Town[Index1].Position, ParentTown.Position);
              Index2 := FUnconnectedIndices.Get((I + 1) mod FUnconnectedIndices.Count);
              V2 := VectorSubtract(FAllTowns.Town[Index2].Position, ParentTown.Position);
              if Abs(GetAngleBetweenVectors(V1, V2)) < DecalSet.MaxConnectAngle then
                FTownPositionsList.Add(FAllTowns.Town[Index2].Position)
              else
                Break;
            end;
            if I < FUnconnectedIndices.Count then
              for J := I downto First do
                FUnconnectedIndices.Delete(J)
            else
            begin
              I := I mod FUnconnectedIndices.Count;
              for J := FUnconnectedIndices.Count - 1 downto First do
                FUnconnectedIndices.Delete(J);
              for J := I downto 0 do
                FUnconnectedIndices.Delete(J);
            end;
            if (FTownPositionsList.Count > 1) and
              (Abs(GetAngleBetweenVectors(VectorSubtract(FTownPositionsList.Get(0), FTownPositionsList.Get(1)),
              VectorSubtract(ParentTown.Position, FTownPositionsList.Get(0)))) <
              Abs(GetAngleBetweenVectors(VectorSubtract(FTownPositionsList.Get(FTownPositionsList.Count - 1),
              FTownPositionsList.Get(FTownPositionsList.Count - 2)),
              VectorSubtract(ParentTown.Position, FTownPositionsList.Get(FTownPositionsList.Count - 1))))) then
              for I := 0 to FTownPositionsList.Count div 2 - 1 do
                FTownPositionsList.Exchange(I, FTownPositionsList.Count - 1 - I);
            FTownPositionsList.Add(ParentTown.Position);
            DecalSetManager.BuildConnectionsAndBridges(FVillageRoadName, FTownPositionsList, nil, nil, NullVector,
              False, False, 0, False);
          end;
        end;
      end;
  end;
end;

procedure TXGlobalMapGenerator.AddRoads;
begin
  CreateTownTrackNodes;
  PutMainRoads;
  FTownTrackNodes.ReflectTrackNodeConnections;
  PutAdditionalRoads;
  PutRoadPatternMap;
end;

procedure TXGlobalMapGenerator.SaveAngleMapToBMP(S: string);
var
  CosAngle, Angle: Single;
  V1, V2: TAffineVector;
  I, J: Integer;
  Data: TXTerrainData;
begin
  FBitMap.Width := Terrain.Width;
  FBitMap.Height := Terrain.Height;
  Data := Terrain.TerrainData;
  for I := 0 to FMapWidth - 2 do
    for J := 0 to FMapHeight - 2 do
    begin
      V1 := AffineVectorMake(1, Data.GetHeightData(I + 1, J) - Data.GetHeightData(I, J), 0);
      V2 := AffineVectorMake(0, Data.GetHeightData(I, J + 1) - Data.GetHeightData(I, J), 1);
      V1 := VectorCrossProduct(V1, V2);
      NormalizeVector(V1);
      V1[1] := Abs(V1[1]);
      CosAngle := VectorDotProduct(V1, YVector);
      Angle := RadToDeg(ArcCos(CosAngle));
      FBitMap.Canvas.Pixels[I, FMapHeight - J] := Round(Angle * 255 / 90) * $010101;
    end;
  FBitMap.SaveToFile(S);
end;

procedure TXGlobalMapGenerator.DeleteBridgesAndDecals(AFirstBridge, AFirstDecal: Integer);
var
  I: Integer;
begin
  for I := FBridgeInfoList.Count - 1 downto AFirstBridge do
    FBridgeInfoList.Delete(I);
  for I := TXProject(FProject).Resource.DecalManager.DecalCount - 1 downto AFirstDecal do
    TXProject(FProject).Resource.DecalManager.DeleteDecalAndFree(I);
end;

procedure TXGlobalMapGenerator.PutRoadPatternMap;
var
  X1, X2, Z1, Z2, MinValue, MaxValue: Single;
  I, J, K: Integer;
  Direction: TAffineVector;
  Decal: TXDecal;
  DecalManager: TXDecalManager;
begin
  DecalManager := TXProject(FProject).Resource.DecalManager;
  for I := DecalManager.DecalCount - 1 downto FRiverDecalLastInd + 1 do
  begin
    Decal := DecalManager.GetDecal(I);
    Direction := VectorRotateAroundY(Decal.Direction.AsAffineVector, DegToRad(Decal.TexRollAngle));
    X1 := VectorSubtract(Decal.Position.AsAffineVector, VectorScale(Direction, Decal.Scale[0] * Decal.Height / 2))[0];
    X2 := VectorAdd(Decal.Position.AsAffineVector, VectorScale(Direction, Decal.Scale[0] * Decal.Height / 2))[0];
    Z1 := VectorSubtract(Decal.Position.AsAffineVector, VectorScale(Direction, Decal.Scale[0] * Decal.Height / 2))[2];
    Z2 := VectorAdd(Decal.Position.AsAffineVector, VectorScale(Direction, Decal.Scale[0] * Decal.Height / 2))[2];
    MinValue := MinFloat(X1, X2);
    MaxValue := MaxFloat(X1, X2);
    X1 := MinValue;
    X2 := MaxValue;
    MinValue := MinFloat(Z1, Z2);
    MaxValue := MaxFloat(Z1, Z2);
    Z1 := MinValue;
    Z2 := MaxValue;
    for J := Floor(X1) to Floor(X2) do
      for K := Floor(Z1) to Floor(Z2) do
        if IsInRange(FMapWidth div 2 + J, 0, FMapWidth - 1) and IsInRange(FMapHeight div 2 + K, 0, FMapHeight - 1) then
          FTownMask[FMapWidth div 2 + J, FMapHeight div 2 + K] := True;
  end;
end;

procedure TXGlobalMapGenerator.PutRiverPatternMap;
var
  I, J: Integer;
begin
  for I := 0 to FMapWidth - 1 do
    for J := 0 to FMapHeight - 1 do
      if FIndexMap[I, J] > -1 then
        FTownMask[I, J] := True;
end;

procedure TXGlobalMapGenerator.SaveDataToOutputFile;
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FOutputDataFileName, fmCreate, False);
  try
    SaveDataToOutputStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXGlobalMapGenerator.SaveDataToOutputStream(Stream: TStream);
var
  ListStruct, ChildStruct, Struct, TownStruct: TOSWParserStruct;
  Parser: TOSWParserEx;
  I, J, K: Integer;
  Town: TXTown;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Struct := Parser.AddSection(nil, '', '', '');
    Struct := Struct.AddChild('Towns');
    for I := 0 to FFractions.Count - 1 do
      for J := 0 to FFractions.Fraction[I].Towns.Count - 1 do
      begin
        Town := FFractions.Fraction[I].Towns.Town[J];
        TownStruct := Struct.AddChild('*');
        TownStruct.WriteAsString('Name', Town.Name);
        TownStruct.WriteAsString('CustomName', Town.CustomName);
        TownStruct.WriteAsString('PlayerName', Town.PlayerName);
        ListStruct := TownStruct.AddChild('Castles');
        for K := 0 to FAllTowns.Count - 1 do
          if (FAllTowns.Town[K].RootTown = FFractions.Fraction[I].Towns.Town[J]) and
            (Pos('Castle', FAllTowns.Town[K].TownTypeName) > 0) then
          begin
            ChildStruct := ListStruct.AddChild('*');
            ChildStruct.WriteAsString('CustomName', FAllTowns.Town[K].CustomName);
          end;
        ListStruct := TownStruct.AddChild('Villages');
        for K := 0 to FAllTowns.Count - 1 do
          if (FAllTowns.Town[K].RootTown = FFractions.Fraction[I].Towns.Town[J]) and
            (Pos('Village', FAllTowns.Town[K].TownTypeName) > 0) then
          begin
            ChildStruct := ListStruct.AddChild('*');
            ChildStruct.WriteAsString('CustomName', FAllTowns.Town[K].CustomName);
          end;
      end;
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

function TXGlobalMapGenerator.Random: Single;
begin
  FRandKey := ($FC0D * FRandKey + $3C6EF35F) mod $100000000;
  Result := FRandKey / 4294967296;
end;

function TXGlobalMapGenerator.Random(N: Integer): Integer;
begin
  Result := Trunc(Random * N);
end;

end.
