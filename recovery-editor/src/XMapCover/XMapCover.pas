unit XMapCover;

interface

uses
  Classes, OSWVectorLists, OSWPersistentClasses, OSWSerializer, XSeasonType, XPattern, XPatternFreqs;

type
  TXTerrainLocalParamsItem = class(TCollectionItem)
  private
    FName: string;
    FHillPointsDensity: Single;
    FMaxHillsHeight: Single;
    FHillsHeightFactor: Single;
    FGlobalMixFactor: Single;
    FLocalMixFactor: Single;
    FOffsetRadius: Single;
    FSmoothLevel: Single;
    FSmoothPasses: Integer;
    FSmoothFactor: Single;
    FMinHeight: Single;
    FMaxHeight: Single;
    FCriticalPointsDist: Single;
  public
    constructor Create(Collection: TCollection); override;
    procedure Assign(Source: TPersistent); override;
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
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

  TXTerrainLocalParamsCollection = class(TCollection)
  private
    FOwner: TObject;
    function GetTerrainParamsItem(Index: Integer): TXTerrainLocalParamsItem;
    function GetItemByName(const AName: string): TXTerrainLocalParamsItem;
    function GetIndexByName(const S: string): Integer;
  protected
    procedure Notify(Item: TCollectionItem; Action: TCollectionNotification); override;
  public
    constructor Create;
    procedure Assign(Source: TPersistent); override;
    function AddTerrainParamsItem: TXTerrainLocalParamsItem;
    function IndexOf(Item: TXTerrainLocalParamsItem): Integer;
    procedure LoadFromFile(const FileName: string);
    procedure LoadFromStream(Stream: TStream);
    procedure SaveToFile(const S: string);
    procedure SaveToStream(Stream: TStream);
    property TerrainParamsItem[Index: Integer]: TXTerrainLocalParamsItem read GetTerrainParamsItem;
    property ItemByName[const AName: string]: TXTerrainLocalParamsItem read GetItemByName;
    property IndexByName[const S: string]: Integer read GetIndexByName;
  published
    property Owner: TObject read FOwner write FOwner;
  end;

  TXTileCover = record
    Tile: Integer;
    TileName: string;
  end;

  TXTileCoverItem = class(TCollectionItem)
  private
    FFrequency: Single;
  public
    Covers: array[TXSeasonType] of TXTileCover;
    constructor Create(Collection: TCollection); override;
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
  published
    property Frequency: Single read FFrequency write FFrequency;
  end;

  TXTileCoverCollection = class(TCollection)
  private
    function GetTileCoverItem(Index: Integer): TXTileCoverItem;
  public
    constructor Create;
    function AddTileCoverItem: TXTileCoverItem;
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property TileCoverItem[Index: Integer]: TXTileCoverItem read GetTileCoverItem;
  end;

  TXHeightTileZoneItem = class(TCollectionItem)
  private
    FName: string;
    FMinHeight: Single;
    FMaxHeight: Single;
    FTileCovers: TXTileCoverCollection;
  public
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
  published
    property Name: string read FName write FName;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property TileCovers: TXTileCoverCollection read FTileCovers write FTileCovers;
  end;

  TXHeightTileZonesCollection = class(TCollection)
  private
    function GetHeightTileZoneItem(Index: Integer): TXHeightTileZoneItem;
  public
    constructor Create;
    function AddHeightTileZoneItem: TXHeightTileZoneItem;
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property HeightTileZoneItem[Index: Integer]: TXHeightTileZoneItem read GetHeightTileZoneItem;
  end;

  TXAngleTileZoneItem = class(TCollectionItem)
  private
    FMinAngle: Single;
    FMaxAngle: Single;
    FProbability: Single;
  public
    Covers: array[TXSeasonType] of TXTileCover;
    constructor Create(Collection: TCollection); override;
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
  published
    property MinAngle: Single read FMinAngle write FMinAngle;
    property MaxAngle: Single read FMaxAngle write FMaxAngle;
    property Probability: Single read FProbability write FProbability;
  end;

  TXAngleTileZonesCollection = class(TCollection)
  private
    function GetAngleTileZoneItem(Index: Integer): TXAngleTileZoneItem;
  public
    constructor Create;
    function AddAngleTileZoneItem: TXAngleTileZoneItem;
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property AngleTileZoneItem[Index: Integer]: TXAngleTileZoneItem read GetAngleTileZoneItem;
  end;

  TXPatternLocalZone = class
  private
    FLocalItemName: string;
    FLocalItem: TXTerrainLocalParamsItem;
    FFrequency: Single;
  public
    constructor Create;
    destructor Destroy; override;
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property Frequency: Single read FFrequency write FFrequency;
    property LocalItem: TXTerrainLocalParamsItem read FLocalItem write FLocalItem;
    property LocalItemName: string read FLocalItemName write FLocalItemName;
  end;

  TXPatternLocalZonesList = class(TPersistentObjectList)
  private
    function GetPatternLocalZone(Index: Integer): TXPatternLocalZone;
  public
    destructor Destroy; override;
    function AddPatternLocalZone: TXPatternLocalZone;
    function PatternLocalZoneByName(AName: string): TXPatternLocalZone;
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property PatternLocalZone[Index: Integer]: TXPatternLocalZone read GetPatternLocalZone;
  end;

  TXPatternCover = class
  private
    FPatternName: string;
    FName: string;
    FPattern: TXPattern;
    FMinHeight: Single;
    FMaxHeight: Single;
    FFrequency: Single;
    FMaxMapCount: Integer;
    FMaxBorderCount: Integer;
    FMinAngle: Single;
    FMaxAngle: Single;
    FMinDeltaHeight: Single;
    FMaxDeltaHeight: Single;
    FMinObjectAngle: Single;
    FMaxObjectAngle: Single;
    FOnMap: Boolean;
    FOnBorder: Boolean;
    FNoIntersect: Boolean;
    FNoObjectsOnBorder: Boolean;
    FBorderIntersect: Boolean;
    FObjectAngleEnabled: Boolean;
    FLastStand: Boolean;
    FRandomAngle: Boolean;
    FMapCount: Integer;
    FBorderCount: Integer;
    FTmpMapCount: Integer;
    FTmpBorderCount: Integer;
    FTmpSingle: Single;
    FHint: string;
    FLocalZones: TXPatternLocalZonesList;
  public
    constructor Create;
    destructor Destroy; override;
    function LoadFromStruct(Node: TOSWParserStruct): Boolean;
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
    property BorderIntersect: Boolean read FBorderIntersect write FBorderIntersect;
    property Frequency: Single read FFrequency write FFrequency;
    property Hint: string read FHint write FHint;
    property LastStand: Boolean read FLastStand write FLastStand;
    property LocalZones: TXPatternLocalZonesList read FLocalZones write FLocalZones;
    property MapCount: Integer read FMapCount write FMapCount;
    property BorderCount: Integer read FBorderCount write FBorderCount;
    property TmpMapCount: Integer read FTmpMapCount write FTmpMapCount;
    property TmpBorderCount: Integer read FTmpBorderCount write FTmpBorderCount;
    property TmpSingle: Single read FTmpSingle write FTmpSingle;
    property MaxAngle: Single read FMaxAngle write FMaxAngle;
    property MaxBorderCount: Integer read FMaxBorderCount write FMaxBorderCount;
    property MaxDeltaHeight: Single read FMaxDeltaHeight write FMaxDeltaHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property MaxMapCount: Integer read FMaxMapCount write FMaxMapCount;
    property MaxObjectAngle: Single read FMaxObjectAngle write FMaxObjectAngle;
    property MinAngle: Single read FMinAngle write FMinAngle;
    property MinDeltaHeight: Single read FMinDeltaHeight write FMinDeltaHeight;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MinObjectAngle: Single read FMinObjectAngle write FMinObjectAngle;
    property Name: string read FName write FName;
    property NoIntersect: Boolean read FNoIntersect write FNoIntersect;
    property NoObjectsOnBorder: Boolean read FNoObjectsOnBorder write FNoObjectsOnBorder;
    property ObjectAngleEnabled: Boolean read FObjectAngleEnabled write FObjectAngleEnabled;
    property OnBorder: Boolean read FOnBorder write FOnBorder;
    property OnMap: Boolean read FOnMap write FOnMap;
    property Pattern: TXPattern read FPattern write FPattern;
    property PatternName: string read FPatternName write FPatternName;
    property RandomAngle: Boolean read FRandomAngle write FRandomAngle;
  end;

  TXPatternCoverList = class(TPersistentObjectList)
  private
    function GetPatternCover(Index: Integer): TXPatternCover;
  public
    constructor Create; override;
    destructor Destroy; override;
    function AddPatternCover: TXPatternCover;
    function LoadFromStruct(Node: TOSWParserStruct): Boolean;
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
    property PatternCover[Index: Integer]: TXPatternCover read GetPatternCover;
  end;

  TXTerrainLocalParams = class
  private
    FItemName: string;
    FItem: TXTerrainLocalParamsItem;
    FMapFrequency: Single;
    FBorderFrequency: Single;
    FOnMap: Boolean;
    FOnBorder: Boolean;
  public
    constructor Create;
    function LoadFromStruct(Node: TOSWParserStruct): Boolean;
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
    property BorderFrequency: Single read FBorderFrequency write FBorderFrequency;
    property Item: TXTerrainLocalParamsItem read FItem write FItem;
    property ItemName: string read FItemName write FItemName;
    property MapFrequency: Single read FMapFrequency write FMapFrequency;
    property OnBorder: Boolean read FOnBorder write FOnBorder;
    property OnMap: Boolean read FOnMap write FOnMap;
  end;

  TXTerrainLocalPreset = class(TPersistentObjectList)
  private
    FName: string;
    FRed: Integer;
    FGreen: Integer;
    FBlue: Integer;
    function GetTerrainLocalParams(Index: Integer): TXTerrainLocalParams;
    function GetTerrainLocalParamsByName(const S: string): TXTerrainLocalParams;
  public
    destructor Destroy; override;
    function AddTerrainLocalParams: TXTerrainLocalParams;
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property TerrainLocalParams[Index: Integer]: TXTerrainLocalParams read GetTerrainLocalParams;
    property TerrainLocalParamsByName[const S: string]: TXTerrainLocalParams read GetTerrainLocalParamsByName;
  published
    property Name: string read FName write FName;
    property Red: Integer read FRed write FRed;
    property Green: Integer read FGreen write FGreen;
    property Blue: Integer read FBlue write FBlue;
  end;

  TXTerrainLocalPresetList = class(TPersistentObjectList)
  private
    FCurrentIndex: Integer;
    function GetTerrainLocalPreset(Index: Integer): TXTerrainLocalPreset;
    function GetCurrentName: string;
    procedure SetCurrentName(const Value: string);
    function GetPresetByName(S: string): TXTerrainLocalPreset;
    function GetIndexPresetByName(AName: string): Integer;
  public
    constructor Create; override;
    destructor Destroy; override;
    function AddTerrainLocalPreset: TXTerrainLocalPreset;
    procedure DeleteTerrainLocalPresetByName(S: string);
    function CurrentPreset: TXTerrainLocalPreset;
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property TerrainLocalPreset[Index: Integer]: TXTerrainLocalPreset read GetTerrainLocalPreset;
    property PresetByName[S: string]: TXTerrainLocalPreset read GetPresetByName;
    property IndexPresetByName[AName: string]: Integer read GetIndexPresetByName;
  published
    property CurrentIndex: Integer read FCurrentIndex write FCurrentIndex;
    property CurrentName: string read GetCurrentName write SetCurrentName;
  end;

  TXLightPatternItem = class
  private
    FID: string;
    FFrequency: Single;
  public
    constructor Create;
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
  published
    property ID: string read FID write FID;
    property Frequency: Single read FFrequency write FFrequency;
  end;

  TXLightPatternList = class(TPersistentObjectList)
  private
    function GetLightPattern(Index: Integer): TXLightPatternItem;
  public
    destructor Destroy; override;
    function AddLightPattern: TXLightPatternItem;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property LightPattern[Index: Integer]: TXLightPatternItem read GetLightPattern;
  end;

  TXClimaticZoneItem = class(TCollectionItem)
  private
    FName: string;
    FHeightTileZonesCollection: TXHeightTileZonesCollection;
    FAngleTileZonesCollection: TXAngleTileZonesCollection;
    FPatternCoverList: TXPatternCoverList;
    FTerrainLocalPresetList: TXTerrainLocalPresetList;
    FArmyPatterns: TXPatternFreqs;
  public
    LightPatterns: array[TXSeasonType] of TXLightPatternList;
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
  published
    property Name: string read FName write FName;
    property HeightTileZonesCollection: TXHeightTileZonesCollection read FHeightTileZonesCollection write FHeightTileZonesCollection;
    property AngleTileZonesCollection: TXAngleTileZonesCollection read FAngleTileZonesCollection write FAngleTileZonesCollection;
    property PatternCoverList: TXPatternCoverList read FPatternCoverList write FPatternCoverList;
    property TerrainLocalPresetList: TXTerrainLocalPresetList read FTerrainLocalPresetList write FTerrainLocalPresetList;
    property ArmyPatterns: TXPatternFreqs read FArmyPatterns write FArmyPatterns;
  end;

  TXClimaticZonesCollection = class(TCollection)
  private
    FProject: TObject;
    FCurrentIndex: Integer;
    function GetClimaticZoneItem(Index: Integer): TXClimaticZoneItem;
    procedure SetCurrentIndex(Value: Integer);
    procedure SetLocalParamsItemsByNames;
  public
    constructor Create;
    function AddClimaticZoneItem: TXClimaticZoneItem;
    function CurrentClimaticZone: TXClimaticZoneItem;
    function ClimaticZoneByName(S: string): TXClimaticZoneItem;
    function ClimaticZoneIndexByName(AName: string): Integer;
    procedure FindTileIndicesByNames;
    procedure FindPatternsByNames;
    procedure FindPatternLocalZonesByNames;
    procedure Initialize;
    procedure LoadFromFile(FileName: string);
    procedure LoadFromStream(Stream: TStream);
    procedure SaveToFile(S: string);
    procedure SaveToStream(Stream: TStream);
    property ClimaticZoneItem[Index: Integer]: TXClimaticZoneItem read GetClimaticZoneItem;
  published
    property Project: TObject read FProject write FProject;
    property CurrentIndex: Integer read FCurrentIndex write SetCurrentIndex;
  end;

  TXPresetParams = class
  private
    FMinHeight: Single;
    FMaxHeight: Single;
    FMinAngle: Single;
    FMaxAngle: Single;
  published
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property MinAngle: Single read FMinAngle write FMinAngle;
    property MaxAngle: Single read FMaxAngle write FMaxAngle;
  end;

  TXPresetParamsList = class(TPersistentObjectList)
  private
    function GetPresetParams(Index: Integer): TXPresetParams;
  public
    property PresetParams[Index: Integer]: TXPresetParams read GetPresetParams;
  end;

  TXClimaticZoneParams = class
  private
    FName: string;
    FTileNames: TStringList;
    FTileIndices: TIntegerList;
    FPresets: TXPresetParamsList;
  public
    function GetPresetByParams(Height, MaxHeight, Angle: Single): Integer;
  published
    property Name: string read FName write FName;
    property TileNames: TStringList read FTileNames write FTileNames;
    property TileIndices: TIntegerList read FTileIndices write FTileIndices;
    property Presets: TXPresetParamsList read FPresets write FPresets;
  end;

  TXClimaticZoneParamsList = class(TPersistentObjectList)
  private
    FProject: TObject;
    function GetClimaticZoneParams(Index: Integer): TXClimaticZoneParams;
  public
    constructor Create; override;
    destructor Destroy; override;
    procedure FindTileIndicesByNames;
    procedure Initialize;
    function GetClimaticZoneIndexByParams(Tile: Integer): Integer;
    property ClimaticZoneParams[Index: Integer]: TXClimaticZoneParams read GetClimaticZoneParams;
    property ClimaticZoneIndexByParams[Tile: Integer]: Integer read GetClimaticZoneIndexByParams;
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

