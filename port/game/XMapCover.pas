unit XMapCover;
{$I oc3.inc}

{ Map cover definitions of the map generator (native unit XMapCover, 0x72F3EC..0x731D6C): local terrain parameter
  sets, tile covers per height and slope zone, pattern covers, local presets, light patterns and the climatic
  zones that group them, plus the climatic zone parameter list. Everything is read from definition files
  (OSWSerializer structs); the Sub_00731498..Sub_00731750 passes resolve names to tile indices, local parameter
  items and patterns. The random choices (Sub_007319C0, Sub_00731C38) use OC3Random like the game's System.Random:
  map generation must stay bit-exact. Ported from this repository's decomp/ recovery (including the accepted
  XMapCover source revisions of decomp/recovered) and the disassembly of the game binary. }

interface

uses
  Classes, SysUtils, OC3Random, OSWPersistentClasses, OSWSerializer, OSWVectorLists, XPatternFreqs, XPattern;

type
  TXTerrainLocalParamsItem = class(TCollectionItem)
  public
    FName: AnsiString;                        { 0C }
    FHillPointsDensity: Single;               { 10 }
    FMaxHillsHeight: Single;                  { 14 }
    FHillsHeightFactor: Single;               { 18 }
    FGlobalMixFactor: Single;                 { 1C }
    FLocalMixFactor: Single;                  { 20 }
    FOffsetRadius: Single;                    { 24 }
    FSmoothLevel: Single;                     { 28 }
    FSmoothPasses: Integer;                   { 2C }
    FSmoothFactor: Single;                    { 30 }
    FMinHeight: Single;                       { 34 }
    FMaxHeight: Single;                       { 38 }
    FCriticalPointsDist: Single;              { 3C }
    constructor Create(ACollection: TCollection); override;             { 0x72F3EC }
    procedure Assign(Source: TPersistent); override;                    { 0x72F4D8 }
    procedure Sub_0072F54C(Node: TOSWParserStruct);                     { LoadFromStruct }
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

  TXTerrainLocalParamsCollection = class(TCollection)
  public
    FOwnerObject: TObject;                    { 18 published as Owner }
    constructor Create;                                                 { 0x72F7B8 }
    procedure Notify(Item: TCollectionItem; Action: TCollectionNotification); override; { 0x72F808 }
    procedure Assign(Source: TPersistent); override;                    { 0x72F894 }
    function Sub_0072F7F4(Index: Integer): TXTerrainLocalParamsItem;    { item }
    function Sub_0072F8B8: TXTerrainLocalParamsItem;                    { add }
    function Sub_0072F8C4(Item: TXTerrainLocalParamsItem): Integer;     { index of }
    function Sub_0072F904(const AName: AnsiString): TXTerrainLocalParamsItem; { by name }
    procedure Sub_0072F958(const FileName: AnsiString);                 { LoadFromFile }
    procedure Sub_0072F9B8(Stream: TStream);                            { LoadFromStream }
  published
    property Owner: TObject read FOwnerObject write FOwnerObject;
  end;

  TXTileCover = record
    Tile: Integer;                            { 00 }
    TileName: AnsiString;                     { 04 }
  end;

  TXTileCoverItem = class(TCollectionItem)
  public
    FFrequency: Single;                       { 0C }
    FCovers: array[0..3] of TXTileCover;      { 10 one per season }
    constructor Create(ACollection: TCollection); override;             { 0x72FA68 }
    procedure Sub_0072FACC(Node: TOSWParserStruct);                     { LoadFromStruct }
  published
    property Frequency: Single read FFrequency write FFrequency;
  end;

  TXTileCoverCollection = class(TCollection)
  public
    constructor Create;                                                 { 0x72FB90 }
    function Sub_0072FBCC: TXTileCoverItem;                             { add }
    function Sub_0072FBD8(Index: Integer): TXTileCoverItem;             { item or nil }
    procedure Sub_0072FC00(Node: TOSWParserStruct);                     { LoadFromStruct }
  end;

  TXHeightTileZoneItem = class(TCollectionItem)
  public
    FName: AnsiString;                        { 0C }
    FMinHeight: Single;                       { 10 }
    FMaxHeight: Single;                       { 14 }
    FTileCovers: TXTileCoverCollection;       { 18 }
    constructor Create(ACollection: TCollection); override;             { 0x72FC48 }
    destructor Destroy; override;                                       { 0x72FD04 }
    procedure Sub_0072FD34(Node: TOSWParserStruct);                     { LoadFromStruct }
  published
    property Name: AnsiString read FName write FName;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property TileCovers: TXTileCoverCollection read FTileCovers write FTileCovers;
  end;

  TXHeightTileZonesCollection = class(TCollection)
  public
    constructor Create;                                                 { 0x72FE14 }
    function Sub_0072FE50: TXHeightTileZoneItem;                        { add }
    function Sub_0072FE5C(Index: Integer): TXHeightTileZoneItem;        { item or nil }
    procedure Sub_0072FE84(Node: TOSWParserStruct);                     { LoadFromStruct }
  end;

  TXAngleTileZoneItem = class(TCollectionItem)
  public
    FMinAngle: Single;                        { 0C }
    FMaxAngle: Single;                        { 10 }
    FProbability: Single;                     { 14 }
    FCovers: array[0..3] of TXTileCover;      { 18 }
    constructor Create(ACollection: TCollection); override;             { 0x72FED4 }
    procedure Sub_0072FF44(Node: TOSWParserStruct);                     { LoadFromStruct }
  published
    property MinAngle: Single read FMinAngle write FMinAngle;
    property MaxAngle: Single read FMaxAngle write FMaxAngle;
    property Probability: Single read FProbability write FProbability;
  end;

  TXAngleTileZonesCollection = class(TCollection)
  public
    constructor Create;                                                 { 0x730054 }
    function Sub_00730090(Index: Integer): TXAngleTileZoneItem;         { item or nil }
    function Sub_007300B8: TXAngleTileZoneItem;                         { add }
    procedure Sub_007300C4(Node: TOSWParserStruct);                     { LoadFromStruct }
  end;

  { 0x72E8D0, InstanceSize $10 }
  TXPatternLocalZone = class(TObject)
  public
    FLocalItemName: AnsiString;               { 04 }
    FLocalItem: TXTerrainLocalParamsItem;     { 08 resolved by Sub_00731750 }
    FFrequency: Single;                       { 0C }
    constructor Create;                                                 { 0x730114 }
    destructor Destroy; override;                                       { 0x73015C }
    procedure Sub_00730188(Node: TOSWParserStruct);                     { LoadFromStruct }
  end;

  TXPatternLocalZonesList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                                       { 0x730224 }
    function Sub_00730250(Index: Integer): TXPatternLocalZone;          { item or nil }
    function Sub_00730274: TXPatternLocalZone;                          { add }
    function Sub_00730294(const AName: AnsiString): TXPatternLocalZone; { by local item name }
    procedure Sub_0073031C(Node: TOSWParserStruct);                     { LoadFromStruct }
  end;

  { 0x72EA2C, InstanceSize $60 }
  TXPatternCover = class(TObject)
  public
    FPatternName: AnsiString;                 { 04 }
    FName: AnsiString;                        { 08 }
    FPattern: TXPattern;                      { 0C resolved by Sub_007316D4 }
    FMinHeight: Single;                       { 10 }
    FMaxHeight: Single;                       { 14 }
    FFrequency: Single;                       { 18 }
    FMaxMapCount: Integer;                    { 1C }
    FMaxBorderCount: Integer;                 { 20 }
    FMinAngle: Single;                        { 24 }
    FMaxAngle: Single;                        { 28 }
    FMinDeltaHeight: Single;                  { 2C }
    FMaxDeltaHeight: Single;                  { 30 }
    FMinObjectAngle: Single;                  { 34 }
    FMaxObjectAngle: Single;                  { 38 }
    FOnMap: Boolean;                          { 3C }
    FOnBorder: Boolean;                       { 3D }
    FNoIntersect: Boolean;                    { 3E }
    FNoObjectsOnBorder: Boolean;              { 3F }
    FBorderIntersect: Boolean;                { 40 }
    FObjectAngleEnabled: Boolean;             { 41 }
    FLastStand: Boolean;                      { 42 }
    FRandomAngle: Boolean;                    { 43 }
    FField44: Integer;                        { 44 generator counters, cleared by the constructor }
    FField48: Integer;                        { 48 }
    FField4C: Integer;                        { 4C }
    FField50: Integer;                        { 50 }
    FField54: Integer;                        { 54 }
    FHint: AnsiString;                        { 58 }
    FLocalZones: TXPatternLocalZonesList;     { 5C }
    constructor Create;                                                 { 0x73036C }
    destructor Destroy; override;                                       { 0x730468 }
    function Sub_00730498(Node: TOSWParserStruct): Boolean;             { LoadFromStruct }
  end;

  TXPatternCoverList = class(TPersistentObjectList)
  public
    constructor Create; override;                                       { 0x7308E0 }
    destructor Destroy; override;                                       { 0x730918 }
    function Sub_00730944(Index: Integer): TXPatternCover;              { item or nil }
    function Sub_00730968: TXPatternCover;                              { add }
    function Sub_00730988(Node: TOSWParserStruct): Boolean;             { LoadFromStruct }
  end;

  { 0x72EB8C, InstanceSize $18: one local parameter set of a preset }
  TXTerrainLocalParams = class(TObject)
  public
    FItemName: AnsiString;                    { 04 }
    FItem: TXTerrainLocalParamsItem;          { 08 resolved by Sub_0073161C }
    FMapFrequency: Single;                    { 0C }
    FBorderFrequency: Single;                 { 10 }
    FOnMap: Boolean;                          { 14 }
    FOnBorder: Boolean;                       { 15 }
    constructor Create;                                                 { 0x7309DC }
    function Sub_00730A30(Node: TOSWParserStruct): Boolean;             { LoadFromStruct }
  end;

  TXTerrainLocalPreset = class(TPersistentObjectList)
  public
    FName: AnsiString;                        { 1C }
    FRed: Integer;                            { 20 }
    FGreen: Integer;                          { 24 }
    FBlue: Integer;                           { 28 }
    destructor Destroy; override;                                       { 0x730B44 }
    function Sub_00730B70(Index: Integer): TXTerrainLocalParams;        { item or nil }
    function Sub_00730B94: TXTerrainLocalParams;                        { add }
    procedure Sub_00730BB4(Node: TOSWParserStruct);                     { LoadFromStruct }
  published
    property Name: AnsiString read FName write FName;
    property Red: Integer read FRed write FRed;
    property Green: Integer read FGreen write FGreen;
    property Blue: Integer read FBlue write FBlue;
  end;

  TXTerrainLocalPresetList = class(TPersistentObjectList)
  public
    FCurrentIndex: Integer;                   { 1C }
    constructor Create; override;                                       { 0x730D04 }
    destructor Destroy; override;                                       { 0x730D40 }
    function Sub_00730D6C(Index: Integer): TXTerrainLocalPreset;        { item or nil }
    function GetCurrentName: AnsiString;                                { 0x730D90 }
    procedure SetCurrentName(const Value: AnsiString);                  { 0x730DC4 }
    function Sub_00730DDC: TXTerrainLocalPreset;                        { add }
    function Sub_00730DFC(const AName: AnsiString): Integer;            { index by name }
    function Sub_00730E7C: TXTerrainLocalPreset;                        { current preset }
    procedure Sub_00730E94(Node: TOSWParserStruct);                     { LoadFromStruct }
  published
    property CurrentIndex: Integer read FCurrentIndex write FCurrentIndex;
    property CurrentName: AnsiString read GetCurrentName write SetCurrentName;
  end;

  TXLightPatternItem = class(TObject)
  public
    FID: AnsiString;                          { 04 }
    FFrequency: Single;                       { 08 }
    constructor Create;                                                 { 0x730EE4 }
    procedure Sub_00730F28(Node: TOSWParserStruct);                     { LoadFromStruct }
  end;

  TXLightPatternList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                                       { 0x730FB8 }
    function Sub_00730FE4(Index: Integer): TXLightPatternItem;          { item or nil }
    function Sub_00731008: TXLightPatternItem;                          { add }
    procedure Sub_00731028(Node: TOSWParserStruct);                     { LoadFromStruct }
  end;

  { 0x72F000, InstanceSize $34 }
  TXClimaticZoneItem = class(TCollectionItem)
  public
    FName: AnsiString;                                  { 0C }
    FHeightTileZonesCollection: TXHeightTileZonesCollection; { 10 }
    FAngleTileZonesCollection: TXAngleTileZonesCollection;   { 14 }
    FPatternCoverList: TXPatternCoverList;              { 18 }
    FTerrainLocalPresetList: TXTerrainLocalPresetList;  { 1C }
    FArmyPatterns: TXPatternFreqs;                      { 20 not created here }
    FLightPatterns: array[0..3] of TXLightPatternList;  { 24 one per season }
    constructor Create(ACollection: TCollection); override;             { 0x731078 }
    destructor Destroy; override;                                       { 0x731118 }
    procedure Sub_00731184(Node: TOSWParserStruct);                     { LoadFromStruct }
  published
    property Name: AnsiString read FName write FName;
    property HeightTileZonesCollection: TXHeightTileZonesCollection read FHeightTileZonesCollection write FHeightTileZonesCollection;
    property AngleTileZonesCollection: TXAngleTileZonesCollection read FAngleTileZonesCollection write FAngleTileZonesCollection;
    property PatternCoverList: TXPatternCoverList read FPatternCoverList write FPatternCoverList;
    property TerrainLocalPresetList: TXTerrainLocalPresetList read FTerrainLocalPresetList write FTerrainLocalPresetList;
    property ArmyPatterns: TXPatternFreqs read FArmyPatterns write FArmyPatterns;
  end;

  TXClimaticZonesCollection = class(TCollection)
  public
    FProject: TObject;                        { 18 TXProject }
    FCurrentIndex: Integer;                   { 1C }
    constructor Create;                                                 { 0x731314 }
    function Sub_00731360(Index: Integer): TXClimaticZoneItem;          { item or nil }
    procedure SetCurrentIndex(Value: Integer);                          { 0x731388 }
    function Sub_007313DC: TXClimaticZoneItem;                          { add }
    function Sub_007313E8: TXClimaticZoneItem;                          { current zone }
    function Sub_00731414(const AName: AnsiString): Integer;            { index by name }
    procedure Sub_00731498;                                             { resolve tile names }
    procedure Sub_0073161C;                                             { resolve local parameter items }
    procedure Sub_007316D4;                                             { resolve patterns }
    procedure Sub_00731750;                                             { resolve pattern local zones }
    procedure Sub_00731818;                                             { resolve all }
    procedure Sub_00731854(const FileName: AnsiString);                 { LoadFromFile }
    procedure Sub_007318EC(Stream: TStream);                            { LoadFromStream }
  published
    property Project: TObject read FProject write FProject;
    property CurrentIndex: Integer read FCurrentIndex write SetCurrentIndex;
  end;

  { PORT: the classes of the climatic zone parameter items are not created in this unit (layout from 0x7319C0,
    0x731B6C and 0x731C38 only) }
  TXClimaticZoneRange = class(TObject)
  public
    FField04: Single;                         { 04 upper bound of the first value }
    FField08: Single;                         { 08 lower bound of the second value }
    FField0C: Single;                         { 0C lower bound of the third value }
    FField10: Single;                         { 10 upper bound of the third value }
  end;

  TXClimaticZoneParams = class(TObject)
  public
    FName: AnsiString;                        { 04 }
    FTileNames: TStrings;                     { 08 }
    FTiles: TIntegerList;                     { 0C }
    FRanges: TPersistentObjectList;           { 10 TXClimaticZoneRange }
    function Sub_007319C0(A, B, C: Single): Integer;                    { random matching range }
  end;

  TXClimaticZoneParamsList = class(TPersistentObjectList)
  public
    FProject: TObject;                        { 1C TXProject }
    constructor Create; override;                                       { 0x731AE0 }
    destructor Destroy; override;                                       { 0x731B1C }
    function Sub_00731B48(Index: Integer): TXClimaticZoneParams;        { item or nil }
    procedure Sub_00731B6C;                                             { resolve tile names }
    procedure Sub_00731C30;
    function Sub_00731C38(Tile: Integer): Integer;                      { random zone containing a tile }
  published
    property Project: TObject read FProject write FProject;
  end;

