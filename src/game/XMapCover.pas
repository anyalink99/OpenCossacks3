unit XMapCover;

interface

uses XPattern, XPatternFreqs, XSeasonType, Classes, SysUtils, OSWPersistentClasses, OSWSerializer, OSWVectorLists;

type
  TXTerrainLocalParamsItem = class;
  TXTerrainLocalParamsCollection = class;
  TXTileCoverItem = class;
  TXTileCoverCollection = class;
  TXHeightTileZoneItem = class;
  TXHeightTileZonesCollection = class;
  TXAngleTileZoneItem = class;
  TXAngleTileZonesCollection = class;
  TXPatternLocalZone = class;
  TXPatternLocalZonesList = class;
  TXPatternCover = class;
  TXPatternCoverList = class;
  TXTerrainLocalParams = class;
  TXTerrainLocalPreset = class;
  TXTerrainLocalPresetList = class;
  TXLightPatternItem = class;
  TXLightPatternList = class;
  TXClimaticZoneItem = class;
  TXClimaticZonesCollection = class;
  TXClimaticZoneParamsList = class;

  TXTerrainLocalParamsItem = class(TCollectionItem) // @size $40
  public
    FName: AnsiString; // @offset $0C
    FHillPointsDensity: Single; // @offset $10
    FMaxHillsHeight: Single; // @offset $14
    FHillsHeightFactor: Single; // @offset $18
    FGlobalMixFactor: Single; // @offset $1C
    FLocalMixFactor: Single; // @offset $20
    FOffsetRadius: Single; // @offset $24
    FSmoothLevel: Single; // @offset $28
    FSmoothPasses: Integer; // @offset $2C
    FSmoothFactor: Single; // @offset $30
    FMinHeight: Single; // @offset $34
    FMaxHeight: Single; // @offset $38
    FCriticalPointsDist: Single; // @offset $3C
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $72F54C
    constructor Create(Collection: TCollection); override; // @addr $72F3EC
    procedure Assign(Source: TPersistent); override; // @addr $72F4D8
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property Name: AnsiString read FName write FName;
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

  TXTerrainLocalParamsCollection = class(TCollection) // @size $1C
  protected
    procedure Notify(Item: TCollectionItem; Action: TCollectionNotification); override; // @addr $72F808 @slot $14
  public
    MapGenerator: TObject; // @offset $18
    constructor Create; // @addr $72F7B8
    function GetTerrainParamsItem(Index: Integer): TXTerrainLocalParamsItem; // @addr $72F7F4
    function AddTerrainParamsItem: TXTerrainLocalParamsItem; // @addr $72F8B8
    function GetItemByName(const Value: AnsiString): TXTerrainLocalParamsItem; // @addr $72F904
    procedure LoadFromStream(Stream: TStream); // @addr $72F9B8
    procedure LoadFromFile(const FileName: AnsiString); // @addr $72F958
    function IndexOf(Value: TXTerrainLocalParamsItem): Integer; // @addr $72F8C4
    procedure Assign(Source: TPersistent); override; // @addr $72F894
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    function GetIndexByName(const Value: AnsiString): Integer; // @unbound
  published
    property Owner: TObject read MapGenerator write MapGenerator;
  end;

  TXTileCover = record // @size $08
    Index: Integer; // @offset $00
    Name: AnsiString; // @offset $04
  end;

  TXTileCoverItem = class(TCollectionItem) // @size $30
  public
    FFrequency: Single; // @offset $0C
    Tiles: array[TXSeasonType] of TXTileCover; // @offset $10
    procedure Assign(Source: TPersistent); reintroduce; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $72FACC
    constructor Create(Collection: TCollection); override; // @addr $72FA68
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property Frequency: Single read FFrequency write FFrequency;
  end;

  TXTileCoverCollection = class(TCollection) // @size $18
  public
    constructor Create; // @addr $72FB90
    function AddTileCoverItem: TXTileCoverItem; // @addr $72FBCC
    function GetTileCoverItem(Index: Integer): TXTileCoverItem; // @addr $72FBD8
    procedure Assign(Source: TPersistent); reintroduce; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $72FC00
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXHeightTileZoneItem = class(TCollectionItem) // @size $1C
  public
    FName: AnsiString; // @offset $0C
    FMinHeight: Single; // @offset $10
    FMaxHeight: Single; // @offset $14
    Tiles: TXTileCoverCollection; // @offset $18
    procedure Assign(Source: TPersistent); reintroduce; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $72FD34
    destructor Destroy; override; // @addr $72FD04
    constructor Create(Collection: TCollection); override; // @addr $72FC48
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property Name: AnsiString read FName write FName;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property TileCovers: TXTileCoverCollection read Tiles write Tiles;
  end;

  TXHeightTileZonesCollection = class(TCollection) // @size $18
  public
    constructor Create; // @addr $72FE14
    function AddHeightTileZoneItem: TXHeightTileZoneItem; // @addr $72FE50
    function GetHeightTileZoneItem(Index: Integer): TXHeightTileZoneItem; // @addr $72FE5C
    procedure Assign(Source: TPersistent); reintroduce; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $72FE84
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXAngleTileZoneItem = class(TCollectionItem) // @size $38
  public
    FMinAngle: Single; // @offset $0C
    FMaxAngle: Single; // @offset $10
    FProbability: Single; // @offset $14
    Tiles: array[TXSeasonType] of TXTileCover; // @offset $18
    procedure Assign(Source: TPersistent); reintroduce; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $72FF44
    constructor Create(Collection: TCollection); override; // @addr $72FED4
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property MinAngle: Single read FMinAngle write FMinAngle;
    property MaxAngle: Single read FMaxAngle write FMaxAngle;
    property Probability: Single read FProbability write FProbability;
  end;

  TXAngleTileZonesCollection = class(TCollection) // @size $18
  public
    constructor Create; // @addr $730054
    function GetAngleTileZoneItem(Index: Integer): TXAngleTileZoneItem; // @addr $730090
    function AddAngleTileZoneItem: TXAngleTileZoneItem; // @addr $7300B8
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $7300C4
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXPatternLocalZone = class(TObject) // @size $10
  public
    FLocalItemName: AnsiString; // @offset $04
    FLocalItem: TXTerrainLocalParamsItem; // @offset $08
    FFrequency: Single; // @offset $0C
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $730188
    destructor Destroy; override; // @addr $73015C
    constructor Create; // @addr $730114
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure Assign(Source: TXPatternLocalZone); // @unbound
  published
    property LocalItemName: AnsiString read FLocalItemName write FLocalItemName;
    property LocalItem: TXTerrainLocalParamsItem read FLocalItem write FLocalItem;
    property Frequency: Single read FFrequency write FFrequency;
  end;

  TXPatternLocalZonesList = class(TPersistentObjectList) // @size $1C
  public
    function AddPatternLocalZone: TXPatternLocalZone; // @addr $730274
    destructor Destroy; override; // @addr $730224
    function GetPatternLocalZone(Index: Integer): TXPatternLocalZone; // @addr $730250
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $73031C
    function PatternLocalZoneByName(Value: AnsiString): TXPatternLocalZone; // @addr $730294
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure SetPatternLocalZone(Index: Integer; Value: TXPatternLocalZone); // @unbound
  end;

  TXPatternCover = class(TObject) // @size $60
  public
    FPatternName: AnsiString; // @offset $04
    FName: AnsiString; // @offset $08
    FPattern: TXPattern; // @offset $0C
    FMinHeight: Single; // @offset $10
    FMaxHeight: Single; // @offset $14
    FFrequency: Single; // @offset $18
    FMaxMapCount: Integer; // @offset $1C
    FMaxBorderCount: Integer; // @offset $20
    FMinAngle: Single; // @offset $24
    FMaxAngle: Single; // @offset $28
    FMinDeltaHeight: Single; // @offset $2C
    FMaxDeltaHeight: Single; // @offset $30
    FMinObjectAngle: Single; // @offset $34
    FMaxObjectAngle: Single; // @offset $38
    FOnMap: Boolean; // @offset $3C
    FOnBorder: Boolean; // @offset $3D
    FNoIntersect: Boolean; // @offset $3E
    FNoObjectsOnBorder: Boolean; // @offset $3F
    FBorderIntersect: Boolean; // @offset $40
    FObjectAngleEnabled: Boolean; // @offset $41
    FLastStand: Boolean; // @offset $42
    FRandomAngle: Boolean; // @offset $43
    TargetMapCount: Integer; // @offset $44
    TargetBorderCount: Integer; // @offset $48
    MapPlacementCount: Integer; // @offset $4C
    BorderPlacementCount: Integer; // @offset $50
    MaxLocalFrequency: Single; // @offset $54
    FHint: AnsiString; // @offset $58
    PatternLocalZones: TXPatternLocalZonesList; // @offset $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $730498
    destructor Destroy; override; // @addr $730468
    constructor Create; // @addr $73036C
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
  published
    property PatternName: AnsiString read FPatternName write FPatternName;
    property Name: AnsiString read FName write FName;
    property Pattern: TXPattern read FPattern write FPattern;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property Frequency: Single read FFrequency write FFrequency;
    property MaxMapCount: Integer read FMaxMapCount write FMaxMapCount;
    property MaxBorderCount: Integer read FMaxBorderCount write FMaxBorderCount;
    property MinAngle: Single read FMinAngle write FMinAngle;
    property MaxAngle: Single read FMaxAngle write FMaxAngle;
    property MinDeltaHeight: Single read FMinDeltaHeight write FMinDeltaHeight;
    property MaxDeltaHeight: Single read FMaxDeltaHeight write FMaxDeltaHeight;
    property MinObjectAngle: Single read FMinObjectAngle write FMinObjectAngle;
    property MaxObjectAngle: Single read FMaxObjectAngle write FMaxObjectAngle;
    property OnMap: Boolean read FOnMap write FOnMap;
    property OnBorder: Boolean read FOnBorder write FOnBorder;
    property NoIntersect: Boolean read FNoIntersect write FNoIntersect;
    property NoObjectsOnBorder: Boolean read FNoObjectsOnBorder write FNoObjectsOnBorder;
    property BorderIntersect: Boolean read FBorderIntersect write FBorderIntersect;
    property ObjectAngleEnabled: Boolean read FObjectAngleEnabled write FObjectAngleEnabled;
    property LastStand: Boolean read FLastStand write FLastStand;
    property RandomAngle: Boolean read FRandomAngle write FRandomAngle;
    property MapCount: Integer read TargetMapCount write TargetMapCount;
    property BorderCount: Integer read TargetBorderCount write TargetBorderCount;
    property TmpMapCount: Integer read MapPlacementCount write MapPlacementCount;
    property TmpBorderCount: Integer read BorderPlacementCount write BorderPlacementCount;
    property TmpSingle: Single read MaxLocalFrequency write MaxLocalFrequency;
    property Hint: AnsiString read FHint write FHint;
    property PatternLocalZonesList: TXPatternLocalZonesList read PatternLocalZones write PatternLocalZones;
  end;

  TXPatternCoverList = class(TPersistentObjectList) // @size $1C
  public
    function AddPatternCover: TXPatternCover; // @addr $730968
    destructor Destroy; override; // @addr $730918
    function GetPatternCover(Index: Integer): TXPatternCover; // @addr $730944
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $730988
    constructor Create; override; // @addr $7308E0
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
  end;

  TXTerrainLocalParams = class(TObject) // @size $18
  public
    FItemName: AnsiString; // @offset $04
    FLocalItem: TXTerrainLocalParamsItem; // @offset $08
    FMapFrequency: Single; // @offset $0C
    FBorderFrequency: Single; // @offset $10
    FOnMap: Boolean; // @offset $14
    FOnBorder: Boolean; // @offset $15
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $730A30
    constructor Create; // @addr $7309DC
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
  published
    property ItemName: AnsiString read FItemName write FItemName;
    property LocalItem: TXTerrainLocalParamsItem read FLocalItem write FLocalItem;
    property MapFrequency: Single read FMapFrequency write FMapFrequency;
    property BorderFrequency: Single read FBorderFrequency write FBorderFrequency;
    property OnMap: Boolean read FOnMap write FOnMap;
    property OnBorder: Boolean read FOnBorder write FOnBorder;
  end;

  TXTerrainLocalPreset = class(TPersistentObjectList) // @size $2C
  public
    FName: AnsiString; // @offset $1C
    ColorRed: Integer; // @offset $20
    ColorGreen: Integer; // @offset $24
    ColorBlue: Integer; // @offset $28
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $730BB4
    function AddTerrainLocalParams: TXTerrainLocalParams; // @addr $730B94
    destructor Destroy; override; // @addr $730B44
    function GetTerrainLocalParams(Index: Integer): TXTerrainLocalParams; // @addr $730B70
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    function GetTerrainLocalParamsByName(const Value: AnsiString): TXTerrainLocalParams; // @unbound
  published
    property Name: AnsiString read FName write FName;
    property Red: Integer read ColorRed write ColorRed;
    property Green: Integer read ColorGreen write ColorGreen;
    property Blue: Integer read ColorBlue write ColorBlue;
  end;

  TXTerrainLocalPresetList = class(TPersistentObjectList) // @size $20
  public
    SelectedIndex: Integer; // @offset $1C
    function AddTerrainLocalPreset: TXTerrainLocalPreset; // @addr $730DDC
    destructor Destroy; override; // @addr $730D40
    function GetTerrainLocalPreset(Index: Integer): TXTerrainLocalPreset; // @addr $730D6C
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $730E94
    constructor Create; override; // @addr $730D04
    function GetIndexPresetByName(Value: AnsiString): Integer; // @addr $730DFC
    procedure SetCurrentName(const Value: AnsiString); // @addr $730DC4
    function CurrentPreset: TXTerrainLocalPreset; // @addr $730E7C
    function GetCurrentName: AnsiString; // @addr $730D90
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    function GetPresetByName(Value: AnsiString): TXTerrainLocalPreset; // @unbound
    procedure DeleteTerrainLocalPresetByName(Value: AnsiString); // @unbound
  published
    property CurrentIndex: Integer read SelectedIndex write SelectedIndex;
    property CurrentName: AnsiString read GetCurrentName write SetCurrentName;
  end;

  TXLightPatternItem = class(TObject) // @size $0C
  public
    FID: AnsiString; // @offset $04
    FFrequency: Single; // @offset $08
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $730F28
    constructor Create; // @addr $730EE4
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure Assign(Source: TXLightPatternItem); // @unbound
  published
    property ID: AnsiString read FID write FID;
    property Frequency: Single read FFrequency write FFrequency;
  end;

  TXLightPatternList = class(TPersistentObjectList) // @size $1C
  public
    function AddLightPattern: TXLightPatternItem; // @addr $731008
    destructor Destroy; override; // @addr $730FB8
    function GetLightPattern(Index: Integer): TXLightPatternItem; // @addr $730FE4
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $731028
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    function LightPatternByID(Value: AnsiString): TXLightPatternItem; // @unbound
  end;

  TXClimaticZoneItem = class(TCollectionItem) // @size $34
  public
    FName: AnsiString; // @offset $0C
    HeightTileZones: TXHeightTileZonesCollection; // @offset $10
    AngleTileZones: TXAngleTileZonesCollection; // @offset $14
    PatternCovers: TXPatternCoverList; // @offset $18
    LocalPresets: TXTerrainLocalPresetList; // @offset $1C
    FArmyPatterns: TXPatternFreqs; // @offset $20
    LightPatterns: array[TXSeasonType] of TXLightPatternList; // @offset $24
    procedure Assign(Source: TPersistent); reintroduce; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $731184
    constructor Create(Collection: TCollection); override; // @addr $731078
    destructor Destroy; override; // @addr $731118
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property Name: AnsiString read FName write FName;
    property HeightTileZonesCollection: TXHeightTileZonesCollection read HeightTileZones write HeightTileZones;
    property AngleTileZonesCollection: TXAngleTileZonesCollection read AngleTileZones write AngleTileZones;
    property PatternCoverList: TXPatternCoverList read PatternCovers write PatternCovers;
    property TerrainLocalPresetList: TXTerrainLocalPresetList read LocalPresets write LocalPresets;
    property ArmyPatterns: TXPatternFreqs read FArmyPatterns write FArmyPatterns;
  end;

  TXClimaticZonesCollection = class(TCollection) // @size $20
  public
    FProject: TObject; // @offset $18
    SelectedIndex: Integer; // @offset $1C
    constructor Create; // @addr $731314
    function GetClimaticZoneItem(Index: Integer): TXClimaticZoneItem; // @addr $731360
    function AddClimaticZoneItem: TXClimaticZoneItem; // @addr $7313DC
    function ClimaticZoneIndexByName(Value: AnsiString): Integer; // @addr $731414
    procedure SetCurrentIndex(Value: Integer); // @addr $731388
    function CurrentClimaticZone: TXClimaticZoneItem; // @addr $7313E8
    procedure FindTileIndicesByNames; // @addr $731498
    procedure SetLocalParamsItemsByNames; // @addr $73161C
    procedure FindPatternsByNames; // @addr $7316D4
    procedure FindPatternLocalZonesByNames; // @addr $731750
    procedure Initialize; // @addr $731818
    procedure LoadFromStream(Stream: TStream); // @addr $7318EC
    procedure LoadFromFile(FileName: AnsiString); // @addr $731854
    procedure SaveToFile(FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    function ClimaticZoneByName(Value: AnsiString): TXClimaticZoneItem; // @unbound
  published
    property Project: TObject read FProject write FProject;
    property CurrentIndex: Integer read SelectedIndex write SetCurrentIndex;
  end;

{$M+}
  TXPresetParams = class(TObject) // @size $14
  private
    FMinHeight: Single; // @offset $04
    FMaxHeight: Single; // @offset $08
    FMinAngle: Single; // @offset $0C
    FMaxAngle: Single; // @offset $10
  public
    constructor Create; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property MinAngle: Single read FMinAngle write FMinAngle;
    property MaxAngle: Single read FMaxAngle write FMaxAngle;
  end;
{$M-}

  TXPresetParamsList = class(TPersistentObjectList) // @size $1C
  public
    destructor Destroy; override; // @unbound
    function GetPresetParams(Index: Integer): TXPresetParams; // @addr $73199C
    function AddPresetParams: TXPresetParams; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

{$M+}
  TXObjectBind = class(TObject) // @size $18
  private
    FName: AnsiString; // @offset $04
    FPlayerName: AnsiString; // @offset $08
    FObjectNames: TStringList; // @offset $0C
    FDecalNames: TStringList; // @offset $10
    FPresets: TXPresetParamsList; // @offset $14
  public
    constructor Create; // @unbound
    destructor Destroy; reintroduce; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property Name: AnsiString read FName write FName;
    property PlayerName: AnsiString read FPlayerName write FPlayerName;
    property ObjectNames: TStringList read FObjectNames write FObjectNames;
    property DecalNames: TStringList read FDecalNames write FDecalNames;
    property Presets: TXPresetParamsList read FPresets write FPresets;
  end;
{$M-}

  TXObjectBindList = class(TPersistentObjectList) // @size $1C
  public
    destructor Destroy; override; // @unbound
    function GetObjectBind(Index: Integer): TXObjectBind; // @unbound
    function AddObjectBind: TXObjectBind; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

{$M+}
  TXClimaticZoneParams = class(TObject) // @size $14
  private
    FName: AnsiString; // @offset $04
    FTileNames: TStringList; // @offset $08
    FTileIndices: TIntegerList; // @offset $0C
    FPresets: TXPresetParamsList; // @offset $10
  public
    constructor Create; // @unbound
    destructor Destroy; reintroduce; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    function GetPresetByParams(MinHeight, MaxHeight, Angle: Single): Integer; // @addr $7319C0
  published
    property Name: AnsiString read FName write FName;
    property TileNames: TStringList read FTileNames write FTileNames;
    property TileIndices: TIntegerList read FTileIndices write FTileIndices;
    property Presets: TXPresetParamsList read FPresets write FPresets;
  end;
{$M-}

  TXClimaticZoneParamsList = class(TPersistentObjectList) // @size $20
  public
    FProject: TObject; // @offset $1C
    function GetClimaticZoneParams(Index: Integer): TXClimaticZoneParams; // @addr $731B48
    function AddClimaticZoneParams: TXClimaticZoneParams; // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @unbound
    procedure LoadFromStream(Stream: TStream); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure FindTileIndicesByNames; // @addr $731B6C
    procedure Initialize; // @addr $731C30
    function GetClimaticZoneIndexByParams(TileIndex: Integer): Integer; // @addr $731C38
    destructor Destroy; override; // @addr $731B1C
    constructor Create; override; // @addr $731AE0
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

uses XMapGenerator, XProject, XSeason, OSWApplicationFileIO;

{ @routine $72F3EC TXTerrainLocalParamsItem_Create }
constructor TXTerrainLocalParamsItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  Name := 'Local' + IntToStr(Collection.Count - 1);
  HillPointsDensity := 0.0008;
  MaxHillsHeight := 2e+01;
  HillsHeightFactor := 1;
  GlobalMixFactor := 0.3;
  LocalMixFactor := 0.7;
  OffsetRadius := 16;
  SmoothLevel := 0.008;
  SmoothPasses := 4;
  SmoothFactor := 1;
  MinHeight := 0;
  MaxHeight := 0;
  CriticalPointsDist := 0;
end;
{ @end $72F3EC }

{ @routine $72F4D8 TXTerrainLocalParamsItem_Assign }
procedure TXTerrainLocalParamsItem.Assign(Source: TPersistent);
begin
  if Source is TXTerrainLocalParamsItem then
  begin
    Name := TXTerrainLocalParamsItem(Source).Name;
    HillPointsDensity := TXTerrainLocalParamsItem(Source).HillPointsDensity;
    MaxHillsHeight := TXTerrainLocalParamsItem(Source).MaxHillsHeight;
    HillsHeightFactor := TXTerrainLocalParamsItem(Source).HillsHeightFactor;
    GlobalMixFactor := TXTerrainLocalParamsItem(Source).GlobalMixFactor;
    LocalMixFactor := TXTerrainLocalParamsItem(Source).LocalMixFactor;
    OffsetRadius := TXTerrainLocalParamsItem(Source).OffsetRadius;
    SmoothLevel := TXTerrainLocalParamsItem(Source).SmoothLevel;
    SmoothPasses := TXTerrainLocalParamsItem(Source).SmoothPasses;
    SmoothFactor := TXTerrainLocalParamsItem(Source).SmoothFactor;
    MinHeight := TXTerrainLocalParamsItem(Source).MinHeight;
    MaxHeight := TXTerrainLocalParamsItem(Source).MaxHeight;
    CriticalPointsDist := TXTerrainLocalParamsItem(Source).CriticalPointsDist;
  end;
end;
{ @end $72F4D8 }

{ @routine $72F54C TXTerrainLocalParamsItem_LoadFromStruct }
procedure TXTerrainLocalParamsItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', Name);
    HillPointsDensity := Node.ReadAsSingle('HillPointsDensity', 0);
    MaxHillsHeight := Node.ReadAsSingle('MaxHillsHeight', 0);
    HillsHeightFactor := Node.ReadAsSingle('HillsHeightFactor', 0);
    GlobalMixFactor := Node.ReadAsSingle('GlobalMixFactor', 0);
    LocalMixFactor := Node.ReadAsSingle('LocalMixFactor', 0);
    OffsetRadius := Node.ReadAsSingle('OffsetRadius', 0);
    SmoothLevel := Node.ReadAsSingle('SmoothLevel', 0);
    SmoothPasses := Node.ReadAsInteger('SmoothPasses', 0);
    SmoothFactor := Node.ReadAsSingle('SmoothFactor', SmoothFactor);
    MinHeight := Node.ReadAsSingle('MinHeight', 0);
    MaxHeight := Node.ReadAsSingle('MaxHeight', 0);
    CriticalPointsDist := Node.ReadAsSingle('CriticalPointsDist', CriticalPointsDist);
  end;
end;
{ @end $72F54C }

procedure TXTerrainLocalParamsItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.WriteAsString('Name', Name);
  Node.WriteAsSingle('HillPointsDensity', HillPointsDensity);
  Node.WriteAsSingle('MaxHillsHeight', MaxHillsHeight);
  Node.WriteAsSingle('HillsHeightFactor', HillsHeightFactor);
  Node.WriteAsSingle('GlobalMixFactor', GlobalMixFactor);
  Node.WriteAsSingle('LocalMixFactor', LocalMixFactor);
  Node.WriteAsSingle('OffsetRadius', OffsetRadius);
  Node.WriteAsSingle('SmoothLevel', SmoothLevel);
  Node.WriteAsInteger('SmoothPasses', SmoothPasses);
  Node.WriteAsSingle('SmoothFactor', SmoothFactor);
  Node.WriteAsSingle('MinHeight', MinHeight);
  Node.WriteAsSingle('MaxHeight', MaxHeight);
  Node.WriteAsSingle('CriticalPointsDist', CriticalPointsDist);
end;

{ @routine $72F7B8 TXTerrainLocalParamsCollection_Create }
constructor TXTerrainLocalParamsCollection.Create;
begin
  inherited Create(TXTerrainLocalParamsItem);
end;
{ @end $72F7B8 }

{ @routine $72F7F4 TXTerrainLocalParamsCollection_GetTerrainParamsItem }
function TXTerrainLocalParamsCollection.GetTerrainParamsItem(Index: Integer): TXTerrainLocalParamsItem;
begin
  Result := TXTerrainLocalParamsItem(Items[Index]);
end;
{ @end $72F7F4 }

{ @routine $72F808 TXTerrainLocalParamsCollection_Notify }
procedure TXTerrainLocalParamsCollection.Notify(Item: TCollectionItem; Action: TCollectionNotification);
begin
  inherited;
  if MapGenerator <> nil then
    with TXMapGenerator(MapGenerator) do
      if (Count <> High(ZoneMinHeight)) or (Count <> High(ZoneMaxHeight)) then
      begin
        SetLength(ZoneMinHeight, Count);
        SetLength(ZoneMaxHeight, Count);
      end;
end;
{ @end $72F808 }

{ @routine $72F894 TXTerrainLocalParamsCollection_Assign }
procedure TXTerrainLocalParamsCollection.Assign(Source: TPersistent);
begin
  if Source is TXTerrainLocalParamsCollection then inherited Assign(Source);
end;
{ @end $72F894 }

{ @routine $72F8B8 TXTerrainLocalParamsCollection_AddTerrainParamsItem }
function TXTerrainLocalParamsCollection.AddTerrainParamsItem: TXTerrainLocalParamsItem;
begin
  Result := TXTerrainLocalParamsItem(Add);
end;
{ @end $72F8B8 }

{ @routine $72F8C4 TXTerrainLocalParamsCollection_IndexOf }
function TXTerrainLocalParamsCollection.IndexOf(Value: TXTerrainLocalParamsItem): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if Value = GetTerrainParamsItem(I) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $72F8C4 }

