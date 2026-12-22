unit XAIRegion;

{$I oc3.inc}

{ AI regions of the native unit XAIRegion (code $00766C8C..$00769487 of the game image), translated literally from
  the disassembly of the game. A region (TXAIRegion, VMT 0x7664EC, InstanceSize $74) is a rectangle of the space
  partition; it tracks the game objects (and their groups) inside it and runs script states when an object enters
  or leaves. TXAIRegions (VMT 0x766A04) is the collection, TXAIRegionManager (VMT 0x766AD8, InstanceSize $4C)
  the cadenced owner that hooks the space partition change event.
  Field names follow the published properties of the native RTTI. Saved data: TXAIRegion.Sub_00767164/
  Sub_007672F0 and TXAIRegionManager.Sub_00769128/Sub_00769158 keep the original byte layout and order. }

interface

uses
  Classes, SysUtils,
  OSWMisc, OSWCadencer, OSWPersistentClasses, OSWVectorLists, OSWSerializer,
  XStateMachine, XSpacePartition, XPlayer, XDateTimeManager, XGameObject, XGroup, dsBase;

type
  TXAIRegionScanMode = (airsmGameObjects, airsmGroups);

  TXAIRegionManager = class;

  TXAIRegion = class(TCollectionItem)
  public
    FName: AnsiString;                           { 0C }
    FEnabled: Boolean;                           { 10 }
    FMinX: Single;                               { 14 }
    FMinY: Single;                               { 18 }
    FMaxX: Single;                               { 1C }
    FMaxY: Single;                               { 20 }
    FMinXIndex: Integer;                         { 24 }
    FMinYIndex: Integer;                         { 28 }
    FMaxXIndex: Integer;                         { 2C }
    FMaxYIndex: Integer;                         { 30 }
    FObjects: TPersistentObjectList;             { 34 TXGameObject, not owned }
    FGroups: TPersistentObjectList;              { 38 TXGroup, not owned }
    FGroupCounts: TIntegerList;                  { 3C members per group }
    FStateMachine: TXStateMachine;               { 40 }
    FScanObjects: Boolean;                       { 44 }
    FInterval: Integer;                          { 48 }
    FDeltaTime: Single;                          { 4C }
    FScanPlayer: TXPlayer;                       { 50 }
    FScanPlayerName: AnsiString;                 { 54 }
    FOnInclude: AnsiString;                      { 58 }
    FOnDeclude: AnsiString;                      { 5C }
    FOnNotify: AnsiString;                       { 60 }
    FIncludeFunc: TDSBaseObject;                 { 64 cached script function of OnInclude }
    FDecludeFunc: TDSBaseObject;                 { 68 cached script function of OnDeclude }
    FExecuteAsFunc: Boolean;                     { 6C }
    FScanMode: TXAIRegionScanMode;               { 6D }
    FUseCollision: Boolean;                      { 6E }
    FUseScanPlayer: Boolean;                     { 6F }
    FUseInitialized: Boolean;                    { 70 }
    FUsePlayableObj: Boolean;                    { 71 }
    FUseVisible: Boolean;                        { 72 }
    procedure SetStateMachine(Value: TXStateMachine);                       { 0x766D18 }
    function GetSpacePartition: TXSpacePartition;                           { 0x766D24 }
    function GetPlayers: TXPlayers;                                         { 0x766D38 }
    function GetDateTimeManager: TXDateTimeManager;                         { 0x766D4C }
    function GetOnProgress: AnsiString;                                     { 0x766D6C }
    procedure SetOnProgress(const Value: AnsiString);                       { 0x766D80 }
    procedure SetScanPlayer(Value: TXPlayer);                               { 0x766DC8 }
    procedure SetScanPlayerName(const Value: AnsiString);                   { 0x766DF4 }
    procedure SetOnInclude(const Value: AnsiString);                        { 0x767DBC }
    procedure SetOnDeclude(const Value: AnsiString);                        { 0x767DF0 }
    procedure SetMaxX(Value: Single);                                       { 0x767E24 }
    procedure SetMaxY(Value: Single);                                       { 0x767E44 }
    procedure SetMinX(Value: Single);                                       { 0x767E64 }
    procedure SetMinY(Value: Single);                                       { 0x767E84 }
  public
    constructor Create(ACollection: TCollection); override;                 { 0x766E0C }
    destructor Destroy; override;                                           { 0x766FA0 }
    procedure Assign(Source: TPersistent); override;                        { 0x767004 }
    function Sub_00766CE0(Index: Integer): TXGameObject;                    { object by index (nil) }
    function Sub_00766CFC(Index: Integer): TXGroup;                         { group by index (nil) }
    function Sub_00766D8C: TXPlayer;                                        { scan player (resolved by name) }
    procedure Sub_00767164(Stream: TStream; Version: Integer);              { save }
    procedure Sub_007672F0(Stream: TStream; Version: Integer);              { load }
    procedure Sub_00767538(Node: TOSWParserStruct);                         { read from a parser node }
    procedure Sub_00767A54(Node: TOSWParserStruct);                         { write to a parser node }
    procedure Sub_00767EA4(X0, Y0, X1, Y1: Single);                         { set bounds, update sector weights }
    procedure Sub_00767FDC;                                                 { clear objects and groups }
    function Sub_00767FF0: Integer;                                         { object count }
    function Sub_00767FF8(Obj: TXGameObject; CheckExisting: Boolean): Boolean;  { add object }
    function Sub_0076805C(Index: Integer): Boolean;                         { remove object at }
    procedure Sub_007680B4;                                                 { clear groups }
    function Sub_007680CC: Integer;                                         { group count }
    function Sub_007680D4(Group: TObject): Boolean;                         { add group }
    function Sub_00768134(Index: Integer): Boolean;                         { remove group at }
    function Sub_00768194(Group: TObject): Boolean;                         { remove group }
    procedure Sub_007681BC(Obj: TXGameObject);                              { publish handle/name to the script }
    procedure Sub_007682C4(Obj: TXGameObject);                              { run OnInclude }
    procedure Sub_007683A4(Obj: TXGameObject);                              { run OnDeclude }
    procedure Sub_00768460(Obj: TXGameObject);                              { run OnNotify }
    procedure Sub_00768490(Obj: TXGameObject);                              { enter }
    procedure Sub_007684C4(Obj: TXGameObject);                              { leave }
    function Sub_007684F8(Child: TXSpaceChild): Boolean;                    { object qualifies }
    procedure Sub_0076857C(Obj: TXGameObject; Notify: Boolean);             { update one object }
    procedure Sub_0076867C(Child: TXSpaceChild; OldLeft, OldTop, OldRight, OldBottom: Integer); { child moved }
    procedure Sub_00768824(Reset, Notify: Boolean);                         { scan }
    procedure Sub_00768A3C(const progressTime: TProgressTimes);             { progress }
    function Sub_00768AB4(const Name: AnsiString): Boolean;                 { has object of player }
    function Sub_00768ACC(const PlayerName, Name: AnsiString): Boolean;     { has named object }
    function Sub_00768AE8(const Name: AnsiString): Integer;                 { index of object of player name }
    function Sub_00768B18(const PlayerName, ObjectName: AnsiString): Integer;  { index of named object }
    function Sub_00768BD4(Player: TObject): Integer;                        { index of object of player }
    function Sub_00768C08(const Name: AnsiString): Boolean;                 { has group of player }
    function Sub_00768C20(const PlayerName, Name: AnsiString): Boolean;     { has named group }
    function Sub_00768C3C(const Name: AnsiString): Integer;                 { index of group of player name }
    function Sub_00768C6C(const PlayerName, GroupName: AnsiString): Integer;   { index of named group }
    function Sub_00768CEC(Player: TObject): Integer;                        { index of group of player }
    property Objects: TPersistentObjectList read FObjects;
    property Groups: TPersistentObjectList read FGroups;
  published
    property Name: AnsiString read FName write FName;
    property Enabled: Boolean read FEnabled write FEnabled;
    property MinX: Single read FMinX write SetMinX;
    property MinY: Single read FMinY write SetMinY;
    property MaxX: Single read FMaxX write SetMaxX;
    property MaxY: Single read FMaxY write SetMaxY;
    property MinXIndex: Integer read FMinXIndex;
    property MinYIndex: Integer read FMinYIndex;
    property MaxXIndex: Integer read FMaxXIndex;
    property MaxYIndex: Integer read FMaxYIndex;
    property ScanObjects: Boolean read FScanObjects write FScanObjects;
    property OnProgress: AnsiString read GetOnProgress write SetOnProgress;
    property StateMachine: TXStateMachine read FStateMachine write SetStateMachine;
    property Interval: Integer read FInterval write FInterval;
    property DeltaTime: Single read FDeltaTime write FDeltaTime;
    property SpacePartition: TXSpacePartition read GetSpacePartition;
    property Players: TXPlayers read GetPlayers;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
    property ScanPlayer: TXPlayer read FScanPlayer write SetScanPlayer;
    property ScanPlayerName: AnsiString read FScanPlayerName write SetScanPlayerName;
    property ScanMode: TXAIRegionScanMode read FScanMode write FScanMode;
    property OnInclude: AnsiString read FOnInclude write SetOnInclude;
    property OnDeclude: AnsiString read FOnDeclude write SetOnDeclude;
    property OnNotify: AnsiString read FOnNotify write FOnNotify;
    property ExecuteAsFunc: Boolean read FExecuteAsFunc write FExecuteAsFunc;
    property UseCollision: Boolean read FUseCollision write FUseCollision;
    property UseScanPlayer: Boolean read FUseScanPlayer write FUseScanPlayer;
    property UseInitialized: Boolean read FUseInitialized write FUseInitialized;
    property UsePlayableObj: Boolean read FUsePlayableObj write FUsePlayableObj;
    property UseVisible: Boolean read FUseVisible write FUseVisible;
  end;

  TXAIRegions = class(TCollection)
  public
    FAIRegionManager: TXAIRegionManager;         { 18 }
    constructor Create;                                                     { 0x768D58 }
    destructor Destroy; override;                                           { 0x768D98 }
    procedure Assign(Source: TPersistent); override;                        { 0x768DC0 }
    function Sub_00768D30(Index: Integer): TXAIRegion;                      { item (nil if out of range) }
    function Sub_00768DEC: TXAIRegion;                                      { add }
    function Sub_00768E04(const Name: AnsiString): TXAIRegion;              { find by name }
    procedure Sub_00768E58;                                                 { clear the cached script functions }
    procedure Sub_00768E94(Stream: TStream; Version: Integer);              { save }
    procedure Sub_00768EF4(Stream: TStream; Version: Integer);              { load }
    procedure Sub_00768F48(Node: TOSWParserStruct);                         { read 'AIRegions' }
    procedure Sub_00768FB8(Node: TOSWParserStruct);                         { write 'AIRegions' }
  published
    property AIRegionManager: TXAIRegionManager read FAIRegionManager write FAIRegionManager;
  end;

  TXAIRegionManager = class(TOSWUpdateAbleComponent)
  public
    FEnabled: Boolean;                           { 30 }
    FAIRegions: TXAIRegions;                     { 34 }
    FCadencer: TOSWCadencer;                     { 38 }
    FPlayers: TXPlayers;                         { 3C }
    FSpacePartition: TXSpacePartition;           { 40 }
    FCurrentAIRegion: TXAIRegion;                { 44 }
    FCurrentIncludeEv: Boolean;                  { 48 }
    procedure SetCadencer(const Value: TOSWCadencer);                       { 0x76902C }
    procedure SetSpacePartition(const Value: TXSpacePartition);             { 0x7692DC }
  public
    constructor Create(AOwner: TComponent); override;                       { 0x769058 }
    destructor Destroy; override;                                           { 0x7690C0 }
    { slot 12 (+$30), 0x7690F0 }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;
    procedure Sub_00769128(Stream: TStream; Version: Integer);              { save }
    procedure Sub_00769158(Stream: TStream; Version: Integer);              { load }
    procedure Sub_00769188(const FileName: AnsiString);                     { save as text file }
    procedure Sub_007691D0(const FileName: AnsiString);                     { load a text file }
    procedure Sub_00769228(Node: TOSWParserStruct);                         { read 'AIRegionManager' }
    procedure Sub_00769284(Node: TOSWParserStruct);                         { write 'AIRegionManager' }
    procedure Sub_007692F8(Child: TXSpaceChild; OldLeft, OldTop, OldRight, OldBottom: Integer); { partition OnChange }
    procedure Sub_0076935C(Obj: TXGameObject);                              { object left its group }
    procedure Sub_007693AC(Obj: TXGameObject; Notify: Boolean);             { update one object in all regions }
    procedure Sub_007693E8;                                                 { rescan all regions }
  published
    property Players: TXPlayers read FPlayers write FPlayers;
    property SpacePartition: TXSpacePartition read FSpacePartition write SetSpacePartition;
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property Enabled: Boolean read FEnabled write FEnabled;
    property AIRegions: TXAIRegions read FAIRegions;
    property CurrentAIRegion: TXAIRegion read FCurrentAIRegion;
    property CurrentIncludeEv: Boolean read FCurrentIncludeEv;
  end;