uses
  SysUtils, OSWApplicationFileIO, XTerrainData, XSeason, XMap, XResource, XMapGenerator, XProject;

constructor TXTerrainLocalParamsItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FName := 'Local' + IntToStr(Collection.Count - 1);
  FHillPointsDensity := 0.0008;
  FMaxHillsHeight := 20;
  FHillsHeightFactor := 1;
  FGlobalMixFactor := 0.3;
  FLocalMixFactor := 0.7;
  FOffsetRadius := 16;
  FSmoothLevel := 0.008;
  FSmoothPasses := 4;
  FSmoothFactor := 1;
  FMinHeight := 0;
  FMaxHeight := 0;
  FCriticalPointsDist := 0;
end;

procedure TXTerrainLocalParamsItem.Assign(Source: TPersistent);
begin
  if Source is TXTerrainLocalParamsItem then
  begin
    FName := TXTerrainLocalParamsItem(Source).FName;
    FHillPointsDensity := TXTerrainLocalParamsItem(Source).FHillPointsDensity;
    FMaxHillsHeight := TXTerrainLocalParamsItem(Source).FMaxHillsHeight;
    FHillsHeightFactor := TXTerrainLocalParamsItem(Source).FHillsHeightFactor;
    FGlobalMixFactor := TXTerrainLocalParamsItem(Source).FGlobalMixFactor;
    FLocalMixFactor := TXTerrainLocalParamsItem(Source).FLocalMixFactor;
    FOffsetRadius := TXTerrainLocalParamsItem(Source).FOffsetRadius;
    FSmoothLevel := TXTerrainLocalParamsItem(Source).FSmoothLevel;
    FSmoothPasses := TXTerrainLocalParamsItem(Source).FSmoothPasses;
    FSmoothFactor := TXTerrainLocalParamsItem(Source).FSmoothFactor;
    FMinHeight := TXTerrainLocalParamsItem(Source).FMinHeight;
    FMaxHeight := TXTerrainLocalParamsItem(Source).FMaxHeight;
    FCriticalPointsDist := TXTerrainLocalParamsItem(Source).FCriticalPointsDist;
  end;