{ @routine $72F904 TXTerrainLocalParamsCollection_GetItemByName }
function TXTerrainLocalParamsCollection.GetItemByName(const Value: AnsiString): TXTerrainLocalParamsItem;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetTerrainParamsItem(I).Name, Value) then
    begin
      Result := GetTerrainParamsItem(I);
      Break;
    end;
end;
{ @end $72F904 }

function TXTerrainLocalParamsCollection.GetIndexByName(const Value: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(GetTerrainParamsItem(I).Name, Value) then
    begin
      Result := I;
      Break;
    end;
end;

{ @routine $72F958 TXTerrainLocalParamsCollection_LoadFromFile }
procedure TXTerrainLocalParamsCollection.LoadFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(FileName) then
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
end;
{ @end $72F958 }

{ @routine $72F9B8 TXTerrainLocalParamsCollection_LoadFromStream }
procedure TXTerrainLocalParamsCollection.LoadFromStream(Stream: TStream);
var Parser: TOSWParserEx; Node: TOSWParserStruct; Item: TXTerrainLocalParamsItem; I: Integer;
begin
  Clear;
  if not (Assigned(Stream)) then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  Node := Node.GetChild('LocalTerrainParams');
  if Assigned(Node) then
    for I := 0 to Node.GetCount - 1 do
    begin
      Item := AddTerrainParamsItem;
      Item.LoadFromStruct(Node.GetChildByIndex(I));
    end;
  Parser.Free;
end;
{ @end $72F9B8 }

procedure TXTerrainLocalParamsCollection.SaveToFile(const FileName: AnsiString);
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

procedure TXTerrainLocalParamsCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  Node := Node.AddChild('LocalTerrainParams');
  for I := 0 to Count - 1 do
    GetTerrainParamsItem(I).SaveToStruct(Node.AddChild('*'));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $72FA68 TXTileCoverItem_Create }