const
  { 0x8FA554 }
  C_XAIRegionScanModeNames: array[TXAIRegionScanMode] of AnsiString = ('airsmGameObjects', 'airsmGroups');

function Sub_00766C8C(V: TXAIRegionScanMode): AnsiString;                   { scan mode name }
function Sub_00766CA8(const S: AnsiString): TXAIRegionScanMode;             { scan mode by name }
function Sub_00766CC0(X, Y, MinX, MinY, MaxX, MaxY: Integer): Boolean;      { point in cell rectangle }

{ procedure forms used by the script units }
function Sub_00766CFC(Region: TXAIRegion; Index: Integer): TXGroup;
procedure Sub_00767FDC(Region: TXAIRegion);
procedure Sub_00768824(Region: TXAIRegion; Reset, Notify: Byte);
function Sub_00768AB4(Region: TXAIRegion; const Name: AnsiString): Boolean;
{ 0x768E58 on the TXAIRegions object (TXAIRegionManager +$34) }
procedure Sub_00768E58(Obj: TObject);

implementation

uses
  D7Compare, XDMScript, ValueReader, XDScriptMisc, OSWApplicationFileIO;

{ 0x766C8C }
function Sub_00766C8C(V: TXAIRegionScanMode): AnsiString;
begin
  Result := C_XAIRegionScanModeNames[V];