function Sub_0073199C(List: TPersistentObjectList; Index: Integer): TXClimaticZoneRange;

implementation

uses
  D7Compare, OSWApplicationFileIO, XSeasonType, GameUnit158, XTerrainData, XSeason, XMap, XResource, XProject, XMapGenerator;

{ ------------------------------------------------------------------ TXTerrainLocalParamsItem }

constructor TXTerrainLocalParamsItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FName := 'Local' + IntToStr(ACollection.Count - 1);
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
var
  S: TXTerrainLocalParamsItem;
begin
  if not (Source is TXTerrainLocalParamsItem) then
    Exit;
  S := TXTerrainLocalParamsItem(Source);
  FName := S.FName;
  FHillPointsDensity := S.FHillPointsDensity;
  FMaxHillsHeight := S.FMaxHillsHeight;
  FHillsHeightFactor := S.FHillsHeightFactor;
  FGlobalMixFactor := S.FGlobalMixFactor;
  FLocalMixFactor := S.FLocalMixFactor;
  FOffsetRadius := S.FOffsetRadius;
  FSmoothLevel := S.FSmoothLevel;
  FSmoothPasses := S.FSmoothPasses;
  FSmoothFactor := S.FSmoothFactor;
  FMinHeight := S.FMinHeight;
  FMaxHeight := S.FMaxHeight;
  FCriticalPointsDist := S.FCriticalPointsDist;