constructor TXTileCoverItem.Create(Collection: TCollection);
var Season: TXSeasonType;
begin
  inherited Create(Collection);
  Frequency := 0;
  for Season := Low(TXSeasonType) to High(TXSeasonType) do
  begin
    Tiles[Season].Index := -1;
    Tiles[Season].Name := '';
  end;
end;
{ @end $72FA68 }

procedure TXTileCoverItem.Assign(Source: TPersistent);
var
  Season: TXSeasonType;
begin
  if Source is TXTileCoverItem then
  begin
    Frequency := TXTileCoverItem(Source).Frequency;
    for Season := Low(TXSeasonType) to High(TXSeasonType) do
    begin
      Tiles[Season].Index := TXTileCoverItem(Source).Tiles[Season].Index;
      Tiles[Season].Name := TXTileCoverItem(Source).Tiles[Season].Name;
    end;
  end;
end;

{ @routine $72FACC TXTileCoverItem_LoadFromStruct }
procedure TXTileCoverItem.LoadFromStruct(Node: TOSWParserStruct);
var Season: TXSeasonType;
begin
  if Assigned(Node) then
  begin
    Frequency := Node.ReadAsSingle('Frequency', 0);
    for Season := Low(TXSeasonType) to High(TXSeasonType) do
      Tiles[Season].Name := Node.ReadAsString(SeasonTypesAsString(Season) + 'tilename', '');
  end;
end;
{ @end $72FACC }

procedure TXTileCoverItem.SaveToStruct(Node: TOSWParserStruct);
var
  Season: TXSeasonType;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsSingle('Frequency', Frequency);
    for Season := Low(TXSeasonType) to High(TXSeasonType) do
      Node.WriteAsString(SeasonTypesAsString(Season) + 'tilename', Tiles[Season].Name);
  end;
end;

{ @routine $72FB90 TXTileCoverCollection_Create }
constructor TXTileCoverCollection.Create;
begin
  inherited Create(TXTileCoverItem);
end;
{ @end $72FB90 }

procedure TXTileCoverCollection.Assign(Source: TPersistent);
var
  I: Integer;