end;

{ 0x766CA8 }
function Sub_00766CA8(const S: AnsiString): TXAIRegionScanMode;
begin
  Result := TXAIRegionScanMode(Sub_00895358(C_XAIRegionScanModeNames, S, 0));
end;

{ 0x766CC0 }
function Sub_00766CC0(X, Y, MinX, MinY, MaxX, MaxY: Integer): Boolean;
begin
  Result := (MinX <= X) and (X <= MaxX) and (Y >= MinY) and (Y <= MaxY);
end;

function Sub_00766CFC(Region: TXAIRegion; Index: Integer): TXGroup;
begin
  Result := Region.Sub_00766CFC(Index);
end;

procedure Sub_00767FDC(Region: TXAIRegion);
begin
  Region.Sub_00767FDC;
end;

procedure Sub_00768824(Region: TXAIRegion; Reset, Notify: Byte);
begin
  Region.Sub_00768824(Reset <> 0, Notify <> 0);
end;

function Sub_00768AB4(Region: TXAIRegion; const Name: AnsiString): Boolean;
begin
  Result := Region.Sub_00768AB4(Name);
end;

procedure Sub_00768E58(Obj: TObject);
begin
  TXAIRegions(Obj).Sub_00768E58;
end;

{ ---------------------------------------------------------------- TXAIRegion }

{ 0x766CE0 }
function TXAIRegion.Sub_00766CE0(Index: Integer): TXGameObject;
begin
  if (Index >= 0) and (Index < FObjects.Count) then
    Result := TXGameObject(FObjects.List^[Index])
  else
    Result := nil;
end;

{ 0x766CFC }
function TXAIRegion.Sub_00766CFC(Index: Integer): TXGroup;
begin
  if (Index >= 0) and (Index < FGroups.Count) then
    Result := TXGroup(FGroups.List^[Index])
  else
    Result := nil;
end;

{ 0x766D18 }
procedure TXAIRegion.SetStateMachine(Value: TXStateMachine);
begin
  FStateMachine.Sub_00863EB8(Value);
end;

{ 0x766D24 }
function TXAIRegion.GetSpacePartition: TXSpacePartition;
var
  M: TXAIRegionManager;
begin
  M := TXAIRegions(Collection).FAIRegionManager;
  if M <> nil then Result := M.FSpacePartition else Result := nil;
end;

{ 0x766D38 }
function TXAIRegion.GetPlayers: TXPlayers;
var
  M: TXAIRegionManager;
begin
  M := TXAIRegions(Collection).FAIRegionManager;
  if M <> nil then Result := M.FPlayers else Result := nil;
end;

{ 0x766D4C }
function TXAIRegion.GetDateTimeManager: TXDateTimeManager;
begin
  if GetPlayers <> nil then
    Result := TXDateTimeManager(GetPlayers.Sub_0078F8B0)
  else
    Result := nil;
end;

{ 0x766D6C }
function TXAIRegion.GetOnProgress: AnsiString;
begin
  Result := FStateMachine.Sub_00863B2C;
end;

{ 0x766D80 }
procedure TXAIRegion.SetOnProgress(const Value: AnsiString);
begin
  FStateMachine.Sub_00863A38(Value);
end;

{ 0x766D8C }
function TXAIRegion.Sub_00766D8C: TXPlayer;
begin
  if (FScanPlayer = nil) and (Length(FScanPlayerName) > 0) then
  begin
    FScanPlayer := GetPlayers.Sub_0078F90C(FScanPlayerName);
    if FScanPlayer = nil then FScanPlayerName := '';
  end;
  Result := FScanPlayer;
end;

{ 0x766DC8 }
procedure TXAIRegion.SetScanPlayer(Value: TXPlayer);
begin
  if Value <> FScanPlayer then
  begin
    FScanPlayer := Value;
    if FScanPlayer <> nil then
      FScanPlayerName := FScanPlayer.FName
    else
      FScanPlayerName := '';
  end;
end;

{ 0x766DF4 }
procedure TXAIRegion.SetScanPlayerName(const Value: AnsiString);
begin
  FScanPlayerName := Value;
  FScanPlayer := nil;
end;

{ 0x766E0C }
constructor TXAIRegion.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FName := Format('AIRegion%d', [Index]);
  FEnabled := False;
  FObjects := TPersistentObjectList.Create;
  FObjects.OwnsItems := False;
  FGroups := TPersistentObjectList.Create;
  FGroups.OwnsItems := False;
  FGroupCounts := TIntegerList.Create;
  FGroupCounts.FClearReleasesMemory := False;
  FStateMachine := TXStateMachine.Create;
  FScanObjects := False;
  FInterval := 1000;
  FDeltaTime := 0;
  FScanPlayer := nil;
  FScanPlayerName := '';
  FScanMode := airsmGroups;
  { empty cell rectangle, so the first Sub_00767EA4 changes no sector weight }
  FMinXIndex := 1;
  FMinYIndex := 1;
  FMaxXIndex := 0;
  FMaxYIndex := 0;
  FOnInclude := '';
  FOnDeclude := '';
  FOnNotify := '';
  FIncludeFunc := nil;
  FDecludeFunc := nil;
  FExecuteAsFunc := False;
  FUseCollision := True;
  FUseScanPlayer := True;
  FUseInitialized := True;
  FUsePlayableObj := True;
  FUseVisible := True;
  Sub_00767EA4(-1, -1, 1, 1);
end;

{ 0x766FA0 }
destructor TXAIRegion.Destroy;
begin
  Sub_00767EA4(0, 0, -1, -1);
  inherited Destroy;
  FObjects.Destroy;
  FGroups.Destroy;
  FGroupCounts.Destroy;
  FStateMachine.Destroy;
end;

{ 0x767004 }
procedure TXAIRegion.Assign(Source: TPersistent);
var
  S: TXAIRegion;