end;

procedure TXTerrainLocalParamsItem.Sub_0072F54C(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FName := Node.Sub_00896BAC('Name', FName);
  FHillPointsDensity := Node.Sub_00896B1C('HillPointsDensity', 0);
  FMaxHillsHeight := Node.Sub_00896B1C('MaxHillsHeight', 0);
  FHillsHeightFactor := Node.Sub_00896B1C('HillsHeightFactor', 0);
  FGlobalMixFactor := Node.Sub_00896B1C('GlobalMixFactor', 0);
  FLocalMixFactor := Node.Sub_00896B1C('LocalMixFactor', 0);
  FOffsetRadius := Node.Sub_00896B1C('OffsetRadius', 0);
  FSmoothLevel := Node.Sub_00896B1C('SmoothLevel', 0);
  FSmoothPasses := Node.Sub_00896A8C('SmoothPasses', 0);
  FSmoothFactor := Node.Sub_00896B1C('SmoothFactor', FSmoothFactor);
  FMinHeight := Node.Sub_00896B1C('MinHeight', 0);
  FMaxHeight := Node.Sub_00896B1C('MaxHeight', 0);
  FCriticalPointsDist := Node.Sub_00896B1C('CriticalPointsDist', FCriticalPointsDist);
end;

{ ------------------------------------------------------------------ TXTerrainLocalParamsCollection }

constructor TXTerrainLocalParamsCollection.Create;
begin
  inherited Create(TXTerrainLocalParamsItem);
end;

{ the owner (the map generator) keeps two per-item arrays (+$90, +$94) sized to the item count }
procedure TXTerrainLocalParamsCollection.Notify(Item: TCollectionItem; Action: TCollectionNotification);
var
  G: TXMapGenerator;
begin
  inherited Notify(Item, Action);
  if FOwnerObject = nil then
    Exit;
  G := TXMapGenerator(FOwnerObject);
  if (Count <> High(G.FField0090)) or (Count <> High(G.FField0094)) then
  begin
    SetLength(G.FField0090, Count);
    SetLength(G.FField0094, Count);
  end;
end;

procedure TXTerrainLocalParamsCollection.Assign(Source: TPersistent);
begin
  if Source is TXTerrainLocalParamsCollection then
    inherited Assign(Source);
end;

function TXTerrainLocalParamsCollection.Sub_0072F7F4(Index: Integer): TXTerrainLocalParamsItem;
begin
  Result := TXTerrainLocalParamsItem(Items[Index]);
end;

function TXTerrainLocalParamsCollection.Sub_0072F8B8: TXTerrainLocalParamsItem;
begin
  Result := TXTerrainLocalParamsItem(Add);
end;

function TXTerrainLocalParamsCollection.Sub_0072F8C4(Item: TXTerrainLocalParamsItem): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if Item = Sub_0072F7F4(I) then
    begin
      Result := I;
      Exit;
    end;
end;

function TXTerrainLocalParamsCollection.Sub_0072F904(const AName: AnsiString): TXTerrainLocalParamsItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(Sub_0072F7F4(I).FName, AName) then
    begin
      Result := Sub_0072F7F4(I);
      Exit;
    end;
end;

procedure TXTerrainLocalParamsCollection.Sub_0072F958(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if not OSWApplicationFileIO.Sub_004C3618(FileName) then
    Exit;
  Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $20, False);
  try
    Sub_0072F9B8(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXTerrainLocalParamsCollection.Sub_0072F9B8(Stream: TStream);
var
  Doc: TOSWParserEx;
  Node: TOSWParserStruct;
  I: Integer;
begin
  Clear;
  if Stream = nil then
    Exit;
  Doc := TOSWParserEx.Create;
  Doc.Sub_0089917C(Stream);
  Node := Doc.Sub_008990A4(0).Sub_008959F8('LocalTerrainParams');
  if Node <> nil then
    for I := 0 to Node.Sub_008959B0 - 1 do
      Sub_0072F8B8.Sub_0072F54C(Node.Sub_00895D5C(I));
  Doc.Free;
end;

{ ------------------------------------------------------------------ tile covers }

constructor TXTileCoverItem.Create(ACollection: TCollection);
var
  I: Byte;
begin
  inherited Create(ACollection);
  FFrequency := 0;
  for I := 0 to 3 do
  begin
    FCovers[I].Tile := -1;
    FCovers[I].TileName := '';
  end;
end;

procedure TXTileCoverItem.Sub_0072FACC(Node: TOSWParserStruct);
var
  I: Byte;
begin
  if Node = nil then
    Exit;
  FFrequency := Node.Sub_00896B1C('Frequency', 0);
  for I := 0 to 3 do
    FCovers[I].TileName := Node.Sub_00896BAC(Sub_005768DC(TXSeasonType(I)) + 'tilename', '');
end;

constructor TXTileCoverCollection.Create;
begin
  inherited Create(TXTileCoverItem);
end;

function TXTileCoverCollection.Sub_0072FBCC: TXTileCoverItem;
begin
  Result := TXTileCoverItem(Add);
end;

function TXTileCoverCollection.Sub_0072FBD8(Index: Integer): TXTileCoverItem;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXTileCoverItem(Items[Index])
  else
    Result := nil;
end;

procedure TXTileCoverCollection.Sub_0072FC00(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node = nil then
    Exit;
  for I := 0 to Node.Sub_008959B0 - 1 do
    Sub_0072FBCC.Sub_0072FACC(Node.Sub_00895D5C(I));
end;

constructor TXHeightTileZoneItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FName := 'HeightZone' + IntToStr(ACollection.Count - 1);
  FMinHeight := 0;
  FMaxHeight := 0;
  FTileCovers := TXTileCoverCollection.Create;
end;

destructor TXHeightTileZoneItem.Destroy;
begin
  FTileCovers.Free;
  inherited Destroy;
end;

procedure TXHeightTileZoneItem.Sub_0072FD34(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FName := Node.Sub_00896BAC('Name', FName);
  FMinHeight := Node.Sub_00896B1C('MinHeight', 0);
  FMaxHeight := Node.Sub_00896B1C('MaxHeight', 0);
  FTileCovers.Sub_0072FC00(Node.Sub_008959F8('Tiles'));
end;

constructor TXHeightTileZonesCollection.Create;
begin
  inherited Create(TXHeightTileZoneItem);
end;

function TXHeightTileZonesCollection.Sub_0072FE50: TXHeightTileZoneItem;
begin
  Result := TXHeightTileZoneItem(Add);
end;

function TXHeightTileZonesCollection.Sub_0072FE5C(Index: Integer): TXHeightTileZoneItem;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXHeightTileZoneItem(Items[Index])
  else
    Result := nil;
end;

procedure TXHeightTileZonesCollection.Sub_0072FE84(Node: TOSWParserStruct);
var
  I: Integer;
  N: TOSWParserStruct;
begin
  if (Node = nil) or (Node.Sub_008959B0 <= 0) then
    Exit;
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    N := Node.Sub_00895D5C(I);
    Sub_0072FE50.Sub_0072FD34(N);
  end;
end;

constructor TXAngleTileZoneItem.Create(ACollection: TCollection);
var
  I: Byte;
begin
  inherited Create(ACollection);
  FMinAngle := 0;
  FMaxAngle := 0;
  FProbability := 1;
  for I := 0 to 3 do
  begin
    FCovers[I].Tile := -1;
    FCovers[I].TileName := '';
  end;
end;

procedure TXAngleTileZoneItem.Sub_0072FF44(Node: TOSWParserStruct);
var
  I: Byte;
begin
  if Node = nil then
    Exit;
  FMinAngle := Node.Sub_00896B1C('MinAngle', 0);
  FMaxAngle := Node.Sub_00896B1C('MaxAngle', 0);
  FProbability := Node.Sub_00896B1C('Probability', 0);
  for I := 0 to 3 do
    FCovers[I].TileName := Node.Sub_00896BAC(Sub_005768DC(TXSeasonType(I)) + 'tilename', '');
end;

constructor TXAngleTileZonesCollection.Create;
begin
  inherited Create(TXAngleTileZoneItem);
end;

function TXAngleTileZonesCollection.Sub_00730090(Index: Integer): TXAngleTileZoneItem;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXAngleTileZoneItem(Items[Index])
  else
    Result := nil;
end;

function TXAngleTileZonesCollection.Sub_007300B8: TXAngleTileZoneItem;
begin
  Result := TXAngleTileZoneItem(Add);
end;

procedure TXAngleTileZonesCollection.Sub_007300C4(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node = nil then
    Exit;
  Clear;
  for I := 0 to Node.Sub_008959B0 - 1 do
    Sub_007300B8.Sub_0072FF44(Node.Sub_00895D5C(I));
end;

{ ------------------------------------------------------------------ pattern covers }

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

procedure TXPatternLocalZone.Sub_00730188(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FLocalItemName := Node.Sub_00896BAC('LocalItemName', '');
  FFrequency := Node.Sub_00896B1C('Frequency', 0);
end;

destructor TXPatternLocalZonesList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXPatternLocalZonesList.Sub_00730250(Index: Integer): TXPatternLocalZone;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXPatternLocalZone(Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXPatternLocalZonesList.Sub_00730274: TXPatternLocalZone;
begin
  Result := TXPatternLocalZone.Create;
  Sub_0089DD90(Result);
end;

function TXPatternLocalZonesList.Sub_00730294(const AName: AnsiString): TXPatternLocalZone;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(Sub_00730250(I).FLocalItemName, AName) then
    begin
      Result := Sub_00730250(I);
      Break;
    end;
end;

procedure TXPatternLocalZonesList.Sub_0073031C(Node: TOSWParserStruct);
var
  I: Integer;
  N: TOSWParserStruct;
begin
  if Node = nil then
    Exit;
  Clean;
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    N := Node.Sub_00895D5C(I);
    Sub_00730274.Sub_00730188(N);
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
  FField44 := 0;
  FField48 := 0;
  FField4C := 0;
  FField50 := 0;
  FField54 := 0;
  FHint := '';
  FLocalZones := TXPatternLocalZonesList.Create;
end;

destructor TXPatternCover.Destroy;
begin
  FLocalZones.Free;
  inherited Destroy;
end;

function TXPatternCover.Sub_00730498(Node: TOSWParserStruct): Boolean;
var
  MaxCount: Integer;
begin
  Result := False;
  if Node = nil then
    Exit;
  FPatternName := Node.Sub_00896BAC('PatternName', '');
  FName := Node.Sub_00896BAC('Name', FName);
  FMinHeight := Node.Sub_00896B1C('MinHeight', 0);
  FMaxHeight := Node.Sub_00896B1C('MaxHeight', 0);
  FFrequency := Node.Sub_00896B1C('Frequency', 0);
  MaxCount := Node.Sub_00896A8C('MaxCount', 0);
  FMaxMapCount := Node.Sub_00896A8C('MaxMapCount', 0);
  FMaxBorderCount := Node.Sub_00896A8C('MaxBorderCount', 0);
  FMinAngle := Node.Sub_00896B1C('MinAngle', 0);
  FMaxAngle := Node.Sub_00896B1C('MaxAngle', 0);
  FMinDeltaHeight := Node.Sub_00896B1C('MinDeltaHeight', FMinDeltaHeight);
  FMaxDeltaHeight := Node.Sub_00896B1C('MaxDeltaHeight', FMaxDeltaHeight);
  FMinObjectAngle := Node.Sub_00896B1C('MinObjectAngle', FMinObjectAngle);
  FMaxObjectAngle := Node.Sub_00896B1C('MaxObjectAngle', FMaxObjectAngle);
  FOnMap := Node.Sub_008967B4('OnMap', False);
  FOnBorder := Node.Sub_008967B4('OnBorder', False);
  FNoIntersect := Node.Sub_008967B4('NoIntersect', False);
  FNoObjectsOnBorder := Node.Sub_008967B4('NoObjectsOnBorder', False);
  FBorderIntersect := Node.Sub_008967B4('BorderIntersect', True);
  FObjectAngleEnabled := Node.Sub_008967B4('ObjectAngleEnabled', False);
  FLastStand := Node.Sub_008967B4('LastStand', False);
  FRandomAngle := Node.Sub_008967B4('RandomAngle', True);
  FHint := Node.Sub_00896BAC('Hint', FHint);
  FLocalZones.Sub_0073031C(Node.Sub_008959F8('Pattern Local Zones'));
  if FOnBorder and (FMaxBorderCount = 0) then
    FMaxBorderCount := MaxCount;
  if FOnMap and (FMaxMapCount = 0) then
    FMaxMapCount := MaxCount;
  Result := True;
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

function TXPatternCoverList.Sub_00730944(Index: Integer): TXPatternCover;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXPatternCover(Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXPatternCoverList.Sub_00730968: TXPatternCover;
begin
  Result := TXPatternCover.Create;
  Sub_0089DD90(Result);
end;

function TXPatternCoverList.Sub_00730988(Node: TOSWParserStruct): Boolean;
var
  I: Integer;
  N: TOSWParserStruct;
begin
  Result := False;
  if Node = nil then
    Exit;
  Clean;
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    N := Node.Sub_00895D5C(I);
    Sub_00730968.Sub_00730498(N);
  end;
  Result := True;
end;

{ ------------------------------------------------------------------ local presets }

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

function TXTerrainLocalParams.Sub_00730A30(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node = nil then
    Exit;
  FItemName := Node.Sub_00896BAC('ItemName', '');
  FMapFrequency := Node.Sub_00896B1C('MapFrequency', 0);
  FBorderFrequency := Node.Sub_00896B1C('BorderFrequency', 0);
  FOnMap := Node.Sub_008967B4('OnMap', False);
  FOnBorder := Node.Sub_008967B4('OnBorder', False);
  Result := True;
end;

destructor TXTerrainLocalPreset.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXTerrainLocalPreset.Sub_00730B70(Index: Integer): TXTerrainLocalParams;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXTerrainLocalParams(Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXTerrainLocalPreset.Sub_00730B94: TXTerrainLocalParams;
begin
  Result := TXTerrainLocalParams.Create;
  Sub_0089DD90(Result);
end;

procedure TXTerrainLocalPreset.Sub_00730BB4(Node: TOSWParserStruct);
var
  L, N: TOSWParserStruct;
  I: Integer;
begin
  if Node = nil then
    Exit;
  Clean;
  FName := Node.Sub_00896BAC('Name', '');
  FRed := Node.Sub_00896A8C('Color.Red', 0);
  FGreen := Node.Sub_00896A8C('Color.Green', 0);
  FBlue := Node.Sub_00896A8C('Color.Blue', 0);
  L := Node.Sub_008959F8('LocalParams');
  if L = nil then
    Exit;
  for I := 0 to L.Sub_008959B0 - 1 do
  begin
    N := L.Sub_00895D5C(I);
    Sub_00730B94.Sub_00730A30(N);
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

function TXTerrainLocalPresetList.Sub_00730D6C(Index: Integer): TXTerrainLocalPreset;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXTerrainLocalPreset(Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXTerrainLocalPresetList.GetCurrentName: AnsiString;
begin
  if (FCurrentIndex > -1) and (FCurrentIndex < Count) then
    Result := Sub_00730D6C(FCurrentIndex).FName
  else
    Result := '';
end;

procedure TXTerrainLocalPresetList.SetCurrentName(const Value: AnsiString);
var
  I: Integer;
begin
  I := Sub_00730DFC(Value);
  if (I >= 0) and (I < Count) then
    FCurrentIndex := I;
end;

function TXTerrainLocalPresetList.Sub_00730DDC: TXTerrainLocalPreset;
begin
  Result := TXTerrainLocalPreset.Create;
  Sub_0089DD90(Result);
end;

function TXTerrainLocalPresetList.Sub_00730DFC(const AName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(Sub_00730D6C(I).FName, AName) then
    begin
      Result := I;
      Break;
    end;
end;

function TXTerrainLocalPresetList.Sub_00730E7C: TXTerrainLocalPreset;
begin
  if (FCurrentIndex > -1) and (FCurrentIndex < Count) then
    Result := Sub_00730D6C(FCurrentIndex)
  else
    Result := nil;
end;

procedure TXTerrainLocalPresetList.Sub_00730E94(Node: TOSWParserStruct);
var
  I: Integer;
  N: TOSWParserStruct;
begin
  if Node = nil then
    Exit;
  Clean;
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    N := Node.Sub_00895D5C(I);
    Sub_00730DDC.Sub_00730BB4(N);
  end;
end;

{ ------------------------------------------------------------------ light patterns }

constructor TXLightPatternItem.Create;
begin
  inherited Create;
  FID := '';
  FFrequency := 0;
end;

procedure TXLightPatternItem.Sub_00730F28(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FID := Node.Sub_00896BAC('ID', '');
  FFrequency := Node.Sub_00896B1C('Frequency', 0);
end;

destructor TXLightPatternList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXLightPatternList.Sub_00730FE4(Index: Integer): TXLightPatternItem;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXLightPatternItem(Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXLightPatternList.Sub_00731008: TXLightPatternItem;
begin
  Result := TXLightPatternItem.Create;
  Sub_0089DD90(Result);
end;

procedure TXLightPatternList.Sub_00731028(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node = nil then
    Exit;
  Clean;
  for I := 0 to Node.Sub_008959B0 - 1 do
    Sub_00731008.Sub_00730F28(Node.Sub_00895D5C(I));
end;

{ ------------------------------------------------------------------ climatic zones }

constructor TXClimaticZoneItem.Create(ACollection: TCollection);
var
  I: Byte;
begin
  inherited Create(ACollection);
  FName := '';
  FHeightTileZonesCollection := TXHeightTileZonesCollection.Create;
  FAngleTileZonesCollection := TXAngleTileZonesCollection.Create;
  FPatternCoverList := TXPatternCoverList.Create;
  FTerrainLocalPresetList := TXTerrainLocalPresetList.Create;
  for I := 0 to 3 do
    FLightPatterns[I] := TXLightPatternList.Create;
end;

destructor TXClimaticZoneItem.Destroy;
var
  I: Byte;
begin
  FHeightTileZonesCollection.Free;
  FAngleTileZonesCollection.Free;
  FPatternCoverList.Free;
  FTerrainLocalPresetList.Free;
  for I := 0 to 3 do
    FLightPatterns[I].Free;
  inherited Destroy;
end;

procedure TXClimaticZoneItem.Sub_00731184(Node: TOSWParserStruct);
var
  L: TOSWParserStruct;
  I: Byte;
begin
  if Node = nil then
    Exit;
  FName := Node.Sub_00896BAC('Name', '');
  FHeightTileZonesCollection.Sub_0072FE84(Node.Sub_008959F8('HeightTileZones'));
  FAngleTileZonesCollection.Sub_007300C4(Node.Sub_008959F8('AngleTileZones'));
  FPatternCoverList.Sub_00730988(Node.Sub_008959F8('PatternCovers'));
  FTerrainLocalPresetList.Sub_00730E94(Node.Sub_008959F8('LocalPresets'));
  L := Node.Sub_008959F8('LightPatterns');
  if L = nil then
    Exit;
  for I := 0 to 3 do
    FLightPatterns[I].Sub_00731028(L.Sub_008959F8(Sub_005768F8(TXSeasonType(I))));
end;

constructor TXClimaticZonesCollection.Create;
begin
  inherited Create(TXClimaticZoneItem);
  FProject := nil;
  SetCurrentIndex(-1);
end;

function TXClimaticZonesCollection.Sub_00731360(Index: Integer): TXClimaticZoneItem;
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
    if Sub_00731360(Value).FTerrainLocalPresetList.Count > 0 then
      Sub_00731360(Value).FTerrainLocalPresetList.FCurrentIndex := 0
    else
      Sub_00731360(Value).FTerrainLocalPresetList.FCurrentIndex := -1;
end;

function TXClimaticZonesCollection.Sub_007313DC: TXClimaticZoneItem;
begin
  Result := TXClimaticZoneItem(Add);
end;

function TXClimaticZonesCollection.Sub_007313E8: TXClimaticZoneItem;
begin
  if (FCurrentIndex > -1) and (FCurrentIndex < Count) then
    Result := Sub_00731360(FCurrentIndex)
  else
    Result := nil;
end;

function TXClimaticZonesCollection.Sub_00731414(const AName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(Sub_00731360(I).FName, AName) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x731498: tile index of every cover name, per season, from the terrain set of that season }
procedure TXClimaticZonesCollection.Sub_00731498;
var
  Z, H, C, A: Integer;
  S: Byte;
  Seasons: TXSeasonSet;
begin
  for Z := 0 to Count - 1 do
  begin
    for H := 0 to Sub_00731360(Z).FHeightTileZonesCollection.Count - 1 do
      for C := 0 to Sub_00731360(Z).FHeightTileZonesCollection.Sub_0072FE5C(H).FTileCovers.Count - 1 do
        for S := 0 to 3 do
        begin
          Seasons := TXProject(FProject).FMap.FSeasonSet;
          Sub_00731360(Z).FHeightTileZonesCollection.Sub_0072FE5C(H).FTileCovers.Sub_0072FBD8(C).FCovers[S].Tile :=
            Seasons.Sub_00576DFC(TXSeasonType(S)).Sub_0082E438(
              Sub_00731360(Z).FHeightTileZonesCollection.Sub_0072FE5C(H).FTileCovers.Sub_0072FBD8(C).FCovers[S].TileName);
        end;
    for A := 0 to Sub_00731360(Z).FAngleTileZonesCollection.Count - 1 do
      for S := 0 to 3 do
      begin
        Seasons := TXProject(FProject).FMap.FSeasonSet;
        Sub_00731360(Z).FAngleTileZonesCollection.Sub_00730090(A).FCovers[S].Tile :=
          Seasons.Sub_00576DFC(TXSeasonType(S)).Sub_0082E438(
            Sub_00731360(Z).FAngleTileZonesCollection.Sub_00730090(A).FCovers[S].TileName);
      end;
  end;
end;

{ 0x73161C: local parameter items of the presets, by name, from the map generator's collection }
procedure TXClimaticZonesCollection.Sub_0073161C;
var
  Z, P, I: Integer;
  L: TXTerrainLocalPresetList;
begin
  for Z := 0 to Count - 1 do
  begin
    L := Sub_00731360(Z).FTerrainLocalPresetList;
    for P := 0 to L.Count - 1 do
      for I := 0 to L.Sub_00730D6C(P).Count - 1 do
        L.Sub_00730D6C(P).Sub_00730B70(I).FItem :=
          TXProject(FProject).FMapGen.FField0008.Sub_0072F904(L.Sub_00730D6C(P).Sub_00730B70(I).FItemName);
  end;
end;

{ 0x7316D4: patterns of the pattern covers, by name, from the resource pattern collection }
procedure TXClimaticZonesCollection.Sub_007316D4;
var
  Z, I: Integer;
  PC: TXPatternCover;
begin
  for Z := 0 to Count - 1 do
    for I := 0 to Sub_00731360(Z).FPatternCoverList.Count - 1 do
    begin
      PC := Sub_00731360(Z).FPatternCoverList.Sub_00730944(I);
      PC.FPattern := TXProject(FProject).FResource.FPatternCollection.Sub_0075D11C(PC.FPatternName);
    end;
end;

{ 0x731750: local parameter items of the pattern local zones }
procedure TXClimaticZonesCollection.Sub_00731750;
var
  Z, I, J: Integer;
  LZ: TXPatternLocalZone;
begin
  for Z := 0 to Count - 1 do
    for I := 0 to Sub_00731360(Z).FPatternCoverList.Count - 1 do
      for J := 0 to Sub_00731360(Z).FPatternCoverList.Sub_00730944(I).FLocalZones.Count - 1 do
      begin
        LZ := Sub_00731360(Z).FPatternCoverList.Sub_00730944(I).FLocalZones.Sub_00730250(J);
        LZ.FLocalItem := TXProject(FProject).FMapGen.FField0008.Sub_0072F904(LZ.FLocalItemName);
      end;
end;

procedure TXClimaticZonesCollection.Sub_00731818;
begin
  Sub_00731498;
  Sub_0073161C;
  Sub_007316D4;
  Sub_00731750;
  if (FCurrentIndex < 0) and (Count > 0) then
    SetCurrentIndex(0);
end;

procedure TXClimaticZonesCollection.Sub_00731854(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if not OSWApplicationFileIO.Sub_004C3618(FileName) then
    Exit;
  Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $20, False);
  try
    Sub_007318EC(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXClimaticZonesCollection.Sub_007318EC(Stream: TStream);
var
  Doc: TOSWParserEx;
  Node: TOSWParserStruct;
  I: Integer;
  Z: TXClimaticZoneItem;
begin
  Clear;
  Doc := TOSWParserEx.Create;
  Doc.Sub_0089917C(Stream);
  if Doc.Sub_0089909C > 0 then
  begin
    Node := Doc.Sub_008990A4(0).Sub_008959F8('ClimaticZones');
    if Node <> nil then
      for I := 0 to Node.Sub_008959B0 - 1 do
      begin
        Z := Sub_007313DC;
        Z.Sub_00731184(Node.Sub_00895D5C(I));
      end;
  end;
  Doc.Free;
end;

{ ------------------------------------------------------------------ climatic zone parameters }

function Sub_0073199C(List: TPersistentObjectList; Index: Integer): TXClimaticZoneRange;
begin
  if (Index > -1) and (Index < List.Count) then
    Result := TXClimaticZoneRange(List.Sub_0089DF30(Index))
  else
    Result := nil;
end;

{ 0x7319C0: one of the ranges that contain (A, B, C), chosen with Random; 0 when none (as in the game, the index
  of the first range is also 0) }
function TXClimaticZoneParams.Sub_007319C0(A, B, C: Single): Integer;
var
  N, R, I: Integer;
begin
  N := 0;
  for I := 0 to FRanges.Count - 1 do
    if NotTrue(Sub_0073199C(FRanges, I).FField04 > A) and (Sub_0073199C(FRanges, I).FField08 >= B) and   { 731A06, jb }
       NotTrue(Sub_0073199C(FRanges, I).FField0C > C) and (Sub_0073199C(FRanges, I).FField10 >= C) then   { 731A30, jb }
      Inc(N);
  if N = 0 then
  begin
    Result := 0;
    Exit;
  end;
  R := OC3Random.Random(N);
  if R = 0 then
  begin
    Result := 0;
    Exit;
  end;
  { the second pass counts strictly inside the ranges (JAE/JBE skips) }
  N := 0;
  for I := 0 to FRanges.Count - 1 do
    if (Sub_0073199C(FRanges, I).FField04 < A) and (Sub_0073199C(FRanges, I).FField08 > B) and
       (Sub_0073199C(FRanges, I).FField0C < C) and (Sub_0073199C(FRanges, I).FField10 > C) then
    begin
      Inc(N);
      if N = R then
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

function TXClimaticZoneParamsList.Sub_00731B48(Index: Integer): TXClimaticZoneParams;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXClimaticZoneParams(Sub_0089DF30(Index))
  else
    Result := nil;
end;

{ 0x731B6C: tile indices of the zone tile names, from the terrain set of the selected season }
procedure TXClimaticZoneParamsList.Sub_00731B6C;
var
  I, J: Integer;
  S: AnsiString;
  T: Integer;
begin
  for I := 0 to Count - 1 do
    for J := 0 to Sub_00731B48(I).FTileNames.Count - 1 do
    begin
      S := Sub_00731B48(I).FTileNames[J];
      T := TXProject(FProject).FMap.FSeasonSet.GetDefaultSeason.Sub_0082E438(S);
      Sub_00731B48(I).FTiles.Sub_004AA56C(T);
    end;
end;

procedure TXClimaticZoneParamsList.Sub_00731C30;
begin
  Sub_00731B6C;
end;

{ 0x731C38: a random zone among those listing Tile (a zone counts once); 0 when none }
function TXClimaticZoneParamsList.Sub_00731C38(Tile: Integer): Integer;
var
  N, R, K, I, J: Integer;
begin
  N := 0;
  for I := 0 to Count - 1 do
    for J := 0 to Sub_00731B48(I).FTiles.FCount - 1 do
      if Sub_00731B48(I).FTiles.Sub_004AA618(J) = Tile then
      begin
        Inc(N);
        Break;
      end;
  if N = 0 then
  begin
    Result := 0;
    Exit;
  end;
  R := OC3Random.Random(N);
  if R = 0 then
  begin
    Result := 0;
    Exit;
  end;
  Result := 0;
  K := 0;
  for I := 0 to Count - 1 do
    for J := 0 to Sub_00731B48(I).FTiles.FCount - 1 do
      if Sub_00731B48(I).FTiles.Sub_004AA618(J) = Tile then
      begin
        Inc(K);
        if K = R then
        begin
          Result := I;
          Exit;
        end;
        Break;
      end;
end;

end.