end;

procedure TXTerrainLocalParamsItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FName := Node.ReadAsString('Name', FName);
  FHillPointsDensity := Node.ReadAsSingle('HillPointsDensity', 0);
  FMaxHillsHeight := Node.ReadAsSingle('MaxHillsHeight', 0);
  FHillsHeightFactor := Node.ReadAsSingle('HillsHeightFactor', 0);
  FGlobalMixFactor := Node.ReadAsSingle('GlobalMixFactor', 0);
  FLocalMixFactor := Node.ReadAsSingle('LocalMixFactor', 0);
  FOffsetRadius := Node.ReadAsSingle('OffsetRadius', 0);
  FSmoothLevel := Node.ReadAsSingle('SmoothLevel', 0);
  FSmoothPasses := Node.ReadAsInteger('SmoothPasses', 0);
  FSmoothFactor := Node.ReadAsSingle('SmoothFactor', FSmoothFactor);
  FMinHeight := Node.ReadAsSingle('MinHeight', 0);
  FMaxHeight := Node.ReadAsSingle('MaxHeight', 0);
  FCriticalPointsDist := Node.ReadAsSingle('CriticalPointsDist', FCriticalPointsDist);
end;

procedure TXTerrainLocalParamsItem.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('Name', FName);
    AParserStruct.WriteAsSingle('HillPointsDensity', FHillPointsDensity);
    AParserStruct.WriteAsSingle('MaxHillsHeight', FMaxHillsHeight);
    AParserStruct.WriteAsSingle('HillsHeightFactor', FHillsHeightFactor);
    AParserStruct.WriteAsSingle('GlobalMixFactor', FGlobalMixFactor);
    AParserStruct.WriteAsSingle('LocalMixFactor', FLocalMixFactor);
    AParserStruct.WriteAsSingle('OffsetRadius', FOffsetRadius);
    AParserStruct.WriteAsSingle('SmoothLevel', FSmoothLevel);
    AParserStruct.WriteAsInteger('SmoothPasses', FSmoothPasses);
    AParserStruct.WriteAsSingle('SmoothFactor', FSmoothFactor);
    AParserStruct.WriteAsSingle('MinHeight', FMinHeight);
    AParserStruct.WriteAsSingle('MaxHeight', FMaxHeight);
    AParserStruct.WriteAsSingle('CriticalPointsDist', FCriticalPointsDist);
  end;
end;

constructor TXTerrainLocalParamsCollection.Create;
begin
  inherited Create(TXTerrainLocalParamsItem);
end;

function TXTerrainLocalParamsCollection.GetTerrainParamsItem(Index: Integer): TXTerrainLocalParamsItem;
begin
  Result := TXTerrainLocalParamsItem(Items[Index]);
end;

{ the generator keeps two values for every local parameter item }
procedure TXTerrainLocalParamsCollection.Notify(Item: TCollectionItem; Action: TCollectionNotification);
var
  Generator: TXMapGenerator;
begin
  inherited Notify(Item, Action);
  if FOwner = nil then
    Exit;
  Generator := TXMapGenerator(FOwner);
  if (Count <> High(Generator.FCurve1)) or (Count <> High(Generator.FCurve2)) then
  begin
    SetLength(Generator.FCurve1, Count);
    SetLength(Generator.FCurve2, Count);
  end;
end;

procedure TXTerrainLocalParamsCollection.Assign(Source: TPersistent);
begin
  if Source is TXTerrainLocalParamsCollection then
    inherited Assign(Source);
end;

function TXTerrainLocalParamsCollection.AddTerrainParamsItem: TXTerrainLocalParamsItem;
begin
  Result := TXTerrainLocalParamsItem(Add);
end;

function TXTerrainLocalParamsCollection.IndexOf(Item: TXTerrainLocalParamsItem): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if Item = TerrainParamsItem[I] then
    begin
      Result := I;
      Exit;
    end;
end;

function TXTerrainLocalParamsCollection.GetItemByName(const AName: string): TXTerrainLocalParamsItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(TerrainParamsItem[I].FName, AName) then
    begin
      Result := TerrainParamsItem[I];
      Exit;
    end;