begin
  if Source is TXAIRegion then
  begin
    Sub_00767EA4(0, 0, -1, -1);
    S := TXAIRegion(Source);
    FName := S.FName;
    FEnabled := S.FEnabled;
    FMinX := S.FMinX;
    FMinY := S.FMinY;
    FMaxX := S.FMaxX;
    FMaxY := S.FMaxY;
    FObjects.Assign(S.FObjects);
    FGroups.Assign(S.FGroups);
    FGroupCounts.Assign(S.FGroupCounts);
    FStateMachine.Sub_00863EB8(S.FStateMachine);
    FScanObjects := S.FScanObjects;
    FInterval := S.FInterval;
    FDeltaTime := S.FDeltaTime;
    SetOnProgress(S.GetOnProgress);
    FOnInclude := S.FOnInclude;
    FOnDeclude := S.FOnDeclude;
    FOnNotify := S.FOnNotify;
    FScanPlayer := S.FScanPlayer;
    FScanPlayerName := S.FScanPlayerName;
    FScanMode := S.FScanMode;
    FIncludeFunc := S.FIncludeFunc;
    FDecludeFunc := S.FDecludeFunc;
    FExecuteAsFunc := S.FExecuteAsFunc;
    FUseCollision := S.FUseCollision;
    FUseScanPlayer := S.FUseScanPlayer;
    FUseInitialized := S.FUseInitialized;
    FUsePlayableObj := S.FUsePlayableObj;
    FUseVisible := S.FUseVisible;
    Sub_00767EA4(FMinX, FMinY, FMaxX, FMaxY);
  end;
end;

{ 0x767164 }
procedure TXAIRegion.Sub_00767164(Stream: TStream; Version: Integer);
begin
  if Stream <> nil then
  begin
    ValueReader.Sub_00846A88(Stream, FName);
    Stream.Write(FEnabled, 1);
    Stream.Write(FMinX, 4);
    Stream.Write(FMinY, 4);
    Stream.Write(FMaxX, 4);
    Stream.Write(FMaxY, 4);
    Stream.Write(FScanObjects, 1);
    Stream.Write(FInterval, 4);
    Stream.Write(FDeltaTime, 4);
    FStateMachine.Sub_00863620(Stream);
    ValueReader.Sub_00846A88(Stream, FOnNotify);
    ValueReader.Sub_00846A88(Stream, GetOnProgress);
    ValueReader.Sub_00846A88(Stream, FScanPlayerName);
    Stream.Write(FScanMode, 1);
    ValueReader.Sub_00846A88(Stream, FOnInclude);
    ValueReader.Sub_00846A88(Stream, FOnDeclude);
    if Version > 5 then Stream.Write(FExecuteAsFunc, 1);
    if Version > 6 then
    begin
      Stream.Write(FUseCollision, 1);
      Stream.Write(FUseScanPlayer, 1);
      Stream.Write(FUseInitialized, 1);
      Stream.Write(FUsePlayableObj, 1);
      Stream.Write(FUseVisible, 1);
    end;
  end;
end;

{ 0x7672F0 }
procedure TXAIRegion.Sub_007672F0(Stream: TStream; Version: Integer);
var
  T: Single;
begin
  if Stream <> nil then
  begin
    Sub_00767EA4(0, 0, -1, -1);
    FName := ValueReader.Sub_00846A44(Stream);
    Stream.Read(FEnabled, 1);
    Stream.Read(FMinX, 4);
    Stream.Read(FMinY, 4);
    Stream.Read(FMaxX, 4);
    Stream.Read(FMaxY, 4);
    if FMinX > FMaxX then
    begin
      T := FMinX;
      FMinX := FMaxX;
      FMaxX := T;
    end;
    if FMinY > FMaxY then
    begin
      T := FMinY;
      FMinY := FMaxY;
      FMaxY := T;
    end;
    Stream.Read(FScanObjects, 1);
    Stream.Read(FInterval, 4);
    Stream.Read(FDeltaTime, 4);
    FStateMachine.Sub_00863780(Stream);
    Sub_00767FDC;
    FOnNotify := ValueReader.Sub_00846A44(Stream);
    SetOnProgress(ValueReader.Sub_00846A44(Stream));
    FScanPlayerName := ValueReader.Sub_00846A44(Stream);
    FScanPlayer := nil;
    Stream.Read(FScanMode, 1);
    FOnInclude := ValueReader.Sub_00846A44(Stream);
    FOnDeclude := ValueReader.Sub_00846A44(Stream);
    if Version > 5 then Stream.Read(FExecuteAsFunc, 1);
    if Version > 6 then
    begin
      Stream.Read(FUseCollision, 1);
      Stream.Read(FUseScanPlayer, 1);
      Stream.Read(FUseInitialized, 1);
      Stream.Read(FUsePlayableObj, 1);
      Stream.Read(FUseVisible, 1);
    end;
    FIncludeFunc := nil;
    FDecludeFunc := nil;
    Sub_00767EA4(FMinX, FMinY, FMaxX, FMaxY);
  end;
end;

{ 0x767538 }
procedure TXAIRegion.Sub_00767538(Node: TOSWParserStruct);
var
  T: Single;
  N: TOSWParserStruct;
begin
  if Node <> nil then
  begin
    Sub_00767EA4(0, 0, -1, -1);
    FName := Node.Sub_00896BAC('Name', '');
    FEnabled := Node.Sub_008967B4('Enabled', FEnabled);
    FMinX := Node.Sub_00896B1C('MinX', FMinX);
    FMinY := Node.Sub_00896B1C('MinY', FMinY);
    FMaxX := Node.Sub_00896B1C('MaxX', FMaxX);
    FMaxY := Node.Sub_00896B1C('MaxY', FMaxY);
    if FMinX > FMaxX then
    begin
      T := FMinX;
      FMinX := FMaxX;
      FMaxX := T;
    end;
    if FMinY > FMaxY then
    begin
      T := FMinY;
      FMinY := FMaxY;
      FMaxY := T;
    end;
    FScanObjects := Node.Sub_008967B4('ScanObjects', FScanObjects);
    FInterval := Node.Sub_00896A8C('Interval', FInterval);
    FDeltaTime := Node.Sub_00896B1C('DeltaTime', FDeltaTime);
    N := Node.Sub_008959F8('StateMachine');
    if N <> nil then FStateMachine.Sub_00862988(N, False);
    Sub_00767FDC;
    if Node.Sub_0089847C('NotifyState') then
      FOnNotify := Node.Sub_00896BAC('NotifyState', FOnNotify)
    else
      FOnNotify := Node.Sub_00896BAC('OnNotify', FOnNotify);
    if Node.Sub_0089847C('ExecuteState') then
      SetOnProgress(Node.Sub_00896BAC('ExecuteState', GetOnProgress))
    else
      SetOnProgress(Node.Sub_00896BAC('OnProgress', GetOnProgress));
    FScanPlayerName := Node.Sub_00896BAC('ScanPlayerName', FScanPlayerName);
    FScanMode := Sub_00766CA8(Node.Sub_00896BAC('ScanMode', Sub_00766C8C(FScanMode)));
    FOnInclude := Node.Sub_00896BAC('OnInclude', FOnInclude);
    FOnDeclude := Node.Sub_00896BAC('OnDeclude', FOnDeclude);
    FExecuteAsFunc := Node.Sub_008967B4('ExecuteAsFunc', FExecuteAsFunc);
    FUseCollision := Node.Sub_008967B4('UseCollision', FUseCollision);
    FUseScanPlayer := Node.Sub_008967B4('UseScanPlayer', FUseScanPlayer);
    FUseInitialized := Node.Sub_008967B4('UseInitialized', FUseInitialized);
    FUsePlayableObj := Node.Sub_008967B4('UsePlayableObj', FUsePlayableObj);
    FUseVisible := Node.Sub_008967B4('UseVisible', FUseVisible);
    FIncludeFunc := nil;
    FDecludeFunc := nil;
    Sub_00767EA4(FMinX, FMinY, FMaxX, FMaxY);
  end;