begin
  if Source is TXTileCoverCollection then
    for I := 0 to Count - 1 do
      GetTileCoverItem(I).Assign(TXTileCoverCollection(Source).GetTileCoverItem(I));
end;

{ @routine $72FBCC TXTileCoverCollection_AddTileCoverItem }
function TXTileCoverCollection.AddTileCoverItem: TXTileCoverItem;
begin
  Result := TXTileCoverItem(Add);
end;
{ @end $72FBCC }

{ @routine $72FBD8 TXTileCoverCollection_GetTileCoverItem }
function TXTileCoverCollection.GetTileCoverItem(Index: Integer): TXTileCoverItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXTileCoverItem(Items[Index])
  else Result := nil;
end;
{ @end $72FBD8 }

{ @routine $72FC00 TXTileCoverCollection_LoadFromStruct }
procedure TXTileCoverCollection.LoadFromStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
  Item: TXTileCoverItem;
begin
  if Node = nil then Exit;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddTileCoverItem;
    Child := Node.GetChildByIndex(I);
    Item.LoadFromStruct(Child);
  end;
end;
{ @end $72FC00 }

procedure TXTileCoverCollection.SaveToStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
begin
  if Node = nil then Exit;
  for I := 0 to Count - 1 do
  begin
    Child := Node.AddChild('*');
    GetTileCoverItem(I).SaveToStruct(Child);
  end;
end;

{ @routine $72FC48 TXHeightTileZoneItem_Create }
constructor TXHeightTileZoneItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  Name := 'HeightZone' + IntToStr(Collection.Count - 1);
  MinHeight := 0;
  MaxHeight := 0;
  Tiles := TXTileCoverCollection.Create;
end;
{ @end $72FC48 }

{ @routine $72FD04 TXHeightTileZoneItem_Destroy }
destructor TXHeightTileZoneItem.Destroy;
begin
  Tiles.Destroy;
  inherited Destroy;
end;
{ @end $72FD04 }

procedure TXHeightTileZoneItem.Assign(Source: TPersistent);
begin
  if Source is TXHeightTileZoneItem then
  begin
    Name := TXHeightTileZoneItem(Source).Name;
    MinHeight := TXHeightTileZoneItem(Source).MinHeight;
    MaxHeight := TXHeightTileZoneItem(Source).MaxHeight;
    Tiles.Assign(TXHeightTileZoneItem(Source).Tiles);
  end;
end;

{ @routine $72FD34 TXHeightTileZoneItem_LoadFromStruct }
procedure TXHeightTileZoneItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', Name);
    MinHeight := Node.ReadAsSingle('MinHeight', 0);
    MaxHeight := Node.ReadAsSingle('MaxHeight', 0);
    Tiles.LoadFromStruct(Node.GetChild('Tiles'));
  end;
end;
{ @end $72FD34 }

procedure TXHeightTileZoneItem.SaveToStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
begin
  if Node = nil then Exit;
  Node.WriteAsString('Name', Name);
  Node.WriteAsSingle('MinHeight', MinHeight);
  Node.WriteAsSingle('MaxHeight', MaxHeight);
  Child := Node.AddChild('Tiles');
  Tiles.SaveToStruct(Child);
end;

{ @routine $72FE14 TXHeightTileZonesCollection_Create }
constructor TXHeightTileZonesCollection.Create;
begin
  inherited Create(TXHeightTileZoneItem);
end;
{ @end $72FE14 }

procedure TXHeightTileZonesCollection.Assign(Source: TPersistent);
begin
  if Source is TXHeightTileZonesCollection then inherited Assign(Source);
end;

{ @routine $72FE50 TXHeightTileZonesCollection_AddHeightTileZoneItem }
function TXHeightTileZonesCollection.AddHeightTileZoneItem: TXHeightTileZoneItem;
begin
  Result := TXHeightTileZoneItem(Add);
end;
{ @end $72FE50 }

{ @routine $72FE5C TXHeightTileZonesCollection_GetHeightTileZoneItem }
function TXHeightTileZonesCollection.GetHeightTileZoneItem(Index: Integer): TXHeightTileZoneItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXHeightTileZoneItem(Items[Index])
  else Result := nil;
end;
{ @end $72FE5C }

{ @routine $72FE84 TXHeightTileZonesCollection_LoadFromStruct }
procedure TXHeightTileZonesCollection.LoadFromStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
  Item: TXHeightTileZoneItem;
begin
  if Node = nil then Exit;
  if Node.GetCount > 0 then
    for I := 0 to Node.GetCount - 1 do
    begin
      Child := Node.GetChildByIndex(I);
      Item := AddHeightTileZoneItem;
      Item.LoadFromStruct(Child);
    end;
end;
{ @end $72FE84 }

procedure TXHeightTileZonesCollection.SaveToStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
begin
  if Node = nil then Exit;
  for I := 0 to Count - 1 do
  begin
    Child := Node.AddChild('*');
    GetHeightTileZoneItem(I).SaveToStruct(Child);
  end;
end;

{ @routine $72FED4 TXAngleTileZoneItem_Create }
constructor TXAngleTileZoneItem.Create(Collection: TCollection);
var Season: TXSeasonType;
begin
  inherited Create(Collection);
  MinAngle := 0;
  MaxAngle := 0;
  Probability := 1;
  for Season := Low(TXSeasonType) to High(TXSeasonType) do
  begin
    Tiles[Season].Index := -1;
    Tiles[Season].Name := '';
  end;
end;
{ @end $72FED4 }

procedure TXAngleTileZoneItem.Assign(Source: TPersistent);
var
  Season: TXSeasonType;
begin
  if Source is TXAngleTileZoneItem then
  begin
    MinAngle := TXAngleTileZoneItem(Source).MinAngle;
    MaxAngle := TXAngleTileZoneItem(Source).MaxAngle;
    Probability := TXAngleTileZoneItem(Source).Probability;
    for Season := Low(TXSeasonType) to High(TXSeasonType) do
    begin
      Tiles[Season].Index := TXAngleTileZoneItem(Source).Tiles[Season].Index;
      Tiles[Season].Name := TXAngleTileZoneItem(Source).Tiles[Season].Name;
    end;
  end;
end;

{ @routine $72FF44 TXAngleTileZoneItem_LoadFromStruct }
procedure TXAngleTileZoneItem.LoadFromStruct(Node: TOSWParserStruct);
var Season: TXSeasonType;
begin
  if Assigned(Node) then
  begin
    MinAngle := Node.ReadAsSingle('MinAngle', 0);
    MaxAngle := Node.ReadAsSingle('MaxAngle', 0);
    Probability := Node.ReadAsSingle('Probability', 0);
    for Season := Low(TXSeasonType) to High(TXSeasonType) do
      Tiles[Season].Name := Node.ReadAsString(SeasonTypesAsString(Season) + 'tilename', '');
  end;
end;
{ @end $72FF44 }

procedure TXAngleTileZoneItem.SaveToStruct(Node: TOSWParserStruct);
var
  Season: TXSeasonType;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsSingle('MinAngle', MinAngle);
    Node.WriteAsSingle('MaxAngle', MaxAngle);
    Node.WriteAsSingle('Probability', Probability);
    for Season := Low(TXSeasonType) to High(TXSeasonType) do
      Node.WriteAsString(SeasonTypesAsString(Season) + 'tilename', Tiles[Season].Name);
  end;
end;

{ @routine $730054 TXAngleTileZonesCollection_Create }
constructor TXAngleTileZonesCollection.Create;
begin
  inherited Create(TXAngleTileZoneItem);
end;
{ @end $730054 }

{ @routine $730090 TXAngleTileZonesCollection_GetAngleTileZoneItem }
function TXAngleTileZonesCollection.GetAngleTileZoneItem(Index: Integer): TXAngleTileZoneItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXAngleTileZoneItem(Items[Index])
  else Result := nil;
end;
{ @end $730090 }

{ @routine $7300B8 TXAngleTileZonesCollection_AddAngleTileZoneItem }
function TXAngleTileZonesCollection.AddAngleTileZoneItem: TXAngleTileZoneItem;
begin
  Result := TXAngleTileZoneItem(Add);
end;
{ @end $7300B8 }

{ @routine $7300C4 TXAngleTileZonesCollection_LoadFromStruct }
procedure TXAngleTileZonesCollection.LoadFromStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  Item: TXAngleTileZoneItem;
  I: Integer;
begin
  if Node = nil then Exit;
  Clear;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddAngleTileZoneItem;
    Child := Node.GetChildByIndex(I);
    Item.LoadFromStruct(Child);
  end;
end;
{ @end $7300C4 }

procedure TXAngleTileZonesCollection.SaveToStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
begin
  if Node = nil then Exit;
  for I := 0 to Count - 1 do
  begin
    Child := Node.AddChild('*');
    GetAngleTileZoneItem(I).SaveToStruct(Child);
  end;
end;

{ @routine $730114 TXPatternLocalZone_Create }
constructor TXPatternLocalZone.Create;
begin
  inherited Create;
  LocalItemName := '';
  LocalItem := nil;
  Frequency := 0;
end;
{ @end $730114 }

{ @routine $73015C TXPatternLocalZone_Destroy }
destructor TXPatternLocalZone.Destroy;
begin
  LocalItem := nil;
  inherited Destroy;
end;
{ @end $73015C }

procedure TXPatternLocalZone.Assign(Source: TXPatternLocalZone);
begin
  LocalItemName := Source.LocalItemName;
  LocalItem := Source.LocalItem;
  Frequency := Source.Frequency;
end;

{ @routine $730188 TXPatternLocalZone_LoadFromStruct }
procedure TXPatternLocalZone.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    LocalItemName := Node.ReadAsString('LocalItemName', '');
    Frequency := Node.ReadAsSingle('Frequency', 0);
  end;
end;
{ @end $730188 }

procedure TXPatternLocalZone.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.WriteAsString('LocalItemName', LocalItemName);
  Node.WriteAsSingle('Frequency', Frequency);
end;

{ @routine $730224 TXPatternLocalZonesList_Destroy }
destructor TXPatternLocalZonesList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $730224 }

{ @routine $730250 TXPatternLocalZonesList_GetPatternLocalZone }
function TXPatternLocalZonesList.GetPatternLocalZone(Index: Integer): TXPatternLocalZone;
begin
  if (Index > -1) and (Index < Count) then Result := TXPatternLocalZone(Items[Index])
  else Result := nil;
end;
{ @end $730250 }