end;

function TXTerrainLocalParamsCollection.GetIndexByName(const S: string): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(TerrainParamsItem[I].FName, S) then
    begin
      Result := I;
      Break;
    end;
end;

procedure TXTerrainLocalParamsCollection.LoadFromFile(const FileName: string);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  try
    Stream := CreateFileStream(FileName);
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXTerrainLocalParamsCollection.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  ParserStruct: TOSWParserStruct;
  Item: TXTerrainLocalParamsItem;
  I: Integer;
begin
  Clear;
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  ParserStruct := Parser.Section[0];
  ParserStruct := ParserStruct.Child['LocalTerrainParams'];
  if ParserStruct <> nil then
    for I := 0 to ParserStruct.Count - 1 do
    begin
      Item := AddTerrainParamsItem;
      Item.LoadFromStruct(ParserStruct.ChildByIndex[I]);
    end;
  Parser.Free;
end;

procedure TXTerrainLocalParamsCollection.SaveToFile(const S: string);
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

procedure TXTerrainLocalParamsCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  ParserStruct: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  ParserStruct := Parser.AddSection(nil, '', '', '');
  ParserStruct := ParserStruct.AddChild('LocalTerrainParams');
  for I := 0 to Count - 1 do
    TerrainParamsItem[I].SaveToStruct(ParserStruct.AddChild('*'));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

constructor TXTileCoverItem.Create(Collection: TCollection);
var
  I: TXSeasonType;
begin
  inherited Create(Collection);
  FFrequency := 0;
  for I := Low(TXSeasonType) to High(TXSeasonType) do
  begin
    Covers[I].Tile := -1;
    Covers[I].TileName := '';
  end;
end;

procedure TXTileCoverItem.LoadFromStruct(Node: TOSWParserStruct);
var
  I: TXSeasonType;
begin
  if Node = nil then
    Exit;
  FFrequency := Node.ReadAsSingle('Frequency', 0);
  for I := Low(TXSeasonType) to High(TXSeasonType) do
    Covers[I].TileName := Node.ReadAsString(SeasonTypesAsString(I) + 'tilename', '');
end;

procedure TXTileCoverItem.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  I: TXSeasonType;
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsSingle('Frequency', FFrequency);
    for I := Low(TXSeasonType) to High(TXSeasonType) do
      AParserStruct.WriteAsString(SeasonTypesAsString(I) + 'tilename', Covers[I].TileName);
  end;
end;

constructor TXTileCoverCollection.Create;
begin
  inherited Create(TXTileCoverItem);
end;

function TXTileCoverCollection.AddTileCoverItem: TXTileCoverItem;
begin
  Result := TXTileCoverItem(Add);
end;

function TXTileCoverCollection.GetTileCoverItem(Index: Integer): TXTileCoverItem;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXTileCoverItem(Items[Index])
  else
    Result := nil;
end;

procedure TXTileCoverCollection.LoadFromStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Item: TXTileCoverItem;
begin
  if Node <> nil then
  begin
    for I := 0 to Node.Count - 1 do
    begin
      Item := AddTileCoverItem;
      Item.LoadFromStruct(Node.ChildByIndex[I]);
    end;
  end;
end;

procedure TXTileCoverCollection.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  ParserStruct: TOSWParserStruct;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    for I := 0 to Count - 1 do
    begin
      ParserStruct := AParserStruct.AddChild('*');
      TileCoverItem[I].SaveToStruct(ParserStruct);
    end;
  end;
end;

constructor TXHeightTileZoneItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FName := 'HeightZone' + IntToStr(Collection.Count - 1);
  FMinHeight := 0;
  FMaxHeight := 0;
  FTileCovers := TXTileCoverCollection.Create;
end;

destructor TXHeightTileZoneItem.Destroy;
begin
  FTileCovers.Destroy;
  inherited Destroy;
end;

procedure TXHeightTileZoneItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FName := Node.ReadAsString('Name', FName);
  FMinHeight := Node.ReadAsSingle('MinHeight', 0);
  FMaxHeight := Node.ReadAsSingle('MaxHeight', 0);
  FTileCovers.LoadFromStruct(Node.Child['Tiles']);
end;

procedure TXHeightTileZoneItem.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('Name', FName);
    AParserStruct.WriteAsSingle('MinHeight', FMinHeight);
    AParserStruct.WriteAsSingle('MaxHeight', FMaxHeight);
    FTileCovers.SaveToStruct(AParserStruct.AddChild('Tiles'));
  end;
end;

constructor TXHeightTileZonesCollection.Create;
begin
  inherited Create(TXHeightTileZoneItem);
end;

function TXHeightTileZonesCollection.AddHeightTileZoneItem: TXHeightTileZoneItem;
begin
  Result := TXHeightTileZoneItem(Add);
end;

function TXHeightTileZonesCollection.GetHeightTileZoneItem(Index: Integer): TXHeightTileZoneItem;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXHeightTileZoneItem(Items[Index])
  else
    Result := nil;
end;

procedure TXHeightTileZonesCollection.LoadFromStruct(Node: TOSWParserStruct);
var
  ParserStruct: TOSWParserStruct;
  I: Integer;
begin
  if (Node <> nil) and (Node.Count > 0) then
  begin
    for I := 0 to Node.Count - 1 do
    begin
      ParserStruct := Node.ChildByIndex[I];
      AddHeightTileZoneItem.LoadFromStruct(ParserStruct);
    end;
  end;
end;

procedure TXHeightTileZonesCollection.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  ParserStruct: TOSWParserStruct;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    for I := 0 to Count - 1 do
    begin
      ParserStruct := AParserStruct.AddChild('*');
      HeightTileZoneItem[I].SaveToStruct(ParserStruct);
    end;
  end;
end;

constructor TXAngleTileZoneItem.Create(Collection: TCollection);
var
  I: TXSeasonType;
begin
  inherited Create(Collection);
  FMinAngle := 0;
  FMaxAngle := 0;
  FProbability := 1;
  for I := Low(TXSeasonType) to High(TXSeasonType) do
  begin
    Covers[I].Tile := -1;
    Covers[I].TileName := '';
  end;
end;

procedure TXAngleTileZoneItem.LoadFromStruct(Node: TOSWParserStruct);
var
  I: TXSeasonType;
begin
  if Node = nil then
    Exit;
  FMinAngle := Node.ReadAsSingle('MinAngle', 0);
  FMaxAngle := Node.ReadAsSingle('MaxAngle', 0);
  FProbability := Node.ReadAsSingle('Probability', 0);
  for I := Low(TXSeasonType) to High(TXSeasonType) do
    Covers[I].TileName := Node.ReadAsString(SeasonTypesAsString(I) + 'tilename', '');
end;

procedure TXAngleTileZoneItem.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  I: TXSeasonType;
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsSingle('MinAngle', FMinAngle);
    AParserStruct.WriteAsSingle('MaxAngle', FMaxAngle);
    AParserStruct.WriteAsSingle('Probability', FProbability);
    for I := Low(TXSeasonType) to High(TXSeasonType) do
      AParserStruct.WriteAsString(SeasonTypesAsString(I) + 'tilename', Covers[I].TileName);
  end;
end;

constructor TXAngleTileZonesCollection.Create;
begin
  inherited Create(TXAngleTileZoneItem);
end;

function TXAngleTileZonesCollection.GetAngleTileZoneItem(Index: Integer): TXAngleTileZoneItem;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXAngleTileZoneItem(Items[Index])
  else
    Result := nil;
end;