end;

{ 0x767A54 }
procedure TXAIRegion.Sub_00767A54(Node: TOSWParserStruct);
begin
  Node.Sub_008971C4('Name', FName);
  Node.Sub_00896E90('Enabled', FEnabled);
  Node.Sub_0089713C('MinX', FMinX);
  Node.Sub_0089713C('MinY', FMinY);
  Node.Sub_0089713C('MaxX', FMaxX);
  Node.Sub_0089713C('MaxY', FMaxY);
  Node.Sub_00896E90('ScanObjects', FScanObjects);
  Node.Sub_008970B0('Interval', FInterval);
  Node.Sub_0089713C('DeltaTime', FDeltaTime);
  FStateMachine.Sub_00862CC4(Node.Sub_00895430('StateMachine'));
  Node.Sub_008971C4('OnNotify', FOnNotify);
  Node.Sub_008971C4('OnProgress', GetOnProgress);
  Node.Sub_008971C4('ScanPlayerName', FScanPlayerName);
  Node.Sub_008971C4('ScanMode', Sub_00766C8C(FScanMode));
  Node.Sub_008971C4('OnInclude', FOnInclude);
  Node.Sub_008971C4('OnDeclude', FOnDeclude);
  Node.Sub_00896E90('ExecuteAsFunc', FExecuteAsFunc);
  Node.Sub_00896E90('UseCollision', FUseCollision);
  Node.Sub_00896E90('UseScanPlayer', FUseScanPlayer);
  Node.Sub_00896E90('UseInitialized', FUseInitialized);
  Node.Sub_00896E90('UsePlayableObj', FUsePlayableObj);
  Node.Sub_00896E90('UseVisible', FUseVisible);
end;

{ 0x767DBC }
procedure TXAIRegion.SetOnInclude(const Value: AnsiString);
begin
  FOnInclude := Value;
  if FExecuteAsFunc then
    FIncludeFunc := Sub_00705944.Sub_0070E9FC(FOnInclude)
  else
    FIncludeFunc := nil;
end;

{ 0x767DF0 }
procedure TXAIRegion.SetOnDeclude(const Value: AnsiString);
begin
  FOnDeclude := Value;
  if FExecuteAsFunc then
    FDecludeFunc := Sub_00705944.Sub_0070E9FC(FOnDeclude)
  else
    FDecludeFunc := nil;
end;

{ 0x767E24 }
procedure TXAIRegion.SetMaxX(Value: Single);
begin
  FMaxX := Value;
  Sub_00767EA4(FMinX, FMinY, FMaxX, FMaxY);
end;

{ 0x767E44 }
procedure TXAIRegion.SetMaxY(Value: Single);
begin
  FMaxY := Value;
  Sub_00767EA4(FMinX, FMinY, FMaxX, FMaxY);
end;

{ 0x767E64 }
procedure TXAIRegion.SetMinX(Value: Single);
begin
  FMinX := Value;
  Sub_00767EA4(FMinX, FMinY, FMaxX, FMaxY);
end;

{ 0x767E84 }
procedure TXAIRegion.SetMinY(Value: Single);
begin
  FMinY := Value;
  Sub_00767EA4(FMinX, FMinY, FMaxX, FMaxY);
end;

{ 0x767EA4: the sectors under the old cell rectangle lose one weight, those under the new one gain one }
procedure TXAIRegion.Sub_00767EA4(X0, Y0, X1, Y1: Single);
var
  X, Y: Integer;
begin
  for X := FMinXIndex to FMaxXIndex do
    for Y := FMinYIndex to FMaxYIndex do
      GetSpacePartition.Sector(X, Y).SetWeight(GetSpacePartition.Sector(X, Y).Weight - 1);
  FMinX := X0;
  FMinY := Y0;
  FMaxX := X1;
  FMaxY := Y1;
  FMinXIndex := GetSpacePartition.CellX(X0);
  FMinYIndex := GetSpacePartition.CellY(Y0);
  FMaxXIndex := GetSpacePartition.CellX(X1);
  FMaxYIndex := GetSpacePartition.CellY(Y1);
  for X := FMinXIndex to FMaxXIndex do
    for Y := FMinYIndex to FMaxYIndex do
      GetSpacePartition.Sector(X, Y).SetWeight(GetSpacePartition.Sector(X, Y).Weight + 1);
  if not FScanObjects and FEnabled then
    Sub_00768824(False, True);
end;

{ 0x767FDC }
procedure TXAIRegion.Sub_00767FDC;
begin
  FObjects.Clear;
  Sub_007680B4;
end;

{ 0x767FF0 }
function TXAIRegion.Sub_00767FF0: Integer;
begin
  Result := FObjects.Count;
end;

{ 0x767FF8 }
function TXAIRegion.Sub_00767FF8(Obj: TXGameObject; CheckExisting: Boolean): Boolean;
begin
  Result := False;
  if Obj <> nil then
    if not CheckExisting or (CheckExisting and (FObjects.IndexOf(Obj) = -1)) then
    begin
      FObjects.Add(Obj);
      if Obj.FGroup <> nil then
        Result := Sub_007680D4(TObject(Obj.FGroup));
      Result := Result or (FScanMode = airsmGameObjects);
    end;
end;

{ 0x76805C }
function TXAIRegion.Sub_0076805C(Index: Integer): Boolean;
begin
  Result := False;
  if (Index >= 0) and (Index < FObjects.Count) then
  begin
    if TXGameObject(FObjects.List^[Index]).FGroup <> nil then
      Result := Sub_00768194(TObject(TXGameObject(FObjects.List^[Index]).FGroup));
    FObjects.Delete(Index);
    Result := Result or (FScanMode = airsmGameObjects);
  end;
end;

{ 0x7680B4 }
procedure TXAIRegion.Sub_007680B4;
begin
  FGroups.Clear;
  FGroupCounts.Sub_004A96C4;
end;

{ 0x7680CC }
function TXAIRegion.Sub_007680CC: Integer;
begin
  Result := FGroups.Count;
end;

{ 0x7680D4 }
function TXAIRegion.Sub_007680D4(Group: TObject): Boolean;
var
  I: Integer;
begin
  Result := False;
  if Group <> nil then
  begin
    I := FGroups.IndexOf(Group);
    if I = -1 then
    begin
      FGroups.Add(Group);
      FGroupCounts.Sub_004AA56C(1);
      Result := FScanMode = airsmGroups;
    end
    else
      FGroupCounts.Sub_004AA664(I, FGroupCounts.Sub_004AA618(I) + 1);
  end;
end;

{ 0x768134 }
function TXAIRegion.Sub_00768134(Index: Integer): Boolean;
begin
  Result := False;
  if (Index >= 0) and (Index < FGroups.Count) then
  begin
    FGroupCounts.Sub_004AA664(Index, FGroupCounts.Sub_004AA618(Index) - 1);
    if FGroupCounts.Sub_004AA618(Index) <= 0 then
    begin
      Result := FScanMode = airsmGroups;
      FGroups.Delete(Index);
      FGroupCounts.Sub_004A96E8(Index);
    end;
  end;