procedure TXPatternLocalZonesList.SetPatternLocalZone(Index: Integer; Value: TXPatternLocalZone);
begin
  if (Index > -1) and (Index < Count) then
    GetPatternLocalZone(Index).Assign(Value);
end;

{ @routine $730274 TXPatternLocalZonesList_AddPatternLocalZone }
function TXPatternLocalZonesList.AddPatternLocalZone: TXPatternLocalZone;
begin
  Result := TXPatternLocalZone.Create;
  Add(Result);
end;
{ @end $730274 }

{ @routine $730294 TXPatternLocalZonesList_PatternLocalZoneByName }
function TXPatternLocalZonesList.PatternLocalZoneByName(Value: AnsiString): TXPatternLocalZone;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetPatternLocalZone(I).LocalItemName, Value) then
    begin
      Result := GetPatternLocalZone(I);
      Break;
    end;
end;
{ @end $730294 }

{ @routine $73031C TXPatternLocalZonesList_LoadFromStruct }
procedure TXPatternLocalZonesList.LoadFromStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
  Item: TXPatternLocalZone;
begin
  if Node = nil then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Child := Node.GetChildByIndex(I);
    Item := AddPatternLocalZone;
    Item.LoadFromStruct(Child);
  end;
end;
{ @end $73031C }

procedure TXPatternLocalZonesList.SaveToStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
begin
  if Assigned(Node) then
  begin
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetPatternLocalZone(I).SaveToStruct(Child);
    end;
  end;
end;

{ @routine $73036C TXPatternCover_Create }
constructor TXPatternCover.Create;
begin
  inherited Create;
  PatternName := '';
  Name := 'Pattern item';
  Pattern := nil;
  MinHeight := 0;
  MaxHeight := 0;
  Frequency := 0;
  MaxMapCount := High(Integer);
  MaxBorderCount := High(Integer);
  MinAngle := 0;
  MaxAngle := 9e+01;
  MinDeltaHeight := -1e+02;
  MaxDeltaHeight := 1e+02;
  MinObjectAngle := 0;
  MaxObjectAngle := 9e+01;
  OnMap := True;
  OnBorder := False;
  NoIntersect := False;
  NoObjectsOnBorder := False;
  BorderIntersect := True;
  ObjectAngleEnabled := False;
  LastStand := False;
  RandomAngle := True;
  TargetMapCount := 0;
  TargetBorderCount := 0;
  MapPlacementCount := 0;
  BorderPlacementCount := 0;
  MaxLocalFrequency := 0;
  Hint := '';
  PatternLocalZones := TXPatternLocalZonesList.Create;
end;
{ @end $73036C }

{ @routine $730468 TXPatternCover_Destroy }
destructor TXPatternCover.Destroy;
begin
  PatternLocalZones.Destroy;
  inherited Destroy;
end;
{ @end $730468 }

{ @routine $730498 TXPatternCover_LoadFromStruct }
function TXPatternCover.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var MaxCount: Integer;
begin
  if Assigned(Node) then
  begin
    PatternName := Node.ReadAsString('PatternName', '');
    Name := Node.ReadAsString('Name', Name);
    MinHeight := Node.ReadAsSingle('MinHeight', 0);
    MaxHeight := Node.ReadAsSingle('MaxHeight', 0);
    Frequency := Node.ReadAsSingle('Frequency', 0);
    MaxCount := Node.ReadAsInteger('MaxCount', 0);
    MaxMapCount := Node.ReadAsInteger('MaxMapCount', 0);
    MaxBorderCount := Node.ReadAsInteger('MaxBorderCount', 0);
    MinAngle := Node.ReadAsSingle('MinAngle', 0);
    MaxAngle := Node.ReadAsSingle('MaxAngle', 0);
    MinDeltaHeight := Node.ReadAsSingle('MinDeltaHeight', MinDeltaHeight);
    MaxDeltaHeight := Node.ReadAsSingle('MaxDeltaHeight', MaxDeltaHeight);
    MinObjectAngle := Node.ReadAsSingle('MinObjectAngle', MinObjectAngle);
    MaxObjectAngle := Node.ReadAsSingle('MaxObjectAngle', MaxObjectAngle);
    OnMap := Node.ReadAsBoolean('OnMap', False);
    OnBorder := Node.ReadAsBoolean('OnBorder', False);
    NoIntersect := Node.ReadAsBoolean('NoIntersect', False);
    NoObjectsOnBorder := Node.ReadAsBoolean('NoObjectsOnBorder', False);
    BorderIntersect := Node.ReadAsBoolean('BorderIntersect', True);
    ObjectAngleEnabled := Node.ReadAsBoolean('ObjectAngleEnabled', False);
    LastStand := Node.ReadAsBoolean('LastStand', False);
    RandomAngle := Node.ReadAsBoolean('RandomAngle', True);
    Hint := Node.ReadAsString('Hint', Hint);
    PatternLocalZones.LoadFromStruct(Node.GetChild('Pattern Local Zones'));
    if OnBorder and (MaxBorderCount = 0) then MaxBorderCount := MaxCount;
    if OnMap and (MaxMapCount = 0) then MaxMapCount := MaxCount;
    Result := True;
  end
  else Result := False;
end;
{ @end $730498 }

function TXPatternCover.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Child: TOSWParserStruct;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('PatternName', PatternName);
    Node.WriteAsString('Name', Name);
    Node.WriteAsSingle('MinHeight', MinHeight);
    Node.WriteAsSingle('MaxHeight', MaxHeight);
    Node.WriteAsSingle('Frequency', Frequency);
    Node.WriteAsInteger('MaxMapCount', MaxMapCount);
    Node.WriteAsInteger('MaxBorderCount', MaxBorderCount);
    Node.WriteAsSingle('MinAngle', MinAngle);
    Node.WriteAsSingle('MaxAngle', MaxAngle);
    Node.WriteAsSingle('MinDeltaHeight', MinDeltaHeight);
    Node.WriteAsSingle('MaxDeltaHeight', MaxDeltaHeight);
    Node.WriteAsSingle('MinObjectAngle', MinObjectAngle);
    Node.WriteAsSingle('MaxObjectAngle', MaxObjectAngle);
    Node.WriteAsBoolean('OnMap', OnMap);
    Node.WriteAsBoolean('OnBorder', OnBorder);
    Node.WriteAsBoolean('NoIntersect', NoIntersect);
    Node.WriteAsBoolean('NoObjectsOnBorder', NoObjectsOnBorder);
    Node.WriteAsBoolean('BorderIntersect', BorderIntersect);
    Node.WriteAsBoolean('ObjectAngleEnabled', ObjectAngleEnabled);
    Node.WriteAsBoolean('LastStand', LastStand);
    Node.WriteAsBoolean('RandomAngle', RandomAngle);
    Node.WriteAsString('Hint', Hint);
    Child := Node.AddChild('Pattern Local Zones');
    PatternLocalZones.SaveToStruct(Child);
    Result := True;
  end
  else
    Result := False;
end;

{ @routine $7308E0 TXPatternCoverList_Create }
constructor TXPatternCoverList.Create;
begin
  inherited Create;
end;
{ @end $7308E0 }

{ @routine $730918 TXPatternCoverList_Destroy }
destructor TXPatternCoverList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $730918 }

{ @routine $730944 TXPatternCoverList_GetPatternCover }
function TXPatternCoverList.GetPatternCover(Index: Integer): TXPatternCover;
begin
  if (Index > -1) and (Index < Count) then Result := TXPatternCover(Items[Index])
  else Result := nil;
end;
{ @end $730944 }

{ @routine $730968 TXPatternCoverList_AddPatternCover }
function TXPatternCoverList.AddPatternCover: TXPatternCover;
begin
  Result := TXPatternCover.Create;
  Add(Result);
end;
{ @end $730968 }

{ @routine $730988 TXPatternCoverList_LoadFromStruct }
function TXPatternCoverList.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Item: TXPatternCover;
  Child: TOSWParserStruct;
  I: Integer;
begin
  if Assigned(Node) then
  begin
    Clean;
    for I := 0 to Node.GetCount - 1 do
    begin
      Child := Node.GetChildByIndex(I);
      Item := AddPatternCover;
      Item.LoadFromStruct(Child);
    end;
    Result := True;
  end
  else Result := False;
end;
{ @end $730988 }

function TXPatternCoverList.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Child: TOSWParserStruct;
  I: Integer;
  Item: TXPatternCover;
begin
  if Assigned(Node) then
  begin
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      Item := GetPatternCover(I);
      Item.SaveToStruct(Child);
    end;
    Result := True;
  end
  else
    Result := False;
end;

{ @routine $7309DC TXTerrainLocalParams_Create }
constructor TXTerrainLocalParams.Create;
begin
  inherited Create;
  ItemName := '';
  LocalItem := nil;
  MapFrequency := 0;
  BorderFrequency := 0;
  OnMap := True;
  OnBorder := True;
end;
{ @end $7309DC }

{ @routine $730A30 TXTerrainLocalParams_LoadFromStruct }
function TXTerrainLocalParams.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    ItemName := Node.ReadAsString('ItemName', '');
    MapFrequency := Node.ReadAsSingle('MapFrequency', 0);
    BorderFrequency := Node.ReadAsSingle('BorderFrequency', 0);
    OnMap := Node.ReadAsBoolean('OnMap', False);
    OnBorder := Node.ReadAsBoolean('OnBorder', False);
    Result := True;
  end
  else Result := False;
end;
{ @end $730A30 }

function TXTerrainLocalParams.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ItemName', ItemName);
    Node.WriteAsSingle('MapFrequency', MapFrequency);
    Node.WriteAsSingle('BorderFrequency', BorderFrequency);
    Node.WriteAsBoolean('OnMap', OnMap);
    Node.WriteAsBoolean('OnBorder', OnBorder);
    Result := True;
  end
  else
    Result := False;
end;

{ @routine $730B44 TXTerrainLocalPreset_Destroy }
destructor TXTerrainLocalPreset.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $730B44 }

{ @routine $730B70 TXTerrainLocalPreset_GetTerrainLocalParams }
function TXTerrainLocalPreset.GetTerrainLocalParams(Index: Integer): TXTerrainLocalParams;
begin
  if (Index > -1) and (Index < Count) then Result := TXTerrainLocalParams(Items[Index])
  else Result := nil;
end;
{ @end $730B70 }