function TXAngleTileZonesCollection.AddAngleTileZoneItem: TXAngleTileZoneItem;
begin
  Result := TXAngleTileZoneItem(Add);
end;

procedure TXAngleTileZonesCollection.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXAngleTileZoneItem;
  I: Integer;
begin
  if Node <> nil then
  begin
    Clear;
    for I := 0 to Node.Count - 1 do
    begin
      Item := AddAngleTileZoneItem;
      Item.LoadFromStruct(Node.ChildByIndex[I]);
    end;
  end;
end;

procedure TXAngleTileZonesCollection.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  ParserStruct: TOSWParserStruct;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    for I := 0 to Count - 1 do
    begin
      ParserStruct := AParserStruct.AddChild('*');
      AngleTileZoneItem[I].SaveToStruct(ParserStruct);
    end;
  end;
end;

constructor TXPatternLocalZone.Create;
begin
  inherited Create;
  FLocalItemName := '';
  FLocalItem := nil;
  FFrequency := 0;
end;

destructor TXPatternLocalZone.Destroy;
begin
  FLocalItem := nil;
  inherited Destroy;
end;

procedure TXPatternLocalZone.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FLocalItemName := Node.ReadAsString('LocalItemName', '');
  FFrequency := Node.ReadAsSingle('Frequency', 0);
end;

procedure TXPatternLocalZone.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('LocalItemName', FLocalItemName);
    AParserStruct.WriteAsSingle('Frequency', FFrequency);
  end;
end;

destructor TXPatternLocalZonesList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXPatternLocalZonesList.GetPatternLocalZone(Index: Integer): TXPatternLocalZone;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXPatternLocalZone(Get(Index))
  else
    Result := nil;
end;

function TXPatternLocalZonesList.AddPatternLocalZone: TXPatternLocalZone;
begin
  Result := TXPatternLocalZone.Create;
  Add(Result);
end;

function TXPatternLocalZonesList.PatternLocalZoneByName(AName: string): TXPatternLocalZone;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(PatternLocalZone[I].FLocalItemName, AName) then
    begin
      Result := PatternLocalZone[I];
      Break;
    end;
end;

procedure TXPatternLocalZonesList.LoadFromStruct(Node: TOSWParserStruct);
var
  ParserStruct: TOSWParserStruct;
  I: Integer;
begin
  if Node <> nil then
  begin
    Clean;
    for I := 0 to Node.Count - 1 do
    begin
      ParserStruct := Node.ChildByIndex[I];
      AddPatternLocalZone.LoadFromStruct(ParserStruct);
    end;
  end;
end;

procedure TXPatternLocalZonesList.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  ParserStruct: TOSWParserStruct;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    for I := 0 to Count - 1 do
    begin
      ParserStruct := AParserStruct.AddChild('*');
      PatternLocalZone[I].SaveToStruct(ParserStruct);
    end;
  end;
end;

constructor TXPatternCover.Create;
begin
  inherited Create;
  FPatternName := '';
  FName := 'Pattern item';
  FPattern := nil;
  FMinHeight := 0;
  FMaxHeight := 0;
  FFrequency := 0;
  FMaxMapCount := MaxInt;
  FMaxBorderCount := MaxInt;
  FMinAngle := 0;
  FMaxAngle := 90;
  FMinDeltaHeight := -100;
  FMaxDeltaHeight := 100;
  FMinObjectAngle := 0;
  FMaxObjectAngle := 90;
  FOnMap := True;
  FOnBorder := False;
  FNoIntersect := False;
  FNoObjectsOnBorder := False;
  FBorderIntersect := True;
  FObjectAngleEnabled := False;
  FLastStand := False;
  FRandomAngle := True;
  FMapCount := 0;
  FBorderCount := 0;
  FTmpMapCount := 0;
  FTmpBorderCount := 0;
  FTmpSingle := 0;
  FHint := '';
  FLocalZones := TXPatternLocalZonesList.Create;
end;

destructor TXPatternCover.Destroy;
begin
  FLocalZones.Destroy;
  inherited Destroy;
end;

function TXPatternCover.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  MaxCount: Integer;
begin
  if Node <> nil then
  begin
    FPatternName := Node.ReadAsString('PatternName', '');
    FName := Node.ReadAsString('Name', FName);
    FMinHeight := Node.ReadAsSingle('MinHeight', 0);
    FMaxHeight := Node.ReadAsSingle('MaxHeight', 0);
    FFrequency := Node.ReadAsSingle('Frequency', 0);
    MaxCount := Node.ReadAsInteger('MaxCount', 0);
    FMaxMapCount := Node.ReadAsInteger('MaxMapCount', 0);
    FMaxBorderCount := Node.ReadAsInteger('MaxBorderCount', 0);
    FMinAngle := Node.ReadAsSingle('MinAngle', 0);
    FMaxAngle := Node.ReadAsSingle('MaxAngle', 0);
    FMinDeltaHeight := Node.ReadAsSingle('MinDeltaHeight', FMinDeltaHeight);
    FMaxDeltaHeight := Node.ReadAsSingle('MaxDeltaHeight', FMaxDeltaHeight);
    FMinObjectAngle := Node.ReadAsSingle('MinObjectAngle', FMinObjectAngle);
    FMaxObjectAngle := Node.ReadAsSingle('MaxObjectAngle', FMaxObjectAngle);
    FOnMap := Node.ReadAsBoolean('OnMap', False);
    FOnBorder := Node.ReadAsBoolean('OnBorder', False);
    FNoIntersect := Node.ReadAsBoolean('NoIntersect', False);
    FNoObjectsOnBorder := Node.ReadAsBoolean('NoObjectsOnBorder', False);
    FBorderIntersect := Node.ReadAsBoolean('BorderIntersect', True);
    FObjectAngleEnabled := Node.ReadAsBoolean('ObjectAngleEnabled', False);
    FLastStand := Node.ReadAsBoolean('LastStand', False);
    FRandomAngle := Node.ReadAsBoolean('RandomAngle', True);
    FHint := Node.ReadAsString('Hint', FHint);
    FLocalZones.LoadFromStruct(Node.Child['Pattern Local Zones']);
    if FOnBorder and (FMaxBorderCount = 0) then
      FMaxBorderCount := MaxCount;
    if FOnMap and (FMaxMapCount = 0) then
      FMaxMapCount := MaxCount;
    Result := True;
  end
  else
    Result := False;
end;

function TXPatternCover.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('PatternName', FPatternName);
    AParserStruct.WriteAsString('Name', FName);
    AParserStruct.WriteAsSingle('MinHeight', FMinHeight);
    AParserStruct.WriteAsSingle('MaxHeight', FMaxHeight);
    AParserStruct.WriteAsSingle('Frequency', FFrequency);
    AParserStruct.WriteAsInteger('MaxMapCount', FMaxMapCount);
    AParserStruct.WriteAsInteger('MaxBorderCount', FMaxBorderCount);
    AParserStruct.WriteAsSingle('MinAngle', FMinAngle);
    AParserStruct.WriteAsSingle('MaxAngle', FMaxAngle);
    AParserStruct.WriteAsSingle('MinDeltaHeight', FMinDeltaHeight);
    AParserStruct.WriteAsSingle('MaxDeltaHeight', FMaxDeltaHeight);
    AParserStruct.WriteAsSingle('MinObjectAngle', FMinObjectAngle);
    AParserStruct.WriteAsSingle('MaxObjectAngle', FMaxObjectAngle);
    AParserStruct.WriteAsBoolean('OnMap', FOnMap);
    AParserStruct.WriteAsBoolean('OnBorder', FOnBorder);
    AParserStruct.WriteAsBoolean('NoIntersect', FNoIntersect);
    AParserStruct.WriteAsBoolean('NoObjectsOnBorder', FNoObjectsOnBorder);
    AParserStruct.WriteAsBoolean('BorderIntersect', FBorderIntersect);
    AParserStruct.WriteAsBoolean('ObjectAngleEnabled', FObjectAngleEnabled);
    AParserStruct.WriteAsBoolean('LastStand', FLastStand);
    AParserStruct.WriteAsBoolean('RandomAngle', FRandomAngle);
    AParserStruct.WriteAsString('Hint', FHint);
    FLocalZones.SaveToStruct(AParserStruct.AddChild('Pattern Local Zones'));
    Result := True;
  end
  else
    Result := False;