end;

{ 0x768194 }
function TXAIRegion.Sub_00768194(Group: TObject): Boolean;
begin
  if Group <> nil then
    Result := Sub_00768134(FGroups.IndexOf(Group))
  else
    Result := False;
end;

{ 0x7681BC: the script variables of the handled object (XDScriptMisc 0x904464 handle, 0x9044AC region name) }
procedure TXAIRegion.Sub_007681BC(Obj: TXGameObject);
begin
  if FScanMode = airsmGameObjects then
  begin
    PPtrInt(@XDScriptMisc.G00904464)^ := PtrInt(Obj);
    FStateMachine.Sub_00863FD0('Handle', IntToStr(PtrInt(Obj)));
  end
  else
  begin
    PPtrInt(@XDScriptMisc.G00904464)^ := TXGroup(Obj.FGroup).Sub_007B03C0;
    FStateMachine.Sub_00863FD0('Handle', IntToStr(TXGroup(Obj.FGroup).Sub_007B03C0));
  end;
  XDScriptMisc.G009044AC := FName;
  FStateMachine.Sub_00863FD0('Name', FName);
end;

{ 0x7682C4 }
procedure TXAIRegion.Sub_007682C4(Obj: TXGameObject);
var
  L: array of Pointer;
begin
  if FOnInclude = '' then Exit;
  if FExecuteAsFunc then
  begin
    if FIncludeFunc = nil then
      FIncludeFunc := Sub_00705944.Sub_0070E9FC(FOnInclude);
    if FIncludeFunc <> nil then
    begin
      SetLength(L, 2);
      L[0] := Self;
      L[1] := Obj;
      Sub_007059F0(FIncludeFunc.Address, L);
    end;
  end
  else
  begin
    Sub_007681BC(Obj);
    FStateMachine.Sub_008638E0(FOnInclude);
  end;
end;

{ 0x7683A4 }
procedure TXAIRegion.Sub_007683A4(Obj: TXGameObject);
var
  L: array of Pointer;
begin
  if FOnDeclude = '' then Exit;
  if FExecuteAsFunc then
  begin
    if FDecludeFunc = nil then
      FDecludeFunc := Sub_00705944.Sub_0070E9FC(FOnDeclude);
    if FDecludeFunc <> nil then
    begin
      SetLength(L, 2);
      L[0] := Self;
      L[1] := Obj;
      Sub_007059F0(FDecludeFunc.Address, L);
    end;
  end
  else
  begin
    Sub_007681BC(Obj);
    FStateMachine.Sub_008638E0(FOnDeclude);
  end;
end;

{ 0x768460 }
procedure TXAIRegion.Sub_00768460(Obj: TXGameObject);
begin
  if FOnNotify <> '' then
    if FScanMode = airsmGameObjects then
      Obj.Sub_007CA310(FOnNotify)
    else
      TXGroup(Obj.FGroup).Sub_007B1FB0(FOnNotify);
end;

{ 0x768490 }
procedure TXAIRegion.Sub_00768490(Obj: TXGameObject);
begin
  TXAIRegions(Collection).FAIRegionManager.FCurrentAIRegion := Self;
  TXAIRegions(Collection).FAIRegionManager.FCurrentIncludeEv := True;
  Sub_007682C4(Obj);
  Sub_00768460(Obj);
  TXAIRegions(Collection).FAIRegionManager.FCurrentAIRegion := nil;
end;

{ 0x7684C4 }
procedure TXAIRegion.Sub_007684C4(Obj: TXGameObject);
begin
  TXAIRegions(Collection).FAIRegionManager.FCurrentAIRegion := Self;
  TXAIRegions(Collection).FAIRegionManager.FCurrentIncludeEv := False;
  Sub_007683A4(Obj);
  Sub_00768460(Obj);
  TXAIRegions(Collection).FAIRegionManager.FCurrentAIRegion := nil;
end;

{ 0x7684F8 }
function TXAIRegion.Sub_007684F8(Child: TXSpaceChild): Boolean;
begin
  if FUseInitialized and not TXGameObject(Child.SceneObject).Sub_007C32D4 then
  begin
    Result := False;
    Exit;
  end;
  if FUsePlayableObj and not TXGameObject(Child.SceneObject).Sub_007C7EAC then
    Result := False
  else if FUseVisible and not TXGameObject(Child.SceneObject).Visible then
    Result := False
  else if FUseCollision and not Child.Enabled then
    Result := False
  else if FUseScanPlayer and (Sub_00766D8C <> nil) and
    (TObject(Sub_00766D8C) <> TXGameObject(Child.SceneObject).FOwnerPlayer) then
    Result := False
  else
    Result := True;
end;

{ 0x76857C }
procedure TXAIRegion.Sub_0076857C(Obj: TXGameObject; Notify: Boolean);
var
  R: TXSpaceChild;
  Accepted, Inside: Boolean;
  I: Integer;
begin
  R := TXSpaceChild(Obj.TagObject);
  Accepted := Sub_007684F8(R);
  Inside := Sub_00766CC0(R.FField0154, R.FField0155, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex) or
    Sub_00766CC0(R.FField0152, R.FField0155, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex) or
    Sub_00766CC0(R.FField0152, R.FField0153, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex) or
    Sub_00766CC0(R.FField0154, R.FField0153, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex);
  I := FObjects.IndexOf(Obj);
  if I >= 0 then
  begin
    if not (Inside and Accepted) then
      if Sub_0076805C(I) and Notify then
        Sub_007684C4(Obj);
  end
  else if Accepted and Inside then
    if Sub_00767FF8(Obj, False) and Notify then
      Sub_00768490(Obj);
end;

{ 0x76867C }
procedure TXAIRegion.Sub_0076867C(Child: TXSpaceChild; OldLeft, OldTop, OldRight, OldBottom: Integer);
var
  Index: Integer;
  Accepted, OldInside, NewInside: Boolean;
begin
  if FScanObjects then Exit;
  if FEnabled then
  begin
    Accepted := Sub_007684F8(Child);
    OldInside := Sub_00766CC0(OldLeft, OldTop, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex) or
      Sub_00766CC0(OldRight, OldTop, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex) or
      Sub_00766CC0(OldRight, OldBottom, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex) or
      Sub_00766CC0(OldLeft, OldBottom, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex);
    if not Accepted and not OldInside then Exit;
    NewInside := Sub_00766CC0(Child.FField0154, Child.FField0155, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex) or
      Sub_00766CC0(Child.FField0152, Child.FField0155, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex) or
      Sub_00766CC0(Child.FField0152, Child.FField0153, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex) or
      Sub_00766CC0(Child.FField0154, Child.FField0153, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex);
    if (not Accepted and NewInside) or not (OldInside xor NewInside) then Exit;
    Index := FObjects.IndexOf(Child.SceneObject);
    if Index >= 0 then
    begin
      if not NewInside and Sub_0076805C(Index) then
        Sub_007684C4(TXGameObject(Child.SceneObject));
    end
    else if NewInside and Sub_00767FF8(TXGameObject(Child.SceneObject), False) then
      Sub_00768490(TXGameObject(Child.SceneObject));
  end;