{ @routine $730B94 TXTerrainLocalPreset_AddTerrainLocalParams }
function TXTerrainLocalPreset.AddTerrainLocalParams: TXTerrainLocalParams;
begin
  Result := TXTerrainLocalParams.Create;
  Add(Result);
end;
{ @end $730B94 }

function TXTerrainLocalPreset.GetTerrainLocalParamsByName(const Value: AnsiString): TXTerrainLocalParams;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetTerrainLocalParams(I).ItemName, Value) then
    begin
      Result := GetTerrainLocalParams(I);
      Break;
    end;
end;

{ @routine $730BB4 TXTerrainLocalPreset_LoadFromStruct }
procedure TXTerrainLocalPreset.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXTerrainLocalParams;
  Child, ItemNode: TOSWParserStruct;
  I: Integer;
begin
  if Node = nil then Exit;
  Clean;
  Name := Node.ReadAsString('Name', '');
  ColorRed := Node.ReadAsInteger('Color.Red', 0);
  ColorGreen := Node.ReadAsInteger('Color.Green', 0);
  ColorBlue := Node.ReadAsInteger('Color.Blue', 0);
  Child := Node.GetChild('LocalParams');
  if Child = nil then Exit;
  for I := 0 to Child.GetCount - 1 do
  begin
    ItemNode := Child.GetChildByIndex(I);
    Item := AddTerrainLocalParams;
    Item.LoadFromStruct(ItemNode);
  end;
end;
{ @end $730BB4 }

procedure TXTerrainLocalPreset.SaveToStruct(Node: TOSWParserStruct);
var
  Item: TXTerrainLocalParams;
  Children, Child: TOSWParserStruct;
  I: Integer;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('Name', Name);
    // The preset writer reads these keys with the current channels as defaults.
    Node.ReadAsInteger('Color.Red', ColorRed);
    Node.ReadAsInteger('Color.Green', ColorGreen);
    Node.ReadAsInteger('Color.Blue', ColorBlue);
    Children := Node.AddChild('LocalParams');
    for I := 0 to Count - 1 do
    begin
      Child := Children.AddChild('*');
      Item := GetTerrainLocalParams(I);
      Item.SaveToStruct(Child);
    end;
  end;
end;

{ @routine $730D04 TXTerrainLocalPresetList_Create }
constructor TXTerrainLocalPresetList.Create;
begin
  inherited Create;
  SelectedIndex := -1;
end;
{ @end $730D04 }

{ @routine $730D40 TXTerrainLocalPresetList_Destroy }
destructor TXTerrainLocalPresetList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $730D40 }

{ @routine $730D6C TXTerrainLocalPresetList_GetTerrainLocalPreset }
function TXTerrainLocalPresetList.GetTerrainLocalPreset(Index: Integer): TXTerrainLocalPreset;
begin
  if (Index > -1) and (Index < Count) then Result := TXTerrainLocalPreset(Items[Index])
  else Result := nil;
end;
{ @end $730D6C }

{ @routine $730D90 TXTerrainLocalPresetList_GetCurrentName }
function TXTerrainLocalPresetList.GetCurrentName: AnsiString;
begin
  if (SelectedIndex > -1) and (SelectedIndex < Count) then Result := GetTerrainLocalPreset(SelectedIndex).Name
  else Result := '';
end;
{ @end $730D90 }

{ @routine $730DC4 TXTerrainLocalPresetList_SetCurrentName }
procedure TXTerrainLocalPresetList.SetCurrentName(const Value: AnsiString);
var I: Integer;
begin
  I := GetIndexPresetByName(Value);
  if (I >= 0) and (I < Count) then SelectedIndex := I;
end;
{ @end $730DC4 }

{ @routine $730DDC TXTerrainLocalPresetList_AddTerrainLocalPreset }
function TXTerrainLocalPresetList.AddTerrainLocalPreset: TXTerrainLocalPreset;
begin
  Result := TXTerrainLocalPreset.Create;
  Add(Result);
end;
{ @end $730DDC }

procedure TXTerrainLocalPresetList.DeleteTerrainLocalPresetByName(Value: AnsiString);
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
    if SameText(GetTerrainLocalPreset(I).Name, Value) then
    begin
      DeleteAndFree(I);
      Break;
    end;
end;

function TXTerrainLocalPresetList.GetPresetByName(Value: AnsiString): TXTerrainLocalPreset;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetTerrainLocalPreset(I).Name, Value) then
    begin
      Result := GetTerrainLocalPreset(I);
      Break;
    end;
end;

{ @routine $730DFC TXTerrainLocalPresetList_GetIndexPresetByName }
function TXTerrainLocalPresetList.GetIndexPresetByName(Value: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(GetTerrainLocalPreset(I).Name, Value) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $730DFC }

{ @routine $730E7C TXTerrainLocalPresetList_CurrentPreset }
function TXTerrainLocalPresetList.CurrentPreset: TXTerrainLocalPreset;
begin
  if (SelectedIndex > -1) and (SelectedIndex < Count) then Result := GetTerrainLocalPreset(SelectedIndex)
  else Result := nil;
end;
{ @end $730E7C }

{ @routine $730E94 TXTerrainLocalPresetList_LoadFromStruct }
procedure TXTerrainLocalPresetList.LoadFromStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
  Item: TXTerrainLocalPreset;
begin
  if Node = nil then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Child := Node.GetChildByIndex(I);
    Item := AddTerrainLocalPreset;
    Item.LoadFromStruct(Child);
  end;
end;
{ @end $730E94 }

procedure TXTerrainLocalPresetList.SaveToStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
begin
  if Assigned(Node) then
  begin
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetTerrainLocalPreset(I).SaveToStruct(Child);
    end;
  end;
end;

{ @routine $730EE4 TXLightPatternItem_Create }
constructor TXLightPatternItem.Create;
begin
  inherited Create;
  ID := '';
  Frequency := 0;
end;
{ @end $730EE4 }

procedure TXLightPatternItem.Assign(Source: TXLightPatternItem);
begin
  ID := Source.ID;
  Frequency := Source.Frequency;
end;

{ @routine $730F28 TXLightPatternItem_LoadFromStruct }
procedure TXLightPatternItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    ID := Node.ReadAsString('ID', '');
    Frequency := Node.ReadAsSingle('Frequency', 0);
  end;
end;
{ @end $730F28 }

procedure TXLightPatternItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.WriteAsString('ID', ID);
  Node.WriteAsSingle('Frequency', Frequency);
end;

{ @routine $730FB8 TXLightPatternList_Destroy }
destructor TXLightPatternList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $730FB8 }

{ @routine $730FE4 TXLightPatternList_GetLightPattern }
function TXLightPatternList.GetLightPattern(Index: Integer): TXLightPatternItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXLightPatternItem(Items[Index])
  else Result := nil;
end;
{ @end $730FE4 }

{ @routine $731008 TXLightPatternList_AddLightPattern }
function TXLightPatternList.AddLightPattern: TXLightPatternItem;
begin
  Result := TXLightPatternItem.Create;
  Add(Result);
end;
{ @end $731008 }

function TXLightPatternList.LightPatternByID(Value: AnsiString): TXLightPatternItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetLightPattern(I).ID = Value then
    begin
      Result := GetLightPattern(I);
      Break;
    end;
end;

{ @routine $731028 TXLightPatternList_LoadFromStruct }
procedure TXLightPatternList.LoadFromStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  Item: TXLightPatternItem;
  I: Integer;
begin
  if Node = nil then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddLightPattern;
    Child := Node.GetChildByIndex(I);
    Item.LoadFromStruct(Child);
  end;
end;
{ @end $731028 }

procedure TXLightPatternList.SaveToStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
begin
  if Assigned(Node) then
  begin
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetLightPattern(I).SaveToStruct(Child);
    end;
  end;
end;

{ @routine $731078 TXClimaticZoneItem_Create }
constructor TXClimaticZoneItem.Create(Collection: TCollection);
var Season: TXSeasonType;
begin
  inherited Create(Collection);
  Name := '';
  HeightTileZones := TXHeightTileZonesCollection.Create;
  AngleTileZones := TXAngleTileZonesCollection.Create;
  PatternCovers := TXPatternCoverList.Create;
  LocalPresets := TXTerrainLocalPresetList.Create;
  for Season := Low(TXSeasonType) to High(TXSeasonType) do
    LightPatterns[Season] := TXLightPatternList.Create;
end;
{ @end $731078 }

{ @routine $731118 TXClimaticZoneItem_Destroy }
destructor TXClimaticZoneItem.Destroy;
var Season: TXSeasonType;
begin
  HeightTileZones.Destroy;
  AngleTileZones.Destroy;
  PatternCovers.Destroy;
  LocalPresets.Destroy;
  for Season := Low(TXSeasonType) to High(TXSeasonType) do LightPatterns[Season].Destroy;
  inherited Destroy;
end;
{ @end $731118 }

procedure TXClimaticZoneItem.Assign(Source: TPersistent);
begin
  if Source is TXClimaticZoneItem then
  begin
    Name := TXClimaticZoneItem(Source).Name;
    HeightTileZones.Assign(TXClimaticZoneItem(Source).HeightTileZones);
    AngleTileZones.Assign(TXClimaticZoneItem(Source).AngleTileZones);
  end;
end;

{ @routine $731184 TXClimaticZoneItem_LoadFromStruct }
procedure TXClimaticZoneItem.LoadFromStruct(Node: TOSWParserStruct);
var Child: TOSWParserStruct; Season: TXSeasonType;
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', '');
    Child := Node.GetChild('HeightTileZones');
    HeightTileZones.LoadFromStruct(Child);
    Child := Node.GetChild('AngleTileZones');
    AngleTileZones.LoadFromStruct(Child);
    Child := Node.GetChild('PatternCovers');
    PatternCovers.LoadFromStruct(Child);
    Child := Node.GetChild('LocalPresets');
    LocalPresets.LoadFromStruct(Child);
    Child := Node.GetChild('LightPatterns');
    if Assigned(Child) then
      for Season := Low(TXSeasonType) to High(TXSeasonType) do
        LightPatterns[Season].LoadFromStruct(Child.GetChild(SeasonTypeToStr(Season)));
  end;
end;
{ @end $731184 }