end;

constructor TXPatternCoverList.Create;
begin
  inherited Create;
end;

destructor TXPatternCoverList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXPatternCoverList.GetPatternCover(Index: Integer): TXPatternCover;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXPatternCover(Get(Index))
  else
    Result := nil;
end;

function TXPatternCoverList.AddPatternCover: TXPatternCover;
begin
  Result := TXPatternCover.Create;
  Add(Result);
end;

function TXPatternCoverList.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  ParserStruct: TOSWParserStruct;
  I: Integer;
begin
  if Node <> nil then
  begin
    Clean;
    for I := 0 to Node.Count - 1 do
    begin
      ParserStruct := Node.ChildByIndex[I];
      AddPatternCover.LoadFromStruct(ParserStruct);
    end;
    Result := True;
  end
  else
    Result := False;
end;

function TXPatternCoverList.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
var
  ParserStruct: TOSWParserStruct;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    for I := 0 to Count - 1 do
    begin
      ParserStruct := AParserStruct.AddChild('*');
      PatternCover[I].SaveToStruct(ParserStruct);
    end;
    Result := True;
  end
  else
    Result := False;
end;

constructor TXTerrainLocalParams.Create;
begin
  inherited Create;
  FItemName := '';
  FItem := nil;
  FMapFrequency := 0;
  FBorderFrequency := 0;
  FOnMap := True;
  FOnBorder := True;
end;

function TXTerrainLocalParams.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    FItemName := Node.ReadAsString('ItemName', '');
    FMapFrequency := Node.ReadAsSingle('MapFrequency', 0);
    FBorderFrequency := Node.ReadAsSingle('BorderFrequency', 0);
    FOnMap := Node.ReadAsBoolean('OnMap', False);
    FOnBorder := Node.ReadAsBoolean('OnBorder', False);
    Result := True;
  end
  else
    Result := False;
end;

function TXTerrainLocalParams.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('ItemName', FItemName);
    AParserStruct.WriteAsSingle('MapFrequency', FMapFrequency);
    AParserStruct.WriteAsSingle('BorderFrequency', FBorderFrequency);
    AParserStruct.WriteAsBoolean('OnMap', FOnMap);
    AParserStruct.WriteAsBoolean('OnBorder', FOnBorder);
    Result := True;
  end
  else
    Result := False;
end;

destructor TXTerrainLocalPreset.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXTerrainLocalPreset.GetTerrainLocalParams(Index: Integer): TXTerrainLocalParams;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXTerrainLocalParams(Get(Index))
  else
    Result := nil;
end;

function TXTerrainLocalPreset.AddTerrainLocalParams: TXTerrainLocalParams;
begin
  Result := TXTerrainLocalParams.Create;
  Add(Result);
end;

function TXTerrainLocalPreset.GetTerrainLocalParamsByName(const S: string): TXTerrainLocalParams;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(TerrainLocalParams[I].FItemName, S) then
    begin
      Result := TerrainLocalParams[I];
      Break;
    end;
end;

procedure TXTerrainLocalPreset.LoadFromStruct(Node: TOSWParserStruct);
var
  L, N: TOSWParserStruct;
  I: Integer;
begin
  if Node = nil then
    Exit;
  Clean;
  FName := Node.ReadAsString('Name', '');
  FRed := Node.ReadAsInteger('Color.Red', 0);
  FGreen := Node.ReadAsInteger('Color.Green', 0);
  FBlue := Node.ReadAsInteger('Color.Blue', 0);
  L := Node.Child['LocalParams'];
  if L = nil then
    Exit;
  for I := 0 to L.Count - 1 do
  begin
    N := L.ChildByIndex[I];
    AddTerrainLocalParams.LoadFromStruct(N);
  end;
end;

procedure TXTerrainLocalPreset.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  Params, ParserStruct: TOSWParserStruct;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('Name', FName);
    AParserStruct.ReadAsInteger('Color.Red', FRed);
    AParserStruct.ReadAsInteger('Color.Green', FGreen);
    AParserStruct.ReadAsInteger('Color.Blue', FBlue);
    Params := AParserStruct.AddChild('LocalParams');
    for I := 0 to Count - 1 do
    begin
      ParserStruct := Params.AddChild('*');
      TerrainLocalParams[I].SaveToStruct(ParserStruct);
    end;
  end;
end;

constructor TXTerrainLocalPresetList.Create;
begin
  inherited Create;
  FCurrentIndex := -1;
end;

destructor TXTerrainLocalPresetList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXTerrainLocalPresetList.GetTerrainLocalPreset(Index: Integer): TXTerrainLocalPreset;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXTerrainLocalPreset(Get(Index))
  else
    Result := nil;
end;

function TXTerrainLocalPresetList.GetCurrentName: string;
begin
  if (FCurrentIndex > -1) and (FCurrentIndex < Count) then
    Result := TerrainLocalPreset[FCurrentIndex].FName
  else
    Result := '';
end;

procedure TXTerrainLocalPresetList.SetCurrentName(const Value: string);
var
  I: Integer;
begin
  I := IndexPresetByName[Value];
  if (I >= 0) and (I < Count) then
    FCurrentIndex := I;
end;

function TXTerrainLocalPresetList.AddTerrainLocalPreset: TXTerrainLocalPreset;
begin
  Result := TXTerrainLocalPreset.Create;
  Add(Result);
end;

procedure TXTerrainLocalPresetList.DeleteTerrainLocalPresetByName(S: string);
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
    if SameText(TerrainLocalPreset[I].FName, S) then
    begin
      DeleteAndFree(I);
      Break;
    end;
end;

function TXTerrainLocalPresetList.GetPresetByName(S: string): TXTerrainLocalPreset;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(TerrainLocalPreset[I].FName, S) then
    begin
      Result := TerrainLocalPreset[I];
      Break;
    end;
end;

function TXTerrainLocalPresetList.GetIndexPresetByName(AName: string): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(TerrainLocalPreset[I].FName, AName) then
    begin
      Result := I;
      Break;
    end;
end;

function TXTerrainLocalPresetList.CurrentPreset: TXTerrainLocalPreset;
begin
  if (FCurrentIndex > -1) and (FCurrentIndex < Count) then
    Result := TerrainLocalPreset[FCurrentIndex]
  else
    Result := nil;
end;

procedure TXTerrainLocalPresetList.LoadFromStruct(Node: TOSWParserStruct);
var
  ParserStruct: TOSWParserStruct;
  I: Integer;
begin
  if Node <> nil then
  begin
    Clean;
    for I := 0 to Node.Count - 1 do
    begin
      ParserStruct := Node.ChildByIndex[I];
      AddTerrainLocalPreset.LoadFromStruct(ParserStruct);
    end;
  end;