end;

{ 0x768824 }
procedure TXAIRegion.Sub_00768824(Reset, Notify: Boolean);
var
  I, J, X, Y: Integer;
  Obj: TXGameObject;
  R: TXSpaceChild;
  Inside: Boolean;
  Sector: TXSpaceSector;
begin
  if (GetSpacePartition <> nil) and NotTrue(FMinX > FMaxX) and NotTrue(FMinY > FMaxY) then
  begin
    if Reset then
    begin
      if Notify then
        for I := 0 to FObjects.Count - 1 do
          Sub_007684C4(TXGameObject(FObjects.List^[I]));
      Sub_00767FDC;
    end
    else
      for I := FObjects.Count - 1 downto 0 do
      begin
        Obj := TXGameObject(FObjects.List^[I]);
        R := TXSpaceChild(Obj.TagObject);
        Inside := Sub_00766CC0(R.FField0154, R.FField0155, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex) or
          Sub_00766CC0(R.FField0152, R.FField0155, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex) or
          Sub_00766CC0(R.FField0152, R.FField0153, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex) or
          Sub_00766CC0(R.FField0154, R.FField0153, FMinXIndex, FMinYIndex, FMaxXIndex, FMaxYIndex);
        if not Inside or not Sub_007684F8(R) then
          if Sub_0076805C(I) and Notify then
            Sub_007684C4(Obj);
      end;
    for Y := FMinYIndex to FMaxYIndex do
      for X := FMinXIndex to FMaxXIndex do
      begin
        Sector := GetSpacePartition.Sector(X, Y);
        for J := 0 to Sector.Count - 1 do
        begin
          R := TXSpaceChild(Sector.List^[J]);
          if (R.SceneObject is TXGameObject) and Sub_007684F8(R) and
            Sub_00767FF8(TXGameObject(R.SceneObject), True) and Notify then
            Sub_00768490(TXGameObject(R.SceneObject));
        end;
      end;
  end;
end;

{ 0x768A3C }
procedure TXAIRegion.Sub_00768A3C(const progressTime: TProgressTimes);
begin
  if FEnabled and (FInterval > 0) and (GetDateTimeManager <> nil) then
  begin
    FDeltaTime := GetDateTimeManager.GetCurrentIntervalFactor * (progressTime.deltaTime * 1000) / FInterval +
      FDeltaTime;
    if FDeltaTime > 1 then
    begin
      if FScanObjects then
      begin
        Sub_00768824(True, False);
        FStateMachine.Sub_00863984;
      end;
      FDeltaTime := 0;
    end;
  end;
end;

{ 0x768AB4 }
function TXAIRegion.Sub_00768AB4(const Name: AnsiString): Boolean;
begin
  Result := Sub_00768AE8(Name) <> -1;
end;

{ 0x768ACC }
function TXAIRegion.Sub_00768ACC(const PlayerName, Name: AnsiString): Boolean;
begin
  Result := Sub_00768B18(PlayerName, Name) <> -1;
end;

{ 0x768AE8 }
function TXAIRegion.Sub_00768AE8(const Name: AnsiString): Integer;
begin
  if FObjects.Count > 0 then
    Result := Sub_00768BD4(GetPlayers.Sub_0078F90C(Name))
  else
    Result := -1;
end;

{ 0x768B18 }
function TXAIRegion.Sub_00768B18(const PlayerName, ObjectName: AnsiString): Integer;
var
  I: Integer;
  P: TXPlayer;
begin
  Result := -1;
  if FObjects.Count > 0 then
  begin
    P := GetPlayers.Sub_0078F90C(PlayerName);
    if P <> nil then
      for I := 0 to FObjects.Count - 1 do
        if TXGameObject(FObjects.List^[I]).FOwnerPlayer = P then
          if SameText(TXGameObject(FObjects.List^[I]).Sub_007C7DB8, ObjectName) then
          begin
            Result := I;
            Break;
          end;
  end;
end;

{ 0x768BD4 }
function TXAIRegion.Sub_00768BD4(Player: TObject): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FObjects.Count - 1 do
    if Player = TXGameObject(FObjects.List^[I]).FOwnerPlayer then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x768C08 }
function TXAIRegion.Sub_00768C08(const Name: AnsiString): Boolean;
begin
  Result := Sub_00768C3C(Name) <> -1;
end;

{ 0x768C20 }
function TXAIRegion.Sub_00768C20(const PlayerName, Name: AnsiString): Boolean;
begin
  Result := Sub_00768C6C(PlayerName, Name) <> -1;
end;

{ 0x768C3C }
function TXAIRegion.Sub_00768C3C(const Name: AnsiString): Integer;
begin
  if FGroups.Count > 0 then
    Result := Sub_00768CEC(GetPlayers.Sub_0078F90C(Name))
  else
    Result := -1;
end;

{ 0x768C6C }
function TXAIRegion.Sub_00768C6C(const PlayerName, GroupName: AnsiString): Integer;
var
  I: Integer;
  P: TXPlayer;
begin
  Result := -1;
  if FGroups.Count > 0 then
  begin
    P := GetPlayers.Sub_0078F90C(PlayerName);
    if P <> nil then
      for I := 0 to FGroups.Count - 1 do
        if TObject(P) = TXGroup(FGroups.List^[I]).Sub_007B049C then
          if SameText(TXGroup(FGroups.List^[I]).Name, GroupName) then
          begin
            Result := I;
            Break;
          end;
  end;
end;

{ 0x768CEC }
function TXAIRegion.Sub_00768CEC(Player: TObject): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FGroups.Count - 1 do
    if Player = TXGroup(FGroups.List^[I]).Sub_007B049C then
    begin
      Result := I;
      Break;
    end;
end;

{ ---------------------------------------------------------------- TXAIRegions }

{ 0x768D30 }
function TXAIRegions.Sub_00768D30(Index: Integer): TXAIRegion;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXAIRegion(Items[Index])
  else
    Result := nil;
end;

{ 0x768D58 }
constructor TXAIRegions.Create;
begin
  inherited Create(TXAIRegion);
  FAIRegionManager := nil;
end;

{ 0x768D98 }
destructor TXAIRegions.Destroy;
begin
  inherited Destroy;
end;

{ 0x768DC0 }
procedure TXAIRegions.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXAIRegions then
    FAIRegionManager := TXAIRegions(Source).FAIRegionManager;
end;

{ 0x768DEC }
function TXAIRegions.Sub_00768DEC: TXAIRegion;
begin
  Result := Add as TXAIRegion;
end;

{ 0x768E04 }
function TXAIRegions.Sub_00768E04(const Name: AnsiString): TXAIRegion;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(Sub_00768D30(I).FName, Name) then
    begin
      Result := Sub_00768D30(I);
      Break;
    end;
end;