procedure TXClimaticZoneItem.SaveToStruct(Node: TOSWParserStruct);
var
  Child, SeasonNode: TOSWParserStruct;
  Season: TXSeasonType;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('Name', Name);
    Child := Node.AddChild('HeightTileZones');
    HeightTileZones.SaveToStruct(Child);
    Child := Node.AddChild('AngleTileZones');
    AngleTileZones.SaveToStruct(Child);
    Child := Node.AddChild('PatternCovers');
    PatternCovers.SaveToStruct(Child);
    Child := Node.AddChild('LocalPresets');
    LocalPresets.SaveToStruct(Child);
    Child := Node.AddChild('LightPatterns');
    for Season := Low(TXSeasonType) to High(TXSeasonType) do
    begin
      SeasonNode := Child.AddChild(SeasonTypeToStr(Season));
      LightPatterns[Season].SaveToStruct(SeasonNode);
    end;
  end;
end;

{ @routine $731314 TXClimaticZonesCollection_Create }
constructor TXClimaticZonesCollection.Create;
begin
  inherited Create(TXClimaticZoneItem);
  Project := nil;
  SetCurrentIndex(-1);
end;
{ @end $731314 }

{ @routine $731360 TXClimaticZonesCollection_GetClimaticZoneItem }
function TXClimaticZonesCollection.GetClimaticZoneItem(Index: Integer): TXClimaticZoneItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXClimaticZoneItem(Items[Index])
  else Result := nil;
end;
{ @end $731360 }

{ @routine $731388 TXClimaticZonesCollection_SetCurrentIndex }
procedure TXClimaticZonesCollection.SetCurrentIndex(Value: Integer);
begin
  SelectedIndex := Value;
  if (Value > -1) and (Value < Count) then
    if GetClimaticZoneItem(Value).LocalPresets.Count > 0 then
      GetClimaticZoneItem(Value).LocalPresets.SelectedIndex := 0
    else GetClimaticZoneItem(Value).LocalPresets.SelectedIndex := -1;
end;
{ @end $731388 }

{ @routine $7313DC TXClimaticZonesCollection_AddClimaticZoneItem }
function TXClimaticZonesCollection.AddClimaticZoneItem: TXClimaticZoneItem;
begin
  Result := TXClimaticZoneItem(Add);
end;
{ @end $7313DC }

{ @routine $7313E8 TXClimaticZonesCollection_CurrentClimaticZone }
function TXClimaticZonesCollection.CurrentClimaticZone: TXClimaticZoneItem;
begin
  if (SelectedIndex > -1) and (SelectedIndex < Count) then Result := GetClimaticZoneItem(SelectedIndex)
  else Result := nil;
end;
{ @end $7313E8 }

function TXClimaticZonesCollection.ClimaticZoneByName(Value: AnsiString): TXClimaticZoneItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetClimaticZoneItem(I).Name, Value) then
    begin
      Result := GetClimaticZoneItem(I);
      Break;
    end;
end;

{ @routine $731414 TXClimaticZonesCollection_ClimaticZoneIndexByName }
function TXClimaticZonesCollection.ClimaticZoneIndexByName(Value: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(GetClimaticZoneItem(I).Name, Value) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $731414 }

{ @routine $731498 TXClimaticZonesCollection_FindTileIndicesByNames }
procedure TXClimaticZonesCollection.FindTileIndicesByNames;
var
  ZoneIndex, CoverIndex, TileIndex: Integer;
  Season: TXSeasonType;
begin
  for ZoneIndex := 0 to Count - 1 do
  begin
    for CoverIndex := 0 to GetClimaticZoneItem(ZoneIndex).HeightTileZones.Count - 1 do
      for TileIndex := 0 to GetClimaticZoneItem(ZoneIndex).HeightTileZones.GetHeightTileZoneItem(CoverIndex).Tiles.Count - 1 do
        for Season := Low(TXSeasonType) to High(TXSeasonType) do
          GetClimaticZoneItem(ZoneIndex).HeightTileZones.GetHeightTileZoneItem(CoverIndex).Tiles.GetTileCoverItem(TileIndex).Tiles[Season].Index :=
            TXProject(Project).FMap.FSeasonSet.GetSeason(Season).FindTileBlock(
              GetClimaticZoneItem(ZoneIndex).HeightTileZones.GetHeightTileZoneItem(CoverIndex).Tiles.GetTileCoverItem(TileIndex).Tiles[Season].Name);
    for CoverIndex := 0 to GetClimaticZoneItem(ZoneIndex).AngleTileZones.Count - 1 do
      for Season := Low(TXSeasonType) to High(TXSeasonType) do
        GetClimaticZoneItem(ZoneIndex).AngleTileZones.GetAngleTileZoneItem(CoverIndex).Tiles[Season].Index :=
          TXProject(Project).FMap.FSeasonSet.GetSeason(Season).FindTileBlock(
            GetClimaticZoneItem(ZoneIndex).AngleTileZones.GetAngleTileZoneItem(CoverIndex).Tiles[Season].Name);
  end;
end;
{ @end $731498 }

{ @routine $73161C TXClimaticZonesCollection_SetLocalParamsItemsByNames }
procedure TXClimaticZonesCollection.SetLocalParamsItemsByNames;
var
  ZoneIndex, PresetIndex, ItemIndex: Integer;
begin
  for ZoneIndex := 0 to Count - 1 do
    with GetClimaticZoneItem(ZoneIndex).LocalPresets do
    begin
      for PresetIndex := 0 to Count - 1 do
        for ItemIndex := 0 to GetTerrainLocalPreset(PresetIndex).Count - 1 do
          GetTerrainLocalPreset(PresetIndex).GetTerrainLocalParams(ItemIndex).LocalItem :=
            TXMapGenerator(TXProject(Project).MapGen).TerrainParamsCollection.GetItemByName(
              GetTerrainLocalPreset(PresetIndex).GetTerrainLocalParams(ItemIndex).ItemName);
    end;
end;
{ @end $73161C }

{ @routine $7316D4 TXClimaticZonesCollection_FindPatternsByNames }
procedure TXClimaticZonesCollection.FindPatternsByNames;
var
  ZoneIndex, CoverIndex: Integer;
  Cover: TXPatternCover;
begin
  for ZoneIndex := 0 to Count - 1 do
    for CoverIndex := 0 to GetClimaticZoneItem(ZoneIndex).PatternCovers.Count - 1 do
    begin
      Cover := GetClimaticZoneItem(ZoneIndex).PatternCovers.GetPatternCover(CoverIndex);
      Cover.Pattern := TXPatternCollection(TXProject(Project).Resources.FPatternCollection).GetPatternByName(Cover.PatternName);
    end;
end;
{ @end $7316D4 }

{ @routine $731750 TXClimaticZonesCollection_FindPatternLocalZonesByNames }
procedure TXClimaticZonesCollection.FindPatternLocalZonesByNames;
var
  ZoneIndex, CoverIndex, LocalIndex: Integer;
begin
  for ZoneIndex := 0 to Count - 1 do
    for CoverIndex := 0 to GetClimaticZoneItem(ZoneIndex).PatternCovers.Count - 1 do
      for LocalIndex := 0 to GetClimaticZoneItem(ZoneIndex).PatternCovers.GetPatternCover(CoverIndex).PatternLocalZones.Count - 1 do
        with GetClimaticZoneItem(ZoneIndex).PatternCovers.GetPatternCover(CoverIndex).PatternLocalZones.GetPatternLocalZone(LocalIndex) do
          LocalItem := TXMapGenerator(TXProject(Project).MapGen).TerrainParamsCollection.GetItemByName(LocalItemName);
end;
{ @end $731750 }

{ @routine $731818 TXClimaticZonesCollection_Initialize }
procedure TXClimaticZonesCollection.Initialize;
begin
  FindTileIndicesByNames;
  SetLocalParamsItemsByNames;
  FindPatternsByNames;
  FindPatternLocalZonesByNames;
  if (SelectedIndex < 0) and (Count > 0) then SetCurrentIndex(0);
end;
{ @end $731818 }

{ @routine $731854 TXClimaticZonesCollection_LoadFromFile }
procedure TXClimaticZonesCollection.LoadFromFile(FileName: AnsiString);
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
{ @end $731854 }

{ @routine $7318EC TXClimaticZonesCollection_LoadFromStream }
procedure TXClimaticZonesCollection.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node, Child: TOSWParserStruct;
  Item: TXClimaticZoneItem;
  I: Integer;
begin
  Clear;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  if Parser.GetCount > 0 then
  begin
    Node := Parser.GetSection(0).GetChild('ClimaticZones');
    if Assigned(Node) then
      for I := 0 to Node.GetCount - 1 do
      begin
        Item := AddClimaticZoneItem;
        Child := Node.GetChildByIndex(I);
        Item.LoadFromStruct(Child);
      end;
  end;
  Parser.Free;
end;
{ @end $7318EC }

procedure TXClimaticZonesCollection.SaveToFile(FileName: AnsiString);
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

procedure TXClimaticZonesCollection.SaveToStream(Stream: TStream);
var
  Node, Child: TOSWParserStruct;
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '').AddChild('ClimaticZones');
  for I := 0 to Count - 1 do
  begin
    Child := Node.AddChild('*');
    GetClimaticZoneItem(I).SaveToStruct(Child);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

constructor TXPresetParams.Create;
begin
  inherited Create;
  MinHeight := -3.4E38;
  MaxHeight := 3.4E38;
  MinAngle := 0;
  MaxAngle := 90;
end;

procedure TXPresetParams.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  MinHeight := Node.ReadAsSingle('MinHeight', MinHeight);
  MaxHeight := Node.ReadAsSingle('MaxHeight', MaxHeight);
  MinAngle := Node.ReadAsSingle('MinAngle', MinAngle);
  MaxAngle := Node.ReadAsSingle('MaxAngle', MaxAngle);
end;

procedure TXPresetParams.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.WriteAsSingle('MinHeight', MinHeight);
  Node.WriteAsSingle('MaxHeight', MaxHeight);
  Node.WriteAsSingle('MinAngle', MinAngle);
  Node.WriteAsSingle('MaxAngle', MaxAngle);
end;

destructor TXPresetParamsList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ @routine $73199C TXPresetParamsList_GetPresetParams }
function TXPresetParamsList.GetPresetParams(Index: Integer): TXPresetParams;
begin
  if (Index > -1) and (Index < Count) then Result := TXPresetParams(Items[Index])
  else Result := nil;
end;
{ @end $73199C }

function TXPresetParamsList.AddPresetParams: TXPresetParams;
begin
  Result := TXPresetParams.Create;
  Add(Result);
end;

procedure TXPresetParamsList.LoadFromStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Item: TXPresetParams;
begin
  if Node = nil then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddPresetParams;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;