end;

procedure TXTerrainLocalPresetList.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  ParserStruct: TOSWParserStruct;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    for I := 0 to Count - 1 do
    begin
      ParserStruct := AParserStruct.AddChild('*');
      TerrainLocalPreset[I].SaveToStruct(ParserStruct);
    end;
  end;
end;

constructor TXLightPatternItem.Create;
begin
  inherited Create;
  FID := '';
  FFrequency := 0;
end;

procedure TXLightPatternItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FID := Node.ReadAsString('ID', '');
  FFrequency := Node.ReadAsSingle('Frequency', 0);
end;

procedure TXLightPatternItem.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('ID', FID);
    AParserStruct.WriteAsSingle('Frequency', FFrequency);
  end;
end;

destructor TXLightPatternList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXLightPatternList.GetLightPattern(Index: Integer): TXLightPatternItem;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXLightPatternItem(Get(Index))
  else
    Result := nil;
end;

function TXLightPatternList.AddLightPattern: TXLightPatternItem;
begin
  Result := TXLightPatternItem.Create;
  Add(Result);
end;

procedure TXLightPatternList.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  Item: TXLightPatternItem;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    Clean;
    for I := 0 to AParserStruct.Count - 1 do
    begin
      Item := AddLightPattern;
      Item.LoadFromStruct(AParserStruct.ChildByIndex[I]);
    end;
  end;
end;

procedure TXLightPatternList.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  ParserStruct: TOSWParserStruct;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    for I := 0 to Count - 1 do
    begin
      ParserStruct := AParserStruct.AddChild('*');
      LightPattern[I].SaveToStruct(ParserStruct);
    end;
  end;
end;

constructor TXClimaticZoneItem.Create(Collection: TCollection);
var
  I: TXSeasonType;
begin
  inherited Create(Collection);
  FName := '';
  FHeightTileZonesCollection := TXHeightTileZonesCollection.Create;
  FAngleTileZonesCollection := TXAngleTileZonesCollection.Create;
  FPatternCoverList := TXPatternCoverList.Create;
  FTerrainLocalPresetList := TXTerrainLocalPresetList.Create;
  for I := Low(TXSeasonType) to High(TXSeasonType) do
    LightPatterns[I] := TXLightPatternList.Create;
end;

destructor TXClimaticZoneItem.Destroy;
var
  I: TXSeasonType;
begin
  FHeightTileZonesCollection.Destroy;
  FAngleTileZonesCollection.Destroy;
  FPatternCoverList.Destroy;
  FTerrainLocalPresetList.Destroy;
  for I := Low(TXSeasonType) to High(TXSeasonType) do
    LightPatterns[I].Destroy;
  inherited Destroy;
end;

procedure TXClimaticZoneItem.LoadFromStruct(Node: TOSWParserStruct);
var
  ParserStruct: TOSWParserStruct;
  I: TXSeasonType;
begin
  if Node = nil then
    Exit;
  FName := Node.ReadAsString('Name', '');
  ParserStruct := Node.Child['HeightTileZones'];
  FHeightTileZonesCollection.LoadFromStruct(ParserStruct);
  ParserStruct := Node.Child['AngleTileZones'];
  FAngleTileZonesCollection.LoadFromStruct(ParserStruct);
  ParserStruct := Node.Child['PatternCovers'];
  FPatternCoverList.LoadFromStruct(ParserStruct);
  ParserStruct := Node.Child['LocalPresets'];
  FTerrainLocalPresetList.LoadFromStruct(ParserStruct);
  ParserStruct := Node.Child['LightPatterns'];
  if ParserStruct = nil then
    Exit;
  for I := Low(TXSeasonType) to High(TXSeasonType) do
    LightPatterns[I].LoadFromStruct(ParserStruct.Child[SeasonTypeToStr(I)]);
end;

procedure TXClimaticZoneItem.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  ParserStruct, SeasonStruct: TOSWParserStruct;
  I: TXSeasonType;
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('Name', FName);
    ParserStruct := AParserStruct.AddChild('HeightTileZones');
    FHeightTileZonesCollection.SaveToStruct(ParserStruct);
    ParserStruct := AParserStruct.AddChild('AngleTileZones');
    FAngleTileZonesCollection.SaveToStruct(ParserStruct);
    ParserStruct := AParserStruct.AddChild('PatternCovers');
    FPatternCoverList.SaveToStruct(ParserStruct);
    ParserStruct := AParserStruct.AddChild('LocalPresets');
    FTerrainLocalPresetList.SaveToStruct(ParserStruct);
    ParserStruct := AParserStruct.AddChild('LightPatterns');
    for I := Low(TXSeasonType) to High(TXSeasonType) do
    begin
      SeasonStruct := ParserStruct.AddChild(SeasonTypeToStr(I));
      LightPatterns[I].SaveToStruct(SeasonStruct);
    end;
  end;
end;

constructor TXClimaticZonesCollection.Create;
begin
  inherited Create(TXClimaticZoneItem);
  FProject := nil;
  SetCurrentIndex(-1);
end;

function TXClimaticZonesCollection.GetClimaticZoneItem(Index: Integer): TXClimaticZoneItem;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXClimaticZoneItem(Items[Index])
  else
    Result := nil;
end;

procedure TXClimaticZonesCollection.SetCurrentIndex(Value: Integer);
begin
  FCurrentIndex := Value;
  if (Value > -1) and (Value < Count) then
    if ClimaticZoneItem[Value].FTerrainLocalPresetList.Count > 0 then
      ClimaticZoneItem[Value].FTerrainLocalPresetList.FCurrentIndex := 0
    else
      ClimaticZoneItem[Value].FTerrainLocalPresetList.FCurrentIndex := -1;
end;

function TXClimaticZonesCollection.AddClimaticZoneItem: TXClimaticZoneItem;
begin
  Result := TXClimaticZoneItem(Add);
end;

function TXClimaticZonesCollection.CurrentClimaticZone: TXClimaticZoneItem;
begin
  if (FCurrentIndex > -1) and (FCurrentIndex < Count) then
    Result := ClimaticZoneItem[FCurrentIndex]
  else
    Result := nil;
end;

function TXClimaticZonesCollection.ClimaticZoneByName(S: string): TXClimaticZoneItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(ClimaticZoneItem[I].FName, S) then
    begin
      Result := ClimaticZoneItem[I];
      Break;
    end;
end;

function TXClimaticZonesCollection.ClimaticZoneIndexByName(AName: string): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(ClimaticZoneItem[I].FName, AName) then
    begin
      Result := I;
      Break;
    end;
end;

procedure TXClimaticZonesCollection.FindTileIndicesByNames;
var
  I, J, K: Integer;
  Season: TXSeasonType;
begin
  for I := 0 to Count - 1 do
  begin
    for J := 0 to ClimaticZoneItem[I].HeightTileZonesCollection.Count - 1 do
      for K := 0 to ClimaticZoneItem[I].HeightTileZonesCollection.HeightTileZoneItem[J].TileCovers.Count - 1 do
        for Season := Low(TXSeasonType) to High(TXSeasonType) do
          ClimaticZoneItem[I].HeightTileZonesCollection.HeightTileZoneItem[J].TileCovers.TileCoverItem[K].Covers[Season].Tile :=
            TXProject(FProject).Map.SeasonSet.Season[Season].FindTileBlock(
              ClimaticZoneItem[I].HeightTileZonesCollection.HeightTileZoneItem[J].TileCovers.TileCoverItem[K].Covers[Season].TileName);
    for J := 0 to ClimaticZoneItem[I].AngleTileZonesCollection.Count - 1 do
      for Season := Low(TXSeasonType) to High(TXSeasonType) do
        ClimaticZoneItem[I].AngleTileZonesCollection.AngleTileZoneItem[J].Covers[Season].Tile :=
          TXProject(FProject).Map.SeasonSet.Season[Season].FindTileBlock(
            ClimaticZoneItem[I].AngleTileZonesCollection.AngleTileZoneItem[J].Covers[Season].TileName);
  end;