{ 0x768E58 }
procedure TXAIRegions.Sub_00768E58;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
  begin
    Sub_00768D30(I).FIncludeFunc := nil;
    Sub_00768D30(I).FDecludeFunc := nil;
  end;
end;

{ 0x768E94 }
procedure TXAIRegions.Sub_00768E94(Stream: TStream; Version: Integer);
var
  N, I: Integer;
begin
  if Stream <> nil then
  begin
    N := Count;
    Stream.Write(N, 4);
    for I := 0 to N - 1 do
      Sub_00768D30(I).Sub_00767164(Stream, Version);
  end;
end;

{ 0x768EF4 }
procedure TXAIRegions.Sub_00768EF4(Stream: TStream; Version: Integer);
var
  N, I: Integer;
begin
  if Stream <> nil then
  begin
    Clear;
    Stream.Read(N, 4);
    for I := 0 to N - 1 do
      Sub_00768DEC.Sub_007672F0(Stream, Version);
  end;
end;

{ 0x768F48 }
procedure TXAIRegions.Sub_00768F48(Node: TOSWParserStruct);
var
  L: TOSWParserStruct;
  I: Integer;
begin
  Clear;
  L := Node.Sub_008959F8('AIRegions');
  if L <> nil then
    for I := 0 to L.Sub_008959B0 - 1 do
      Sub_00768DEC.Sub_00767538(L.Sub_00895D5C(I));
end;

{ 0x768FB8 }
procedure TXAIRegions.Sub_00768FB8(Node: TOSWParserStruct);
var
  L: TOSWParserStruct;
  I: Integer;
begin
  if Node <> nil then
  begin
    L := Node.Sub_00895430('AIRegions');
    for I := 0 to Count - 1 do
      Sub_00768D30(I).Sub_00767A54(L.Sub_00895430('*'));
  end;
end;

{ ---------------------------------------------------------------- TXAIRegionManager }

{ 0x76902C }
procedure TXAIRegionManager.SetCadencer(const Value: TOSWCadencer);
begin
  if FCadencer <> Value then
  begin
    if FCadencer <> nil then FCadencer.Sub_0050ABEC(Self);
    FCadencer := Value;
    if FCadencer <> nil then FCadencer.Sub_0050ABAC(Self);
  end;
end;

{ 0x769058 }
constructor TXAIRegionManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEnabled := True;
  FAIRegions := TXAIRegions.Create;
  FAIRegions.FAIRegionManager := Self;
  FCadencer := nil;
  FPlayers := nil;
  FSpacePartition := nil;
end;

{ 0x7690C0 }
destructor TXAIRegionManager.Destroy;
begin
  FAIRegions.Destroy;
  inherited Destroy;
end;

{ 0x7690F0 }
procedure TXAIRegionManager.Sub_00890850(const ProgressTime: TProgressTimes);
var
  I: Integer;
begin
  if not FEnabled then Exit;
  for I := FAIRegions.Count - 1 downto 0 do
    FAIRegions.Sub_00768D30(I).Sub_00768A3C(ProgressTime);
end;

{ 0x769128 }
procedure TXAIRegionManager.Sub_00769128(Stream: TStream; Version: Integer);
begin
  if Stream <> nil then
  begin
    Stream.Write(FEnabled, 1);
    FAIRegions.Sub_00768E94(Stream, Version);
  end;
end;

{ 0x769158 }
procedure TXAIRegionManager.Sub_00769158(Stream: TStream; Version: Integer);
begin
  if Stream <> nil then
  begin
    Stream.Read(FEnabled, 1);
    FAIRegions.Sub_00768EF4(Stream, Version);
  end;
end;

{ 0x769188 }
procedure TXAIRegionManager.Sub_00769188(const FileName: AnsiString);
var
  P: TOSWParserEx;
begin
  if FileName = '' then Exit;
  P := TOSWParserEx.Create;
  Sub_00769284(P.Sub_00899DBC(nil, '', '', ''));
  P.Sub_0089940C(FileName);
  P.Destroy;
end;

{ 0x7691D0 }
procedure TXAIRegionManager.Sub_007691D0(const FileName: AnsiString);
var
  P: TOSWParserEx;
begin
  if not Sub_004C3618(FileName) then Exit;
  P := TOSWParserEx.Create;
  P.Sub_008990CC(FileName);
  if P.Sub_008990A4(0) <> nil then
    Sub_00769228(P.Sub_008990A4(0));
  P.Destroy;
end;

{ 0x769228 }
procedure TXAIRegionManager.Sub_00769228(Node: TOSWParserStruct);
var
  S: TOSWParserStruct;
begin
  S := Node.Sub_008959F8('AIRegionManager');
  if S <> nil then
  begin
    FEnabled := S.Sub_008967B4('Enabled', False);
    FAIRegions.Sub_00768F48(S);
  end;
end;

{ 0x769284 }
procedure TXAIRegionManager.Sub_00769284(Node: TOSWParserStruct);
var
  S: TOSWParserStruct;
begin
  S := Node.Sub_00895430('AIRegionManager');
  S.Sub_00896E90('Enabled', FEnabled);
  FAIRegions.Sub_00768FB8(S);
end;

{ 0x7692DC }
procedure TXAIRegionManager.SetSpacePartition(const Value: TXSpacePartition);
begin
  FSpacePartition := Value;
  if FSpacePartition <> nil then
    FSpacePartition.OnChange := Sub_007692F8;
end;

{ 0x7692F8 }
procedure TXAIRegionManager.Sub_007692F8(Child: TXSpaceChild; OldLeft, OldTop, OldRight, OldBottom: Integer);
var
  I: Integer;
begin
  if not FEnabled then Exit;
  if not (Child.SceneObject is TXGameObject) then Exit;
  for I := FAIRegions.Count - 1 downto 0 do
    FAIRegions.Sub_00768D30(I).Sub_0076867C(Child, OldLeft, OldTop, OldRight, OldBottom);
end;

{ 0x76935C }
procedure TXAIRegionManager.Sub_0076935C(Obj: TXGameObject);
var
  I: Integer;
begin
  if Obj <> nil then
    for I := FAIRegions.Count - 1 downto 0 do
      if FAIRegions.Sub_00768D30(I).Sub_00768194(TObject(Obj.FGroup)) then
        FAIRegions.Sub_00768D30(I).Sub_007684C4(Obj);
end;

{ 0x7693AC }
procedure TXAIRegionManager.Sub_007693AC(Obj: TXGameObject; Notify: Boolean);
var
  I: Integer;
begin
  if Obj <> nil then
    for I := FAIRegions.Count - 1 downto 0 do
      FAIRegions.Sub_00768D30(I).Sub_0076857C(Obj, Notify);
end;

{ 0x7693E8 }
procedure TXAIRegionManager.Sub_007693E8;
var
  I: Integer;
begin
  for I := FAIRegions.Count - 1 downto 0 do
    if not FAIRegions.Sub_00768D30(I).FScanObjects and FAIRegions.Sub_00768D30(I).FEnabled then
      FAIRegions.Sub_00768D30(I).Sub_00768824(False, True);
end;

end.