procedure TXPresetParamsList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Node = nil then Exit;
  for I := 0 to Count - 1 do
  begin
    Child := Node.AddChild('*');
    GetPresetParams(I).SaveToStruct(Child);
  end;
end;

constructor TXObjectBind.Create;
begin
  inherited Create;
  Name := '';
  PlayerName := '';
  ObjectNames := TStringList.Create;
  DecalNames := TStringList.Create;
  Presets := TXPresetParamsList.Create;
end;

destructor TXObjectBind.Destroy;
begin
  inherited Destroy;
  ObjectNames.Destroy;
  DecalNames.Destroy;
  Presets.Destroy;
end;

procedure TXObjectBind.LoadFromStruct(Node: TOSWParserStruct);
var
  I: Integer;
  EntryName: AnsiString;
  Group: TOSWParserStruct;
begin
  if Node = nil then Exit;
  ObjectNames.Clear;
  DecalNames.Clear;
  EntryName := Node.ReadAsString('Name', '');
  PlayerName := Node.ReadAsString('Player', '');
  Group := Node.GetChild('Objects');
  for I := 0 to Group.GetCount - 1 do
  begin
    EntryName := Group.GetChildByIndex(I).ReadAsString('BaseName', '');
    ObjectNames.Add(EntryName);
  end;
  Group := Node.GetChild('Decals');
  for I := 0 to Group.GetCount - 1 do
  begin
    EntryName := Group.GetChildByIndex(I).ReadAsString('Name', '');
    DecalNames.Add(EntryName);
  end;
  // The loader also reads the preset list from Decals.
  Group := Node.GetChild('Decals');
  Presets.LoadFromStruct(Group);
end;

procedure TXObjectBind.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  EntryName: AnsiString;
  Child, Group: TOSWParserStruct;
begin
  if Node = nil then Exit;
  // The writer stores an empty name for the binding.
  Node.WriteAsString('Name', EntryName);
  Node.WriteAsString('Player', PlayerName);
  Group := Node.AddChild('Objects');
  for I := 0 to ObjectNames.Count - 1 do
  begin
    Child := Group.AddChild('*');
    Child.WriteAsString('BaseName', ObjectNames[I]);
  end;
  Group := Node.AddChild('Decals');
  for I := 0 to DecalNames.Count - 1 do
  begin
    Child := Group.AddChild('*');
    Child.WriteAsString('Name', DecalNames[I]);
  end;
  Group := Node.AddChild('Presets');
  Presets.SaveToStruct(Group);
end;

destructor TXObjectBindList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXObjectBindList.GetObjectBind(Index: Integer): TXObjectBind;
begin
  if (Index > -1) and (Index < Count) then Result := TXObjectBind(Items[Index])
  else Result := nil;
end;

function TXObjectBindList.AddObjectBind: TXObjectBind;
begin
  Result := TXObjectBind.Create;
  Add(Result);
end;

procedure TXObjectBindList.LoadFromStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
  Item: TXObjectBind;
begin
  if Node = nil then Exit;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddObjectBind;
    Child := Node.GetChildByIndex(I);
    Item.LoadFromStruct(Child);
  end;
end;

procedure TXObjectBindList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Node = nil then Exit;
  for I := 0 to Count - 1 do
  begin
    Child := Node.AddChild('*');
    GetObjectBind(I).SaveToStruct(Child);
  end;
end;

constructor TXClimaticZoneParams.Create;
begin
  inherited Create;
  Name := '';
  TileIndices := TIntegerList.Create;
  TileNames := TStringList.Create;
  Presets := TXPresetParamsList.Create;
end;

destructor TXClimaticZoneParams.Destroy;
begin
  Presets.Destroy;
  TileNames.Destroy;
  TileIndices.Destroy;
  inherited Destroy;
end;

procedure TXClimaticZoneParams.LoadFromStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Group: TOSWParserStruct;
begin
  if Node = nil then Exit;
  TileNames.Clear;
  TileIndices.Clear;
  Name := Node.ReadAsString('Name', Name);
  Group := Node.GetChild('Tiles');
  for I := 0 to Node.GetCount - 1 do
    TileNames.Add(Group.GetChildByIndex(I).ReadAsString('tilename', ''));
  Group := Node.GetChild('Presets');
  Presets.LoadFromStruct(Group);
end;

procedure TXClimaticZoneParams.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Group, Child: TOSWParserStruct;
begin
  if Node = nil then Exit;
  Node.WriteAsString('Name', Name);
  Group := Node.AddChild('Tiles');
  for I := 0 to TileNames.Count - 1 do
  begin
    Child := Group.AddChild('*');
    Child.WriteAsString('tilename', TileNames[I]);
  end;
  Child := Node.AddChild('Presets');
  Presets.SaveToStruct(Child);
end;

{ @routine $7319C0 TXClimaticZoneParams_GetPresetByParams }
function TXClimaticZoneParams.GetPresetByParams(MinHeight, MaxHeight, Angle: Single): Integer;
var
  I, EligibleCount, Choice: Integer;
begin
  EligibleCount := 0;
  for I := 0 to Presets.Count - 1 do
    if (MinHeight >= Presets.GetPresetParams(I).MinHeight) and (MaxHeight <= Presets.GetPresetParams(I).MaxHeight) and
       (Angle >= Presets.GetPresetParams(I).MinAngle) and (Angle <= Presets.GetPresetParams(I).MaxAngle) then
      Inc(EligibleCount);
  if EligibleCount = 0 then
  begin
    Result := 0;
    Exit;
  end;
  Choice := Random(EligibleCount);
  if Choice = 0 then
  begin
    Result := 0;
    Exit;
  end;
  EligibleCount := 0;
  for I := 0 to Presets.Count - 1 do
    if (MinHeight > Presets.GetPresetParams(I).MinHeight) and (MaxHeight < Presets.GetPresetParams(I).MaxHeight) and
       (Angle > Presets.GetPresetParams(I).MinAngle) and (Angle < Presets.GetPresetParams(I).MaxAngle) then
    begin
      Inc(EligibleCount);
      if EligibleCount = Choice then
      begin
        Result := I;
        Exit;
      end;
    end;
  Result := 0;
end;
{ @end $7319C0 }

{ @routine $731AE0 TXClimaticZoneParamsList_Create }
constructor TXClimaticZoneParamsList.Create;
begin
  inherited Create;
  Project := nil;
end;
{ @end $731AE0 }

{ @routine $731B1C TXClimaticZoneParamsList_Destroy }
destructor TXClimaticZoneParamsList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $731B1C }

{ @routine $731B48 TXClimaticZoneParamsList_GetClimaticZoneParams }
function TXClimaticZoneParamsList.GetClimaticZoneParams(Index: Integer): TXClimaticZoneParams;
begin
  if (Index > -1) and (Index < Count) then Result := TXClimaticZoneParams(Items[Index])
  else Result := nil;
end;
{ @end $731B48 }

function TXClimaticZoneParamsList.AddClimaticZoneParams: TXClimaticZoneParams;
begin
  Result := TXClimaticZoneParams.Create;
  Add(Result);
end;

procedure TXClimaticZoneParamsList.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXClimaticZoneParamsList.LoadFromStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
  Zone: TXClimaticZoneParams;
  Group, Child: TOSWParserStruct;
begin
  if Stream = nil then Exit;
  Clean;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Group := Parser.GetSection(0).GetChild('ClimaticZones');
  if Assigned(Group) then
    for I := 0 to Group.GetCount - 1 do
    begin
      Zone := AddClimaticZoneParams;
      Child := Group.GetChildByIndex(I);
      Zone.LoadFromStruct(Child);
    end;
  Parser.Free;
end;

procedure TXClimaticZoneParamsList.SaveToFile(const FileName: AnsiString);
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

procedure TXClimaticZoneParamsList.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Group, Child: TOSWParserStruct;
  I: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Group := Parser.AddSection(nil, '', '', '');
  Group := Group.AddChild('ClimaticZones');
  for I := 0 to Count - 1 do
  begin
    Child := Group.AddChild('*');
    GetClimaticZoneParams(I).SaveToStruct(Child);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $731B6C TXClimaticZoneParamsList_FindTileIndicesByNames }
procedure TXClimaticZoneParamsList.FindTileIndicesByNames;
var
  ZoneIndex, NameIndex: Integer;
begin
  for ZoneIndex := 0 to Count - 1 do
    for NameIndex := 0 to GetClimaticZoneParams(ZoneIndex).TileNames.Count - 1 do
      GetClimaticZoneParams(ZoneIndex).TileIndices.Add(TXProject(Project).FMap.FSeasonSet.GetDefaultSeason.FindTileBlock(
        GetClimaticZoneParams(ZoneIndex).TileNames[NameIndex]));
end;
{ @end $731B6C }

{ @routine $731C30 TXClimaticZoneParamsList_Initialize }
procedure TXClimaticZoneParamsList.Initialize;
begin
  FindTileIndicesByNames;
end;
{ @end $731C30 }

{ @routine $731C38 TXClimaticZoneParamsList_GetClimaticZoneIndexByParams }
function TXClimaticZoneParamsList.GetClimaticZoneIndexByParams(TileIndex: Integer): Integer;
var
  ZoneIndex, ListIndex, EligibleCount, Selected, Choice: Integer;
begin
  EligibleCount := 0;
  for ZoneIndex := 0 to Count - 1 do
    for ListIndex := 0 to GetClimaticZoneParams(ZoneIndex).TileIndices.Count - 1 do
      if GetClimaticZoneParams(ZoneIndex).TileIndices[ListIndex] = TileIndex then
      begin
        Inc(EligibleCount);
        Break;
      end;
  if EligibleCount = 0 then
  begin
    Result := 0;
    Exit;
  end;
  Choice := Random(EligibleCount);
  if Choice = 0 then
  begin
    Result := 0;
    Exit;
  end;
  Selected := 0;
  for ZoneIndex := 0 to Count - 1 do
    for ListIndex := 0 to GetClimaticZoneParams(ZoneIndex).TileIndices.Count - 1 do
      if GetClimaticZoneParams(ZoneIndex).TileIndices[ListIndex] = TileIndex then
      begin
        Inc(Selected);
        if Selected = Choice then
        begin
          Result := ZoneIndex;
          Exit;
        end;
        Break;
      end;
end;
{ @end $731C38 }

// @unit-initialization $731D64
// @unit-finalization $731D34
initialization
end.