end;

procedure TXClimaticZonesCollection.SetLocalParamsItemsByNames;
var
  I, J, K: Integer;
  Presets: TXTerrainLocalPresetList;
begin
  for I := 0 to Count - 1 do
  begin
    Presets := ClimaticZoneItem[I].FTerrainLocalPresetList;
    for J := 0 to Presets.Count - 1 do
      for K := 0 to Presets.TerrainLocalPreset[J].Count - 1 do
        Presets.TerrainLocalPreset[J].TerrainLocalParams[K].FItem :=
          TXProject(FProject).MapGen.LocalParams.ItemByName[Presets.TerrainLocalPreset[J].TerrainLocalParams[K].FItemName];
  end;
end;

procedure TXClimaticZonesCollection.FindPatternsByNames;
var
  I, J: Integer;
  Cover: TXPatternCover;
begin
  for I := 0 to Count - 1 do
    for J := 0 to ClimaticZoneItem[I].FPatternCoverList.Count - 1 do
    begin
      Cover := ClimaticZoneItem[I].FPatternCoverList.PatternCover[J];
      Cover.FPattern := TXProject(FProject).Resource.PatternCollection.PatternByName[Cover.PatternName];
    end;
end;

procedure TXClimaticZonesCollection.FindPatternLocalZonesByNames;
var
  I, J, K: Integer;
  Zone: TXPatternLocalZone;
begin
  for I := 0 to Count - 1 do
    for J := 0 to ClimaticZoneItem[I].FPatternCoverList.Count - 1 do
      for K := 0 to ClimaticZoneItem[I].FPatternCoverList.PatternCover[J].FLocalZones.Count - 1 do
      begin
        Zone := ClimaticZoneItem[I].FPatternCoverList.PatternCover[J].FLocalZones.PatternLocalZone[K];
        Zone.FLocalItem := TXProject(FProject).MapGen.LocalParams.ItemByName[Zone.FLocalItemName];
      end;
end;

procedure TXClimaticZonesCollection.Initialize;
begin
  FindTileIndicesByNames;
  SetLocalParamsItemsByNames;
  FindPatternsByNames;
  FindPatternLocalZonesByNames;
  if (FCurrentIndex < 0) and (Count > 0) then
    SetCurrentIndex(0);
end;

procedure TXClimaticZonesCollection.LoadFromFile(FileName: string);
var
  Stream: TStream;
begin
  if not FileStreamExists(FileName) then
    Exit;
  Stream := CreateFileStream(FileName);
  try
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXClimaticZonesCollection.LoadFromStream(Stream: TStream);
var
  Item: TXClimaticZoneItem;
  I: Integer;
  ParserStruct: TOSWParserStruct;
  Parser: TOSWParserEx;
begin
  Clear;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  if Parser.Count > 0 then
  begin
    ParserStruct := Parser.Section[0].Child['ClimaticZones'];
    if ParserStruct <> nil then
      for I := 0 to ParserStruct.Count - 1 do
      begin
        Item := AddClimaticZoneItem;
        Item.LoadFromStruct(ParserStruct.ChildByIndex[I]);
      end;
  end;
  Parser.Free;
end;

procedure TXClimaticZonesCollection.SaveToFile(S: string);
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

procedure TXClimaticZonesCollection.SaveToStream(Stream: TStream);
var
  Zones, ParserStruct: TOSWParserStruct;
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Zones := Parser.AddSection(nil, '', '', '').AddChild('ClimaticZones');
  for I := 0 to Count - 1 do
  begin
    ParserStruct := Zones.AddChild('*');
    ClimaticZoneItem[I].SaveToStruct(ParserStruct);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

function TXPresetParamsList.GetPresetParams(Index: Integer): TXPresetParams;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXPresetParams(Get(Index))
  else
    Result := nil;
end;

function TXClimaticZoneParams.GetPresetByParams(Height, MaxHeight, Angle: Single): Integer;
var
  Count, Selected, I: Integer;
begin
  Count := 0;
  for I := 0 to FPresets.Count - 1 do
    if (FPresets.PresetParams[I].MinHeight <= Height) and (FPresets.PresetParams[I].MaxHeight >= MaxHeight) and
      (FPresets.PresetParams[I].MinAngle <= Angle) and (FPresets.PresetParams[I].MaxAngle >= Angle) then
      Inc(Count);
  if Count = 0 then
  begin
    Result := 0;
    Exit;
  end;
  Selected := Random(Count);
  if Selected = 0 then
  begin
    Result := 0;
    Exit;
  end;
  Count := 0;
  for I := 0 to FPresets.Count - 1 do
    if (FPresets.PresetParams[I].MinHeight < Height) and (FPresets.PresetParams[I].MaxHeight > MaxHeight) and
      (FPresets.PresetParams[I].MinAngle < Angle) and (FPresets.PresetParams[I].MaxAngle > Angle) then
    begin
      Inc(Count);
      if Count = Selected then
      begin
        Result := I;
        Exit;
      end;
    end;
  Result := 0;
end;

constructor TXClimaticZoneParamsList.Create;
begin
  inherited Create;
  FProject := nil;
end;

destructor TXClimaticZoneParamsList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXClimaticZoneParamsList.GetClimaticZoneParams(Index: Integer): TXClimaticZoneParams;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXClimaticZoneParams(Get(Index))
  else
    Result := nil;
end;

procedure TXClimaticZoneParamsList.FindTileIndicesByNames;
var
  I, J: Integer;
begin
  for I := 0 to Count - 1 do
    for J := 0 to ClimaticZoneParams[I].TileNames.Count - 1 do
      ClimaticZoneParams[I].TileIndices.Add(
        TXProject(FProject).Map.SeasonSet.DefaultSeason.FindTileBlock(ClimaticZoneParams[I].TileNames[J]));
end;

procedure TXClimaticZoneParamsList.Initialize;
begin
  FindTileIndicesByNames;
end;

function TXClimaticZoneParamsList.GetClimaticZoneIndexByParams(Tile: Integer): Integer;
var
  ZoneCount, Current, Selected, I, J: Integer;
begin
  ZoneCount := 0;
  for I := 0 to Count - 1 do
    for J := 0 to ClimaticZoneParams[I].TileIndices.Count - 1 do
      if ClimaticZoneParams[I].TileIndices[J] = Tile then
      begin
        Inc(ZoneCount);
        Break;
      end;
  if ZoneCount = 0 then
  begin
    Result := 0;
    Exit;
  end;
  Selected := Random(ZoneCount);
  if Selected = 0 then
  begin
    Result := 0;
    Exit;
  end;
  Current := 0;
  for I := 0 to Count - 1 do
    for J := 0 to ClimaticZoneParams[I].TileIndices.Count - 1 do
      if ClimaticZoneParams[I].TileIndices[J] = Tile then
      begin
        Inc(Current);
        if Current = Selected then
        begin
          Result := I;
          Exit;
        end;
        Break;
      end;
end;

end.
