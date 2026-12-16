unit XAIRegion;

interface

uses Classes, SysUtils, OSWMisc, OSWPersistentClasses, OSWVectorLists, OSWSerializer, XStateMachine, XSpacePartition, XGameObject, XGroup, XPlayer, XDateTimeManager, OSWCadencer;

type
{$IFNDEF FPC}
  PtrInt = Integer;
{$ENDIF}
  TXAIRegionScanMode = (airsmGameObjects, airsmGroups); // @size $01
  TXAIRegionManager = class;

  TXAIRegion = class(TCollectionItem) // @size $74
  public
    FName: AnsiString; // @offset $0C
    FEnabled: Boolean; // @offset $10
    FMinX: Single; // @offset $14
    FMinY: Single; // @offset $18
    FMaxX: Single; // @offset $1C
    FMaxY: Single; // @offset $20
    FMinColumn: Integer; // @offset $24
    FMinRow: Integer; // @offset $28
    FMaxColumn: Integer; // @offset $2C
    FMaxRow: Integer; // @offset $30
    FObjects: TPersistentObjectList; // @offset $34
    FGroups: TPersistentObjectList; // @offset $38
    FGroupIndices: TIntegerList; // @offset $3C
    FStateMachine: TXStateMachine; // @offset $40
    FScanObjects: Boolean; // @offset $44
    FInterval: Integer; // @offset $48
    FDeltaTime: Single; // @offset $4C
    FScanPlayer: TXPlayer; // @offset $50
    FScanPlayerName: AnsiString; // @offset $54
    FOnInclude: AnsiString; // @offset $58
    FOnDeclude: AnsiString; // @offset $5C
    FNotifyStateName: AnsiString; // @offset $60
    FIncludeFunction: PtrInt; // @offset $64
    FDecludeFunction: PtrInt; // @offset $68
    FExecuteAsFunc: Boolean; // @offset $6C
    FScanMode: TXAIRegionScanMode; // @offset $6D
    FUseCollision: Boolean; // @offset $6E
    FUseScanPlayer: Boolean; // @offset $6F
    FUseInitialized: Boolean; // @offset $70
    FUsePlayableObj: Boolean; // @offset $71
    FUseVisible: Boolean; // @offset $72
    function GetOnProgress: AnsiString; // @addr $766D6C
    procedure SetOnProgress(const Onprogress: AnsiString); // @addr $766D80
    procedure SetOnInclude(const Oninclude: AnsiString); // @addr $767DBC
    procedure SetOnDeclude(const Ondeclude: AnsiString); // @addr $767DF0
    procedure ClearObjects; // @addr $767FDC
    function CountObjects: Integer; // @addr $767FF0
    function CountGroups: Integer; // @addr $7680CC
    procedure ClearGroups; // @addr $7680B4
    procedure SetRectangle(MinX, MinY, MaxX, MaxY: Single); // @addr $767EA4
    procedure SaveToStream(Stream: TStream; Version: Integer); // @addr $767164
    procedure LoadFromStream(Stream: TStream; Version: Integer); // @addr $7672F0
    function GetObjectExists(const playername: AnsiString): Boolean; overload; // @addr $768AB4
    function GetObjectExists(const playername, basename: AnsiString): Boolean; overload; // @addr $768ACC @identity GetObjectExistsForPlayer
    function GetObjectIndex(const playername, basename: AnsiString): Integer; overload; // @addr $768B18
    function GetGroupExists(const playername: AnsiString): Boolean; overload; // @addr $768C08
    function GetGroupExists(const playername, groupname: AnsiString): Boolean; overload; // @addr $768C20 @identity GetGroupExistsForPlayer
    function GetGroupIndex(const playername, groupname: AnsiString): Integer; overload; // @addr $768C6C
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $767538
    procedure ToParserStruct(Node: TOSWParserStruct); // @addr $767A54
    constructor Create(Collection: TCollection); override; // @addr $766E0C
    destructor Destroy; override; // @addr $766FA0
    procedure Assign(Source: TPersistent); override; // @addr $767004
    function GetSpacePartition: TXSpacePartition; // @addr $766D24
    procedure DoScanObjects(Reset, Notify: Boolean); // @addr $768824
    function GetObject(Index: Integer): TXGameObject; // @addr $766CE0
    function GetGroup(Index: Integer): TXGroup; // @addr $766CFC
    function GetPlayers: TXPlayers; // @addr $766D38
    function GetDateTimeManager: TXDateTimeManager; // @addr $766D4C
    function GetScanPlayer: TXPlayer; // @addr $766D8C
    function AddObject(GameObject: TXGameObject; CheckDuplicate: Boolean): Boolean; // @addr $767FF8
    function DeleteObject(Index: Integer): Boolean; overload; // @addr $76805C
    function AddGroup(Group: TXGroup): Boolean; // @addr $7680D4
    function DeleteGroup(Index: Integer): Boolean; overload; // @addr $768134
    function DeleteGroup(Group: TXGroup): Boolean; overload; // @addr $768194 @identity DeleteGroupByObject
    procedure PrepareState(GameObject: TXGameObject); // @addr $7681BC
    procedure DoOnInclude(GameObject: TXGameObject); // @addr $7682C4
    procedure DoOnDeclude(GameObject: TXGameObject); // @addr $7683A4
    procedure DoOnNotify(GameObject: TXGameObject); // @addr $768460
    procedure ExecInclude(GameObject: TXGameObject); // @addr $768490
    procedure ExecDeclude(GameObject: TXGameObject); // @addr $7684C4
    function IsCompatible(Child: TXSpaceChild): Boolean; // @addr $7684F8
    procedure DoUpdateObject(GameObject: TXGameObject; Notify: Boolean); // @addr $76857C
    procedure DoOnChange(Child: TXSpaceChild; OldMinX, OldMinY, OldMaxX, OldMaxY: Integer); // @addr $76867C
    procedure DoProgress(const Times: TProgressTimes); // @addr $768A3C
    function GetObjectIndex(const PlayerName: AnsiString): Integer; overload; // @addr $768AE8 @identity GetObjectIndexByName
    function GetObjectIndex(Player: TXPlayer): Integer; overload; // @addr $768BD4 @identity IndexOfObjectByPlayer
    function GetGroupIndex(const PlayerName: AnsiString): Integer; overload; // @addr $768C3C @identity GetGroupIndexByName
    function GetGroupIndex(Player: TXPlayer): Integer; overload; // @addr $768CEC @identity IndexOfGroupByPlayer
    procedure SetStateMachine(Value: TXStateMachine); // @addr $766D18
    procedure SetScanPlayer(Value: TXPlayer); // @addr $766DC8
    procedure SetScanPlayerName(const Value: AnsiString); // @addr $766DF4
    procedure SetMaxX(Value: Single); // @addr $767E24
    procedure SetMaxY(Value: Single); // @addr $767E44
    procedure SetMinX(Value: Single); // @addr $767E64
    procedure SetMinY(Value: Single); // @addr $767E84
    function GetObjectExists(Item: TObject): Boolean; overload; // @unbound
    function GetObjectIndex(Item: TObject): Integer; overload; // @unbound
    function GetObjectExists(Player: TXPlayer): Boolean; overload; // @unbound
    function GetObjectExists(UniqueID: Integer): Boolean; overload; // @unbound
    function GetObjectIndex(UniqueID: Integer): Integer; overload; // @unbound
    function GetGroupExists(Item: TXGroup): Boolean; overload; // @unbound
    function GetGroupIndex(Item: TXGroup): Integer; overload; // @unbound
    function GetGroupExists(Player: TXPlayer): Boolean; overload; // @unbound
    function DeleteObject(GameObject: TXGameObject): Boolean; overload; // @unbound
    procedure CorrectMinMax; // @unbound
  published
    property Name: AnsiString read FName write FName;
    property Enabled: Boolean read FEnabled write FEnabled;
    property MinX: Single read FMinX write SetMinX;
    property MinY: Single read FMinY write SetMinY;
    property MaxX: Single read FMaxX write SetMaxX;
    property MaxY: Single read FMaxY write SetMaxY;
    property MinXIndex: Integer read FMinColumn;
    property MinYIndex: Integer read FMinRow;
    property MaxXIndex: Integer read FMaxColumn;
    property MaxYIndex: Integer read FMaxRow;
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
    property OnNotify: AnsiString read FNotifyStateName write FNotifyStateName;
    property ExecuteAsFunc: Boolean read FExecuteAsFunc write FExecuteAsFunc;
    property UseCollision: Boolean read FUseCollision write FUseCollision;
    property UseScanPlayer: Boolean read FUseScanPlayer write FUseScanPlayer;
    property UseInitialized: Boolean read FUseInitialized write FUseInitialized;
    property UsePlayableObj: Boolean read FUsePlayableObj write FUsePlayableObj;
    property UseVisible: Boolean read FUseVisible write FUseVisible;
  end;

  TXAIRegions = class(TCollection) // @size $1C
  public
    FOwner: TXAIRegionManager; // @offset $18
    function GetItems(Index: Integer): TXAIRegion; // @addr $768D30
    function FindName(const Name: AnsiString): TXAIRegion; // @addr $768E04
    constructor Create; // @addr $768D58
    destructor Destroy; override; // @addr $768D98
    procedure Assign(Source: TPersistent); override; // @addr $768DC0
    function Add: TXAIRegion; // @addr $768DEC
    procedure ResetFunctionAddress; // @addr $768E58
    procedure SaveToStream(Stream: TStream; Version: Integer); // @addr $768E94
    procedure LoadFromStream(Stream: TStream; Version: Integer); // @addr $768EF4
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $768F48
    procedure ToParserStruct(Node: TOSWParserStruct); // @addr $768FB8
    procedure SetItems(Index: Integer; Value: TXAIRegion); // @unbound
  published
    property AIRegionManager: TXAIRegionManager read FOwner write FOwner;
  end;

  TXAIRegionManager = class(TOSWUpdateAbleComponent) // @size $4C
  public
    FEnabled: Boolean; // @offset $30
    FRegions: TXAIRegions; // @offset $34
    FCadencer: TOSWCadencer; // @offset $38
    FPlayers: TXPlayers; // @offset $3C
    FPartition: TXSpacePartition; // @offset $40
    FCurrentRegion: TXAIRegion; // @offset $44
    FCurrentAIRegionIncludeEvent: Boolean; // @offset $48
    procedure SaveToTextFile(const filename: AnsiString); // @addr $769188
    procedure LoadFromTextFile(const filename: AnsiString); // @addr $7691D0
    procedure FromParserStruct(Parser: TOSWParserStruct); // @addr $769228
    procedure ToParserStruct(Parser: TOSWParserStruct); // @addr $769284
    procedure SaveToStream(Stream: TStream; Version: Integer); // @addr $769128
    procedure LoadFromStream(Stream: TStream; Version: Integer); // @addr $769158
    procedure SetCadencer(Value: TOSWCadencer); // @addr $76902C
    constructor Create(AOwner: TComponent); override; // @addr $769058
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $7690F0
    procedure SetSpacePartition(Value: TXSpacePartition); // @addr $7692DC
    procedure DoOnChange(Child: TXSpaceChild; OldMinX, OldMinY, OldMaxX, OldMaxY: Integer); // @addr $7692F8
    procedure DoGameObjectDelete(GameObject: TXGameObject); // @addr $76935C
    procedure DoUpdateObject(GameObject: TXGameObject; Notify: Boolean); // @addr $7693AC
    procedure DoScanObjects; // @addr $7693E8
    destructor Destroy; override; // @addr $7690C0
  published
    property Players: TXPlayers read FPlayers write FPlayers;
    property SpacePartition: TXSpacePartition read FPartition write SetSpacePartition;
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property Enabled: Boolean read FEnabled write FEnabled;
    property AIRegions: TXAIRegions read FRegions;
    property CurrentAIRegion: TXAIRegion read FCurrentRegion;
    property CurrentIncludeEv: Boolean read FCurrentAIRegionIncludeEvent;
  end;

const
  cTXAIRegionScanMode: array[TXAIRegionScanMode] of AnsiString = ('airsmGameObjects', 'airsmGroups'); // @addr $8FA554

function AIRegionScanModeToString(Mode: TXAIRegionScanMode): AnsiString; // @addr $766C8C

function StringToAIRegionScanMode(const Name: AnsiString): TXAIRegionScanMode; // @addr $766CA8

function IsPointInRect(Column, Row, MinColumn, MinRow, MaxColumn, MaxRow: Integer): Boolean; // @addr $766CC0

implementation

uses XDMScript, XDScriptMisc, dsBase, OSWApplicationFileIO, XMisc{$IFDEF CPUX86_64}, XScriptHandleTable{$ENDIF};

{ @routine $766C8C AIRegionScanModeToString }
function AIRegionScanModeToString(Mode: TXAIRegionScanMode): AnsiString;
begin
  Result := cTXAIRegionScanMode[Mode];
end;
{ @end $766C8C }

{ @routine $766CA8 StringToAIRegionScanMode }
function StringToAIRegionScanMode(const Name: AnsiString): TXAIRegionScanMode;
begin
  Result := TXAIRegionScanMode(GetEnumByName(cTXAIRegionScanMode, Name, 0));
end;
{ @end $766CA8 }

{ @routine $766CC0 IsPointInRect }
function IsPointInRect(Column, Row, MinColumn, MinRow, MaxColumn, MaxRow: Integer): Boolean;
begin
  Result := (Column >= MinColumn) and (Column <= MaxColumn) and (Row >= MinRow) and (Row <= MaxRow);
end;
{ @end $766CC0 }

{ @routine $766CE0 TXAIRegion_GetObject }
function TXAIRegion.GetObject(Index: Integer): TXGameObject;
begin
  if (Index >= 0) and (Index < FObjects.Count) then
    Result := TXGameObject(FObjects.List^[Index])
  else
    Result := nil;
end;
{ @end $766CE0 }

{ @routine $766CFC TXAIRegion_GetGroup }
function TXAIRegion.GetGroup(Index: Integer): TXGroup;
begin
  if (Index >= 0) and (Index < FGroups.Count) then
    Result := TXGroup(FGroups.List^[Index])
  else
    Result := nil;
end;
{ @end $766CFC }

{ @routine $766D18 TXAIRegion_SetStateMachine }
procedure TXAIRegion.SetStateMachine(Value: TXStateMachine);
begin
  FStateMachine.Assign(Value);
end;
{ @end $766D18 }

{ @routine $766D24 TXAIRegion_GetSpacePartition }
function TXAIRegion.GetSpacePartition: TXSpacePartition;
begin
  if (Collection <> nil) and (TXAIRegions(Collection).FOwner <> nil) then
    Result := TXAIRegions(Collection).FOwner.FPartition
  else
    Result := nil;
end;
{ @end $766D24 }

{ @routine $766D38 TXAIRegion_GetPlayers }
function TXAIRegion.GetPlayers: TXPlayers;
begin
  if (Collection <> nil) and (TXAIRegions(Collection).FOwner <> nil) then
    Result := TXAIRegions(Collection).FOwner.FPlayers
  else
    Result := nil;
end;
{ @end $766D38 }

{ @routine $766D4C TXAIRegion_GetDateTimeManager }
function TXAIRegion.GetDateTimeManager: TXDateTimeManager;
begin
  if GetPlayers <> nil then
    Result := GetPlayers.GetDateTimeManager
  else
    Result := nil;
end;
{ @end $766D4C }

{ @routine $766D6C TXAIRegion_GetOnProgress }
function TXAIRegion.GetOnProgress: AnsiString;
begin
  Result := FStateMachine.GetCurrentStateName;
end;
{ @end $766D6C }

{ @routine $766D80 TXAIRegion_SetOnProgress }
procedure TXAIRegion.SetOnProgress(const Onprogress: AnsiString);
begin
  FStateMachine.SwitchToState(Onprogress);
end;
{ @end $766D80 }

{ @routine $766D8C TXAIRegion_GetScanPlayer }
function TXAIRegion.GetScanPlayer: TXPlayer;
var
  PlayersObj: TXPlayers;
begin
  if (FScanPlayer = nil) and (Length(FScanPlayerName) > 0) then
  begin
    PlayersObj := GetPlayers;
    if PlayersObj <> nil then
      FScanPlayer := TXPlayer(PlayersObj.GetPlayerByName(FScanPlayerName));
    if FScanPlayer = nil then
      FScanPlayerName := '';
  end;
  Result := FScanPlayer;
end;
{ @end $766D8C }

{ @routine $766DC8 TXAIRegion_SetScanPlayer }
procedure TXAIRegion.SetScanPlayer(Value: TXPlayer);
begin
  if Value <> FScanPlayer then
  begin
    FScanPlayer := Value;
    if FScanPlayer <> nil then FScanPlayerName := FScanPlayer.FCurrentPlayerName
    else FScanPlayerName := '';
  end;
end;
{ @end $766DC8 }

{ @routine $766DF4 TXAIRegion_SetScanPlayerName }
procedure TXAIRegion.SetScanPlayerName(const Value: AnsiString);
begin
  FScanPlayerName := Value;
  FScanPlayer := nil;
end;
{ @end $766DF4 }

{ @routine $766E0C TXAIRegion_Create }
constructor TXAIRegion.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FName := Format('AIRegion%d', [Index]);
  FEnabled := False;
  FObjects := TPersistentObjectList.Create;
  FObjects.ReleaseStorageOnClear := False;
  FGroups := TPersistentObjectList.Create;
  FGroups.ReleaseStorageOnClear := False;
  FGroupIndices := TIntegerList.Create;
  FGroupIndices.ReleaseOnClear := False;
  FStateMachine := TXStateMachine.Create;
  FScanObjects := False;
  FInterval := 1000;
  FDeltaTime := 0;
  FScanPlayer := nil;
  FScanPlayerName := '';
  FScanMode := airsmGroups;
  FMinColumn := 1;
  FMinRow := 1;
  FMaxColumn := 0;
  FMaxRow := 0;
  FOnInclude := '';
  FOnDeclude := '';
  FNotifyStateName := '';
  FIncludeFunction := 0;
  FDecludeFunction := 0;
  FExecuteAsFunc := False;
  FUseCollision := True;
  FUseScanPlayer := True;
  FUseInitialized := True;
  FUsePlayableObj := True;
  FUseVisible := True;
  SetRectangle(-1, -1, 1, 1);
end;
{ @end $766E0C }

{ @routine $766FA0 TXAIRegion_Destroy }
destructor TXAIRegion.Destroy;
begin
  SetRectangle(0, 0, -1, -1);
  inherited Destroy;
  FObjects.Destroy;
  FGroups.Destroy;
  FGroupIndices.Destroy;
  FStateMachine.Destroy;
end;
{ @end $766FA0 }

{ @routine $767004 TXAIRegion_Assign }
procedure TXAIRegion.Assign(Source: TPersistent);
begin
  if Source is TXAIRegion then
  begin
    SetRectangle(0, 0, -1, -1);
    with TXAIRegion(Source) do
    begin
      Self.FName := FName;
      Self.FEnabled := FEnabled;
      Self.FMinX := FMinX;
      Self.FMinY := FMinY;
      Self.FMaxX := FMaxX;
      Self.FMaxY := FMaxY;
      Self.FObjects.Assign(FObjects);
      Self.FGroups.Assign(FGroups);
      Self.FGroupIndices.Assign(FGroupIndices);
      Self.FStateMachine.Assign(FStateMachine);
      Self.FScanObjects := FScanObjects;
      Self.FInterval := FInterval;
      Self.FDeltaTime := FDeltaTime;
      Self.SetOnProgress(GetOnProgress);
      Self.FOnInclude := FOnInclude;
      Self.FOnDeclude := FOnDeclude;
      Self.FNotifyStateName := FNotifyStateName;
      Self.FScanPlayer := FScanPlayer;
      Self.FScanPlayerName := FScanPlayerName;
      Self.FScanMode := FScanMode;
      Self.FIncludeFunction := FIncludeFunction;
      Self.FDecludeFunction := FDecludeFunction;
      Self.FExecuteAsFunc := FExecuteAsFunc;
      Self.FUseCollision := FUseCollision;
      Self.FUseScanPlayer := FUseScanPlayer;
      Self.FUseInitialized := FUseInitialized;
      Self.FUsePlayableObj := FUsePlayableObj;
      Self.FUseVisible := FUseVisible;
    end;
    SetRectangle(FMinX, FMinY, FMaxX, FMaxY);
  end;
end;
{ @end $767004 }

{ @routine $767164 TXAIRegion_SaveToStream }
procedure TXAIRegion.SaveToStream(Stream: TStream; Version: Integer);
begin
  if Assigned(Stream) then
  begin
    SaveStrStream(Stream, FName);
    Stream.Write(FEnabled, SizeOf(FEnabled));
    Stream.Write(FMinX, SizeOf(FMinX));
    Stream.Write(FMinY, SizeOf(FMinY));
    Stream.Write(FMaxX, SizeOf(FMaxX));
    Stream.Write(FMaxY, SizeOf(FMaxY));
    Stream.Write(FScanObjects, SizeOf(FScanObjects));
    Stream.Write(FInterval, SizeOf(FInterval));
    Stream.Write(FDeltaTime, SizeOf(FDeltaTime));
    FStateMachine.SaveToBinStream(Stream);
    SaveStrStream(Stream, FNotifyStateName);
    SaveStrStream(Stream, GetOnProgress);
    SaveStrStream(Stream, FScanPlayerName);
    Stream.Write(FScanMode, SizeOf(FScanMode));
    SaveStrStream(Stream, FOnInclude);
    SaveStrStream(Stream, FOnDeclude);
    if Version > 5 then Stream.Write(FExecuteAsFunc, SizeOf(FExecuteAsFunc));
    if Version > 6 then
    begin
      Stream.Write(FUseCollision, SizeOf(FUseCollision));
      Stream.Write(FUseScanPlayer, SizeOf(FUseScanPlayer));
      Stream.Write(FUseInitialized, SizeOf(FUseInitialized));
      Stream.Write(FUsePlayableObj, SizeOf(FUsePlayableObj));
      Stream.Write(FUseVisible, SizeOf(FUseVisible));
    end;
  end;
end;
{ @end $767164 }

{ @routine $7672F0 TXAIRegion_LoadFromStream }
procedure TXAIRegion.LoadFromStream(Stream: TStream; Version: Integer);
var
  Temp: Single;
begin
  if Assigned(Stream) then
  begin
    SetRectangle(0, 0, -1, -1);
    FName := LoadStrStream(Stream);
    Stream.Read(FEnabled, SizeOf(FEnabled));
    Stream.Read(FMinX, SizeOf(FMinX));
    Stream.Read(FMinY, SizeOf(FMinY));
    Stream.Read(FMaxX, SizeOf(FMaxX));
    Stream.Read(FMaxY, SizeOf(FMaxY));
    if FMinX > FMaxX then
    begin
      Temp := FMinX;
      FMinX := FMaxX;
      FMaxX := Temp;
    end;
    if FMinY > FMaxY then
    begin
      Temp := FMinY;
      FMinY := FMaxY;
      FMaxY := Temp;
    end;
    Stream.Read(FScanObjects, SizeOf(FScanObjects));
    Stream.Read(FInterval, SizeOf(FInterval));
    Stream.Read(FDeltaTime, SizeOf(FDeltaTime));
    FStateMachine.LoadFromBinStream(Stream);
    ClearObjects;
    FNotifyStateName := LoadStrStream(Stream);
    SetOnProgress(LoadStrStream(Stream));
    FScanPlayerName := LoadStrStream(Stream);
    FScanPlayer := nil;
    Stream.Read(FScanMode, SizeOf(FScanMode));
    FOnInclude := LoadStrStream(Stream);
    FOnDeclude := LoadStrStream(Stream);
    if Version > 5 then Stream.Read(FExecuteAsFunc, SizeOf(FExecuteAsFunc));
    if Version > 6 then
    begin
      Stream.Read(FUseCollision, SizeOf(FUseCollision));
      Stream.Read(FUseScanPlayer, SizeOf(FUseScanPlayer));
      Stream.Read(FUseInitialized, SizeOf(FUseInitialized));
      Stream.Read(FUsePlayableObj, SizeOf(FUsePlayableObj));
      Stream.Read(FUseVisible, SizeOf(FUseVisible));
    end;
    FIncludeFunction := 0;
    FDecludeFunction := 0;
    SetRectangle(FMinX, FMinY, FMaxX, FMaxY);
  end;
end;
{ @end $7672F0 }

{ @routine $767538 TXAIRegion_FromParserStruct }
procedure TXAIRegion.FromParserStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  Temp: Single;
begin
  if Node <> nil then
  begin
    SetRectangle(0, 0, -1, -1);
    FName := Node.ReadAsString('Name', '');
    FEnabled := Node.ReadAsBoolean('Enabled', FEnabled);
    FMinX := Node.ReadAsSingle('MinX', FMinX);
    FMinY := Node.ReadAsSingle('MinY', FMinY);
    FMaxX := Node.ReadAsSingle('MaxX', FMaxX);
    FMaxY := Node.ReadAsSingle('MaxY', FMaxY);
    if FMinX > FMaxX then
    begin
      Temp := FMinX;
      FMinX := FMaxX;
      FMaxX := Temp;
    end;
    if FMinY > FMaxY then
    begin
      Temp := FMinY;
      FMinY := FMaxY;
      FMaxY := Temp;
    end;
    FScanObjects := Node.ReadAsBoolean('ScanObjects', FScanObjects);
    FInterval := Node.ReadAsInteger('Interval', FInterval);
    FDeltaTime := Node.ReadAsSingle('DeltaTime', FDeltaTime);
    Child := Node.GetChild('StateMachine');
    if Child <> nil then
      FStateMachine.FromParserStruct(Child, False);
    ClearObjects;
    if Node.IsExists('NotifyState') then
      FNotifyStateName := Node.ReadAsString('NotifyState', FNotifyStateName)
    else
      FNotifyStateName := Node.ReadAsString('OnNotify', FNotifyStateName);
    if Node.IsExists('ExecuteState') then
      SetOnProgress(Node.ReadAsString('ExecuteState', GetOnProgress))
    else
      SetOnProgress(Node.ReadAsString('OnProgress', GetOnProgress));
    FScanPlayerName := Node.ReadAsString('ScanPlayerName', FScanPlayerName);
    FScanMode := StringToAIRegionScanMode(Node.ReadAsString('ScanMode', AIRegionScanModeToString(FScanMode)));
    FOnInclude := Node.ReadAsString('OnInclude', FOnInclude);
    FOnDeclude := Node.ReadAsString('OnDeclude', FOnDeclude);
    FExecuteAsFunc := Node.ReadAsBoolean('ExecuteAsFunc', FExecuteAsFunc);
    FUseCollision := Node.ReadAsBoolean('UseCollision', FUseCollision);
    FUseScanPlayer := Node.ReadAsBoolean('UseScanPlayer', FUseScanPlayer);
    FUseInitialized := Node.ReadAsBoolean('UseInitialized', FUseInitialized);
    FUsePlayableObj := Node.ReadAsBoolean('UsePlayableObj', FUsePlayableObj);
    FUseVisible := Node.ReadAsBoolean('UseVisible', FUseVisible);
    FIncludeFunction := 0;
    FDecludeFunction := 0;
    SetRectangle(FMinX, FMinY, FMaxX, FMaxY);
  end;
end;
{ @end $767538 }

{ @routine $767A54 TXAIRegion_ToParserStruct }
procedure TXAIRegion.ToParserStruct(Node: TOSWParserStruct);
begin
  Node.WriteAsString('Name', FName);
  Node.WriteAsBoolean('Enabled', FEnabled);
  Node.WriteAsSingle('MinX', FMinX);
  Node.WriteAsSingle('MinY', FMinY);
  Node.WriteAsSingle('MaxX', FMaxX);
  Node.WriteAsSingle('MaxY', FMaxY);
  Node.WriteAsBoolean('ScanObjects', FScanObjects);
  Node.WriteAsInteger('Interval', FInterval);
  Node.WriteAsSingle('DeltaTime', FDeltaTime);
  FStateMachine.ToParserStruct(Node.AddChild('StateMachine'));
  Node.WriteAsString('OnNotify', FNotifyStateName);
  Node.WriteAsString('OnProgress', GetOnProgress);
  Node.WriteAsString('ScanPlayerName', FScanPlayerName);
  Node.WriteAsString('ScanMode', AIRegionScanModeToString(FScanMode));
  Node.WriteAsString('OnInclude', FOnInclude);
  Node.WriteAsString('OnDeclude', FOnDeclude);
  Node.WriteAsBoolean('ExecuteAsFunc', FExecuteAsFunc);
  Node.WriteAsBoolean('UseCollision', FUseCollision);
  Node.WriteAsBoolean('UseScanPlayer', FUseScanPlayer);
  Node.WriteAsBoolean('UseInitialized', FUseInitialized);
  Node.WriteAsBoolean('UsePlayableObj', FUsePlayableObj);
  Node.WriteAsBoolean('UseVisible', FUseVisible);
end;
{ @end $767A54 }

{ @routine $767DBC TXAIRegion_SetOnInclude }
procedure TXAIRegion.SetOnInclude(const Oninclude: AnsiString);
begin
  FOnInclude := Oninclude;
  if FExecuteAsFunc then FIncludeFunction := PtrInt(DMScript.GetFunction(FOnInclude))
  else FIncludeFunction := 0;
end;
{ @end $767DBC }

{ @routine $767DF0 TXAIRegion_SetOnDeclude }
procedure TXAIRegion.SetOnDeclude(const Ondeclude: AnsiString);
begin
  FOnDeclude := Ondeclude;
  if FExecuteAsFunc then FDecludeFunction := PtrInt(DMScript.GetFunction(FOnDeclude))
  else FDecludeFunction := 0;
end;
{ @end $767DF0 }

{ @routine $767E24 TXAIRegion_SetMaxX }
procedure TXAIRegion.SetMaxX(Value: Single);
begin
  FMaxX := Value;
  SetRectangle(FMinX, FMinY, FMaxX, FMaxY);
end;
{ @end $767E24 }

{ @routine $767E44 TXAIRegion_SetMaxY }
procedure TXAIRegion.SetMaxY(Value: Single);
begin
  FMaxY := Value;
  SetRectangle(FMinX, FMinY, FMaxX, FMaxY);
end;
{ @end $767E44 }

{ @routine $767E64 TXAIRegion_SetMinX }
procedure TXAIRegion.SetMinX(Value: Single);
begin
  FMinX := Value;
  SetRectangle(FMinX, FMinY, FMaxX, FMaxY);
end;
{ @end $767E64 }

{ @routine $767E84 TXAIRegion_SetMinY }
procedure TXAIRegion.SetMinY(Value: Single);
begin
  FMinY := Value;
  SetRectangle(FMinX, FMinY, FMaxX, FMaxY);
end;
{ @end $767E84 }

{ @routine $767EA4 TXAIRegion_SetRectangle }
procedure TXAIRegion.SetRectangle(MinX, MinY, MaxX, MaxY: Single);
var
  Column, Row: Integer;
  SP: TXSpacePartition;
  Sector: TXSpaceSector;
begin
  SP := GetSpacePartition;
  if SP <> nil then
    for Column := FMinColumn to FMaxColumn do
      for Row := FMinRow to FMaxRow do
      begin
        Sector := SP.GetSpaceSectorByIndex(Column, Row);
        if Sector <> nil then
          Sector.SetNotifyCount(Sector.FInterestCount - 1);
      end;
  FMinX := MinX;
  FMinY := MinY;
  FMaxX := MaxX;
  FMaxY := MaxY;
  if (SP = nil) or (MinX > MaxX) or (MinY > MaxY) then
  begin
    FMinColumn := 1;
    FMinRow := 1;
    FMaxColumn := 0;
    FMaxRow := 0;
    Exit;
  end;
  FMinColumn := SP.PositionXToIndexSectorArray(MinX);
  FMinRow := SP.PositionYToIndexSectorArray(MinY);
  FMaxColumn := SP.PositionXToIndexSectorArray(MaxX);
  FMaxRow := SP.PositionYToIndexSectorArray(MaxY);
  for Column := FMinColumn to FMaxColumn do
    for Row := FMinRow to FMaxRow do
    begin
      Sector := SP.GetSpaceSectorByIndex(Column, Row);
      if Sector <> nil then
        Sector.SetNotifyCount(Sector.FInterestCount + 1);
    end;
  if not FScanObjects and FEnabled then
    DoScanObjects(False, True);
end;
{ @end $767EA4 }

{ @routine $767FDC TXAIRegion_ClearObjects }
procedure TXAIRegion.ClearObjects;
begin
  FObjects.Clear;
  ClearGroups;
end;
{ @end $767FDC }

{ @routine $767FF0 TXAIRegion_CountObjects }
function TXAIRegion.CountObjects: Integer;
begin
  Result := FObjects.Count;
end;
{ @end $767FF0 }

{ @routine $767FF8 TXAIRegion_AddObject }
function TXAIRegion.AddObject(GameObject: TXGameObject; CheckDuplicate: Boolean): Boolean;
begin
  Result := False;
  if (GameObject <> nil) and (not CheckDuplicate or (CheckDuplicate and (FObjects.IndexOf(GameObject) = -1))) then
  begin
    FObjects.Add(GameObject);
    if Assigned(TXGroup(GameObject.FGroup)) then
      Result := AddGroup(TXGroup(GameObject.FGroup));
    Result := Result or (FScanMode = airsmGameObjects);
  end;
end;
{ @end $767FF8 }

{ @routine $76805C TXAIRegion_DeleteObject }
function TXAIRegion.DeleteObject(Index: Integer): Boolean;
begin
  Result := False;
  if (Index >= 0) and (Index < FObjects.Count) then
  begin
    if Assigned(TXGroup(TXGameObject(FObjects.List^[Index]).FGroup)) then
      Result := DeleteGroup(TXGroup(TXGameObject(FObjects.List^[Index]).FGroup));
    FObjects.Delete(Index);
    Result := Result or (FScanMode = airsmGameObjects);
  end;
end;
{ @end $76805C }

function TXAIRegion.DeleteObject(GameObject: TXGameObject): Boolean;
begin
  if Assigned(GameObject) then Result := DeleteObject(FObjects.IndexOf(GameObject))
  else Result := False;
end;

{ @routine $7680B4 TXAIRegion_ClearGroups }
procedure TXAIRegion.ClearGroups;
begin
  FGroups.Clear;
  FGroupIndices.Clear;
end;
{ @end $7680B4 }

{ @routine $7680CC TXAIRegion_CountGroups }
function TXAIRegion.CountGroups: Integer;
begin
  Result := FGroups.Count;
end;
{ @end $7680CC }

{ @routine $7680D4 TXAIRegion_AddGroup }
function TXAIRegion.AddGroup(Group: TXGroup): Boolean;
var
  Index: Integer;
begin
  Result := False;
  if Group <> nil then
  begin
    Index := FGroups.IndexOf(Group);
    if Index = -1 then
    begin
      FGroups.Add(Group);
      FGroupIndices.Add(1);
      Result := FScanMode = airsmGroups;
    end
    else
      FGroupIndices.Put(Index, FGroupIndices.Get(Index) + 1);
  end;
end;
{ @end $7680D4 }

{ @routine $768134 TXAIRegion_DeleteGroup }
function TXAIRegion.DeleteGroup(Index: Integer): Boolean;
begin
  Result := False;
  if (Index >= 0) and (Index < FGroups.Count) then
  begin
    FGroupIndices.Put(Index, FGroupIndices.Get(Index) - 1);
    if FGroupIndices.Get(Index) <= 0 then
    begin
      Result := FScanMode = airsmGroups;
      FGroups.Delete(Index);
      FGroupIndices.Delete(Index);
    end;
  end;
end;
{ @end $768134 }

{ @routine $768194 TXAIRegion_DeleteGroupByObject }
function TXAIRegion.DeleteGroup(Group: TXGroup): Boolean; // @identity DeleteGroupByObject
begin
  if Group <> nil then
    Result := DeleteGroup(FGroups.IndexOf(Group))
  else
    Result := False;
end;
{ @end $768194 }

{ @routine $7681BC TXAIRegion_PrepareState }
procedure TXAIRegion.PrepareState(GameObject: TXGameObject);
begin
  if FScanMode = airsmGameObjects then
  begin
    {$IFDEF CPUX86_64}
    gIntRegister0 := ScriptObjToHandle(GameObject);
    FStateMachine.SetValue('Handle', IntToStr(gIntRegister0));
    {$ELSE}
    gIntRegister0 := PtrInt(GameObject);
    FStateMachine.SetValue('Handle', IntToStr(PtrInt(GameObject)));
    {$ENDIF}
  end
  else
  begin
    gIntRegister0 := GetScriptHandleByGroup(TXGroup(GameObject.FGroup));
    FStateMachine.SetValue('Handle', IntToStr(GetScriptHandleByGroup(TXGroup(GameObject.FGroup))));
  end;
  gStringRegister0 := FName;
  FStateMachine.SetValue('Name', FName);
end;
{ @end $7681BC }

{ @routine $7682C4 TXAIRegion_DoOnInclude }
procedure TXAIRegion.DoOnInclude(GameObject: TXGameObject);
var
  Arguments: array of Pointer;
begin
  if FOnInclude <> '' then
  begin
    if FExecuteAsFunc then
    begin
      if FIncludeFunction = 0 then
        FIncludeFunction := PtrInt(DMScript.GetFunction(FOnInclude));
      if FIncludeFunction <> 0 then
      begin
        SetLength(Arguments, 2);
        {$IFDEF CPUX86_64}
        Arguments[0] := Pointer(PtrInt(ScriptObjToHandle(Self)));
        Arguments[1] := Pointer(PtrInt(ScriptObjToHandle(GameObject)));
        {$ELSE}
        Arguments[0] := Self;
        Arguments[1] := GameObject;
        {$ENDIF}
        CallScriptProc(PtrInt(TDSFunction(FIncludeFunction).Address), Arguments);
      end;
    end
    else
    begin
      PrepareState(GameObject);
      FStateMachine.ExecuteState(FOnInclude);
    end;
  end;
end;
{ @end $7682C4 }

{ @routine $7683A4 TXAIRegion_DoOnDeclude }
procedure TXAIRegion.DoOnDeclude(GameObject: TXGameObject);
var
  Arguments: array of Pointer;
begin
  if FOnDeclude <> '' then
  begin
    if FExecuteAsFunc then
    begin
      if FDecludeFunction = 0 then
        FDecludeFunction := PtrInt(DMScript.GetFunction(FOnDeclude));
      if FDecludeFunction <> 0 then
      begin
        SetLength(Arguments, 2);
        {$IFDEF CPUX86_64}
        Arguments[0] := Pointer(PtrInt(ScriptObjToHandle(Self)));
        Arguments[1] := Pointer(PtrInt(ScriptObjToHandle(GameObject)));
        {$ELSE}
        Arguments[0] := Self;
        Arguments[1] := GameObject;
        {$ENDIF}
        CallScriptProc(PtrInt(TDSFunction(FDecludeFunction).Address), Arguments);
      end;
    end
    else
    begin
      PrepareState(GameObject);
      FStateMachine.ExecuteState(FOnDeclude);
    end;
  end;
end;
{ @end $7683A4 }

{ @routine $768460 TXAIRegion_DoOnNotify }
procedure TXAIRegion.DoOnNotify(GameObject: TXGameObject);
begin
  if FNotifyStateName <> '' then
    if FScanMode = airsmGameObjects then
      GameObject.ExecuteState(FNotifyStateName)
    else if GameObject.FGroup <> nil then
      TXGroup(GameObject.FGroup).ExecuteState(FNotifyStateName);
end;
{ @end $768460 }

{ @routine $768490 TXAIRegion_ExecInclude }
procedure TXAIRegion.ExecInclude(GameObject: TXGameObject);
begin
  TXAIRegions(Collection).FOwner.FCurrentRegion := Self;
  TXAIRegions(Collection).FOwner.FCurrentAIRegionIncludeEvent := True;
  DoOnInclude(GameObject);
  DoOnNotify(GameObject);
  TXAIRegions(Collection).FOwner.FCurrentRegion := nil;
end;
{ @end $768490 }

{ @routine $7684C4 TXAIRegion_ExecDeclude }
procedure TXAIRegion.ExecDeclude(GameObject: TXGameObject);
begin
  TXAIRegions(Collection).FOwner.FCurrentRegion := Self;
  TXAIRegions(Collection).FOwner.FCurrentAIRegionIncludeEvent := False;
  DoOnDeclude(GameObject);
  DoOnNotify(GameObject);
  TXAIRegions(Collection).FOwner.FCurrentRegion := nil;
end;
{ @end $7684C4 }

{ @routine $7684F8 TXAIRegion_IsCompatible }
function TXAIRegion.IsCompatible(Child: TXSpaceChild): Boolean;
begin
  if FUseInitialized and not TXGameObject(Child.FSceneObject).GetInitialized then
  begin
    Result := False;
    Exit;
  end;
  if FUsePlayableObj and not TXGameObject(Child.FSceneObject).GetPlayableObject then
    Result := False
  else if FUseVisible and not Child.FSceneObject.FVisible then
    Result := False
  else if FUseCollision and not Child.FCollisionEnabled then
    Result := False
  else if FUseScanPlayer and (GetScanPlayer <> nil) and
    (GetScanPlayer <> TXGameObject(Child.FSceneObject).FOwnerPlayer) then
    Result := False
  else
    Result := True;
end;
{ @end $7684F8 }

{ @routine $76857C TXAIRegion_DoUpdateObject }
procedure TXAIRegion.DoUpdateObject(GameObject: TXGameObject; Notify: Boolean);
var
  Child: TXSpaceChild;
  Index: Integer;
  Inside, Accepted: Boolean;
begin
  Child := TXSpaceChild(GameObject.FSpatialData);
  Accepted := IsCompatible(Child);
  Inside := IsPointInRect(Child.FCellMinX, Child.FCellMinY, FMinColumn, FMinRow, FMaxColumn, FMaxRow) or
    IsPointInRect(Child.FCellMaxX, Child.FCellMinY, FMinColumn, FMinRow, FMaxColumn, FMaxRow) or
    IsPointInRect(Child.FCellMaxX, Child.FCellMaxY, FMinColumn, FMinRow, FMaxColumn, FMaxRow) or
    IsPointInRect(Child.FCellMinX, Child.FCellMaxY, FMinColumn, FMinRow, FMaxColumn, FMaxRow);
  Index := FObjects.IndexOf(GameObject);
  if Index >= 0 then
  begin
    if (not Inside or not Accepted) and DeleteObject(Index) and Notify then
      ExecDeclude(GameObject);
  end
  else if Inside and Accepted and AddObject(GameObject, False) and Notify then
    ExecInclude(GameObject);
end;
{ @end $76857C }

{ @routine $76867C TXAIRegion_DoOnChange }
procedure TXAIRegion.DoOnChange(Child: TXSpaceChild; OldMinX, OldMinY, OldMaxX, OldMaxY: Integer);
var
  Index: Integer;
  WasInside, Inside: Boolean;
begin
  if FScanObjects or not FEnabled then Exit;
  WasInside := IsPointInRect(OldMinX, OldMinY, FMinColumn, FMinRow, FMaxColumn, FMaxRow) or
    IsPointInRect(OldMaxX, OldMinY, FMinColumn, FMinRow, FMaxColumn, FMaxRow) or
    IsPointInRect(OldMaxX, OldMaxY, FMinColumn, FMinRow, FMaxColumn, FMaxRow) or
    IsPointInRect(OldMinX, OldMaxY, FMinColumn, FMinRow, FMaxColumn, FMaxRow);
  Inside := IsPointInRect(Child.FCellMinX, Child.FCellMinY, FMinColumn, FMinRow, FMaxColumn, FMaxRow) or
    IsPointInRect(Child.FCellMaxX, Child.FCellMinY, FMinColumn, FMinRow, FMaxColumn, FMaxRow) or
    IsPointInRect(Child.FCellMaxX, Child.FCellMaxY, FMinColumn, FMinRow, FMaxColumn, FMaxRow) or
    IsPointInRect(Child.FCellMinX, Child.FCellMaxY, FMinColumn, FMinRow, FMaxColumn, FMaxRow);
  if WasInside = Inside then Exit;
  if Inside and not IsCompatible(Child) then Exit;
  Index := FObjects.IndexOf(Child.FSceneObject);
  if Index >= 0 then
  begin
    if not Inside and DeleteObject(Index) then
      ExecDeclude(TXGameObject(Child.FSceneObject));
  end
  else if Inside and AddObject(TXGameObject(Child.FSceneObject), False) then
    ExecInclude(TXGameObject(Child.FSceneObject));
end;
{ @end $76867C }

{ @routine $768824 TXAIRegion_DoScanObjects }
procedure TXAIRegion.DoScanObjects(Reset, Notify: Boolean);
var
  Inside: Boolean;
  SP: TXSpacePartition;
  Sector: TXSpaceSector;
  Column, Row, Index: Integer;
  GameObject: TXGameObject;
  Child: TXSpaceChild;
begin
  SP := GetSpacePartition;
  if (SP <> nil) and (FMinX <= FMaxX) and (FMinY <= FMaxY) then
  begin
    if Reset then
    begin
      if Notify then
        for Index := 0 to FObjects.Count - 1 do
          ExecDeclude(TXGameObject(FObjects.List^[Index]));
      ClearObjects;
    end
    else
      for Index := FObjects.Count - 1 downto 0 do
      begin
        GameObject := TXGameObject(FObjects.List^[Index]);
        Child := TXSpaceChild(GameObject.FSpatialData);
        if Child <> nil then
          Inside := IsPointInRect(Child.FCellMinX, Child.FCellMinY, FMinColumn, FMinRow, FMaxColumn, FMaxRow) or
            IsPointInRect(Child.FCellMaxX, Child.FCellMinY, FMinColumn, FMinRow, FMaxColumn, FMaxRow) or
            IsPointInRect(Child.FCellMaxX, Child.FCellMaxY, FMinColumn, FMinRow, FMaxColumn, FMaxRow) or
            IsPointInRect(Child.FCellMinX, Child.FCellMaxY, FMinColumn, FMinRow, FMaxColumn, FMaxRow)
        else
          Inside := False;
        if (not Inside or not IsCompatible(Child)) and DeleteObject(Index) and Notify then
          ExecDeclude(GameObject);
      end;
    for Row := FMinRow to FMaxRow do
      for Column := FMinColumn to FMaxColumn do
      begin
        Sector := SP.GetSpaceSectorByIndex(Column, Row);
        if Sector = nil then Continue;
        for Index := 0 to Sector.Count - 1 do
        begin
          Child := TXSpaceChild(Sector.List^[Index]);
          if (Child <> nil) and (Child.FSceneObject is TXGameObject) and IsCompatible(Child) and
            AddObject(TXGameObject(Child.FSceneObject), True) and Notify then
            ExecInclude(TXGameObject(Child.FSceneObject));
        end;
      end;
  end;
end;
{ @end $768824 }

{ @routine $768A3C TXAIRegion_DoProgress }
procedure TXAIRegion.DoProgress(const Times: TProgressTimes);
begin
  if FEnabled and (FInterval > 0) and (GetDateTimeManager <> nil) then
  begin
    FDeltaTime := FDeltaTime + Times.DeltaTime * 1000 * GetDateTimeManager.GetCurrentIntervalFactor / FInterval;
    if FDeltaTime > 1 then
    begin
      if FScanObjects then
      begin
        DoScanObjects(True, False);
        FStateMachine.Evaluate;
      end;
      FDeltaTime := 0;
    end;
  end;
end;
{ @end $768A3C }

{ @routine $768AB4 TXAIRegion_GetObjectExists }
function TXAIRegion.GetObjectExists(const playername: AnsiString): Boolean;
begin
  Result := GetObjectIndex(playername) <> -1;
end;
{ @end $768AB4 }

{ @routine $768ACC TXAIRegion_GetObjectExistsForPlayer }
function TXAIRegion.GetObjectExists(const playername, basename: AnsiString): Boolean; // @identity GetObjectExistsForPlayer
begin
  Result := GetObjectIndex(playername, basename) <> -1;
end;
{ @end $768ACC }

function TXAIRegion.GetObjectExists(Item: TObject): Boolean;
begin
  Result := GetObjectIndex(Item) <> -1;
end;

function TXAIRegion.GetObjectExists(UniqueID: Integer): Boolean;
begin
  Result := GetObjectIndex(UniqueID) <> -1;
end;

function TXAIRegion.GetObjectExists(Player: TXPlayer): Boolean;
begin
  Result := GetObjectIndex(Player) <> -1;
end;

{ @routine $768AE8 TXAIRegion_GetObjectIndexByName }
function TXAIRegion.GetObjectIndex(const PlayerName: AnsiString): Integer; // @identity GetObjectIndexByName
var
  PlayersObj: TXPlayers;
begin
  PlayersObj := GetPlayers;
  if (FObjects.Count > 0) and (PlayersObj <> nil) then
    Result := GetObjectIndex(PlayersObj.GetPlayerByName(PlayerName))
  else
    Result := -1;
end;
{ @end $768AE8 }

{ @routine $768B18 TXAIRegion_GetObjectIndex }
function TXAIRegion.GetObjectIndex(const playername, basename: AnsiString): Integer;
var
  Player: PtrInt;
  PlayersObj: TXPlayers;
  Index: Integer;
begin
  Result := -1;
  PlayersObj := GetPlayers;
  if (FObjects.Count > 0) and (PlayersObj <> nil) then
  begin
    Player := PtrInt(PlayersObj.GetPlayerByName(playername));
    if Player <> 0 then
      for Index := 0 to FObjects.Count - 1 do
        if (PtrInt(TXGameObject(FObjects.List^[Index]).FOwnerPlayer) = Player) and SameText(TXGameObject(FObjects.List^[Index]).GetBaseName, basename) then
        begin
          Result := Index;
          Break;
        end;
  end;
end;
{ @end $768B18 }

function TXAIRegion.GetObjectIndex(Item: TObject): Integer;
begin
  Result := FObjects.IndexOf(Item);
end;

function TXAIRegion.GetObjectIndex(UniqueID: Integer): Integer;
var
  Index: Integer;
begin
  Result := -1;
  for Index := 0 to FObjects.Count - 1 do
    if TXGameObject(FObjects.List^[Index]).FUniqueID = UniqueID then
    begin
      Result := Index;
      Break;
    end;
end;

{ @routine $768BD4 TXAIRegion_IndexOfObjectByPlayer }
function TXAIRegion.GetObjectIndex(Player: TXPlayer): Integer; // @identity IndexOfObjectByPlayer
var
  Index: Integer;
begin
  Result := -1;
  for Index := 0 to FObjects.Count - 1 do
    if TXGameObject(FObjects.List^[Index]).FOwnerPlayer = Player then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $768BD4 }

{ @routine $768C08 TXAIRegion_GetGroupExists }
function TXAIRegion.GetGroupExists(const playername: AnsiString): Boolean;
begin
  Result := GetGroupIndex(playername) <> -1;
end;
{ @end $768C08 }

{ @routine $768C20 TXAIRegion_GetGroupExistsForPlayer }
function TXAIRegion.GetGroupExists(const playername, groupname: AnsiString): Boolean; // @identity GetGroupExistsForPlayer
begin
  Result := GetGroupIndex(playername, groupname) <> -1;
end;
{ @end $768C20 }

function TXAIRegion.GetGroupExists(Player: TXPlayer): Boolean;
begin
  Result := GetGroupIndex(Player) <> -1;
end;

function TXAIRegion.GetGroupExists(Item: TXGroup): Boolean;
begin
  Result := GetGroupIndex(Item) <> -1;
end;

{ @routine $768C3C TXAIRegion_GetGroupIndexByName }
function TXAIRegion.GetGroupIndex(const PlayerName: AnsiString): Integer; // @identity GetGroupIndexByName
var
  PlayersObj: TXPlayers;
begin
  PlayersObj := GetPlayers;
  if (FGroups.Count > 0) and (PlayersObj <> nil) then
    Result := GetGroupIndex(PlayersObj.GetPlayerByName(PlayerName))
  else
    Result := -1;
end;
{ @end $768C3C }

{ @routine $768C6C TXAIRegion_GetGroupIndex }
function TXAIRegion.GetGroupIndex(const playername, groupname: AnsiString): Integer;
var
  Player: PtrInt;
  PlayersObj: TXPlayers;
  Index: Integer;
begin
  Result := -1;
  PlayersObj := GetPlayers;
  if (FGroups.Count > 0) and (PlayersObj <> nil) then
  begin
    Player := PtrInt(PlayersObj.GetPlayerByName(playername));
    if Player <> 0 then
      for Index := 0 to FGroups.Count - 1 do
        if (PtrInt(TXGroup(FGroups.List^[Index]).GetPlayer) = Player) and SameText(TXGroup(FGroups.List^[Index]).StoredGroupName, groupname) then
        begin
          Result := Index;
          Break;
        end;
  end;
end;
{ @end $768C6C }

{ @routine $768CEC TXAIRegion_IndexOfGroupByPlayer }
function TXAIRegion.GetGroupIndex(Player: TXPlayer): Integer; // @identity IndexOfGroupByPlayer
var
  Index: Integer;
begin
  Result := -1;
  for Index := 0 to FGroups.Count - 1 do
    if TXGroup(FGroups.List^[Index]).GetPlayer = Player then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $768CEC }

function TXAIRegion.GetGroupIndex(Item: TXGroup): Integer;
begin
  Result := FGroups.IndexOf(Item);
end;

procedure TXAIRegion.CorrectMinMax;
var
  Temp, MinX, MinY, MaxX, MaxY: Single;
  Changed: Boolean;
begin
  MinX := FMinX;
  MinY := FMinY;
  MaxX := FMaxX;
  MaxY := FMaxY;
  Changed := False;
  if MinX > MaxX then
  begin
    Temp := MinX;
    MinX := MaxX;
    MaxX := Temp;
    Changed := True;
  end;
  if MinY > MaxY then
  begin
    Temp := MinY;
    MinY := MaxY;
    MaxY := Temp;
    Changed := True;
  end;
  if Changed then SetRectangle(MinX, MinY, MaxX, MaxY);
end;

procedure TXAIRegions.SetItems(Index: Integer; Value: TXAIRegion);
begin
  if (Index >= 0) and (Index < Count) then inherited SetItem(Index, Value);
end;

{ @routine $768D30 TXAIRegions_GetItems }
function TXAIRegions.GetItems(Index: Integer): TXAIRegion;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXAIRegion(Items[Index])
  else
    Result := nil;
end;
{ @end $768D30 }

{ @routine $768D58 TXAIRegions_Create }
constructor TXAIRegions.Create;
begin
  inherited Create(TXAIRegion);
  FOwner := nil;
end;
{ @end $768D58 }

{ @routine $768D98 TXAIRegions_Destroy }
destructor TXAIRegions.Destroy;
begin
  inherited Destroy;
end;
{ @end $768D98 }

{ @routine $768DC0 TXAIRegions_Assign }
procedure TXAIRegions.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXAIRegions then FOwner := TXAIRegions(Source).FOwner;
end;
{ @end $768DC0 }

{ @routine $768DEC TXAIRegions_Add }
function TXAIRegions.Add: TXAIRegion;
begin
  Result := inherited Add as TXAIRegion;
end;
{ @end $768DEC }

{ @routine $768E04 TXAIRegions_FindName }
function TXAIRegions.FindName(const Name: AnsiString): TXAIRegion;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetItems(I).FName, Name) then
    begin
      Result := GetItems(I);
      Break;
    end;
end;
{ @end $768E04 }

{ @routine $768E58 TXAIRegions_ResetFunctionAddress }
procedure TXAIRegions.ResetFunctionAddress;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
  begin
    GetItems(I).FIncludeFunction := 0;
    GetItems(I).FDecludeFunction := 0;
  end;
end;
{ @end $768E58 }

{ @routine $768E94 TXAIRegions_SaveToStream }
procedure TXAIRegions.SaveToStream(Stream: TStream; Version: Integer);
var
  I, N: Integer;
begin
  if Assigned(Stream) then
  begin
    N := Count;
    Stream.Write(N, SizeOf(N));
    for I := 0 to N - 1 do
      GetItems(I).SaveToStream(Stream, Version);
  end;
end;
{ @end $768E94 }

{ @routine $768EF4 TXAIRegions_LoadFromStream }
procedure TXAIRegions.LoadFromStream(Stream: TStream; Version: Integer);
var
  I, N: Integer;
  Region: TXAIRegion;
begin
  if Assigned(Stream) then
  begin
    Clear;
    Stream.Read(N, SizeOf(N));
    for I := 0 to N - 1 do
    begin
      Region := Add;
      Region.LoadFromStream(Stream, Version);
    end;
  end;
end;
{ @end $768EF4 }

{ @routine $768F48 TXAIRegions_FromParserStruct }
procedure TXAIRegions.FromParserStruct(Node: TOSWParserStruct);
var
  Index: Integer;
  Container: TOSWParserStruct;
  Region: TXAIRegion;
  Child: TOSWParserStruct;
begin
  Clear;
  Container := Node.GetChild('AIRegions');
  if Container <> nil then
    for Index := 0 to Container.GetCount - 1 do
    begin
      Child := Container.GetChildByIndex(Index);
      Region := Add;
      Region.FromParserStruct(Child);
    end;
end;
{ @end $768F48 }

{ @routine $768FB8 TXAIRegions_ToParserStruct }
procedure TXAIRegions.ToParserStruct(Node: TOSWParserStruct);
var
  Index: Integer;
  Container, Child: TOSWParserStruct;
begin
  if Node <> nil then
  begin
    Container := Node.AddChild('AIRegions');
    for Index := 0 to Count - 1 do
    begin
      Child := Container.AddChild('*');
      GetItems(Index).ToParserStruct(Child);
    end;
  end;
end;
{ @end $768FB8 }

{ @routine $76902C TXAIRegionManager_SetCadencer }
procedure TXAIRegionManager.SetCadencer(Value: TOSWCadencer);
begin
  if Value <> FCadencer then
  begin
    if FCadencer <> nil then
      FCadencer.Unsubscribe(Self);
    FCadencer := Value;
    if FCadencer <> nil then
      FCadencer.Subscribe(Self);
  end;
end;
{ @end $76902C }

{ @routine $769058 TXAIRegionManager_Create }
constructor TXAIRegionManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEnabled := True;
  FRegions := TXAIRegions.Create;
  FRegions.FOwner := Self;
  FCadencer := nil;
  FPlayers := nil;
  FPartition := nil;
end;
{ @end $769058 }

{ @routine $7690C0 TXAIRegionManager_Destroy }
destructor TXAIRegionManager.Destroy;
begin
  FRegions.Destroy;
  inherited Destroy;
end;
{ @end $7690C0 }

{ @routine $7690F0 TXAIRegionManager_DoProgress }
procedure TXAIRegionManager.DoProgress(const Times: TProgressTimes);
var
  Index: Integer;
begin
  if FEnabled then
    for Index := FRegions.Count - 1 downto 0 do
      FRegions.GetItems(Index).DoProgress(Times);
end;
{ @end $7690F0 }

{ @routine $769128 TXAIRegionManager_SaveToStream }
procedure TXAIRegionManager.SaveToStream(Stream: TStream; Version: Integer);
begin
  if Stream <> nil then
  begin
    Stream.Write(FEnabled, SizeOf(FEnabled));
    FRegions.SaveToStream(Stream, Version);
  end;
end;
{ @end $769128 }

{ @routine $769158 TXAIRegionManager_LoadFromStream }
procedure TXAIRegionManager.LoadFromStream(Stream: TStream; Version: Integer);
begin
  if Stream <> nil then
  begin
    Stream.Read(FEnabled, SizeOf(FEnabled));
    FRegions.LoadFromStream(Stream, Version);
  end;
end;
{ @end $769158 }

{ @routine $769188 TXAIRegionManager_SaveToTextFile }
procedure TXAIRegionManager.SaveToTextFile(const filename: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if filename <> '' then
  begin
    Parser := TOSWParserEx.Create;
    ToParserStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(filename);
    Parser.Destroy;
  end;
end;
{ @end $769188 }

{ @routine $7691D0 TXAIRegionManager_LoadFromTextFile }
procedure TXAIRegionManager.LoadFromTextFile(const filename: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileStreamExists(filename) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(filename);
    if Parser.GetSection(0) <> nil then
      FromParserStruct(Parser.GetSection(0));
    Parser.Destroy;
  end;
end;
{ @end $7691D0 }

{ @routine $769228 TXAIRegionManager_FromParserStruct }
procedure TXAIRegionManager.FromParserStruct(Parser: TOSWParserStruct);
var
  Child: TOSWParserStruct;
begin
  Child := Parser.GetChild('AIRegionManager');
  if Child <> nil then
  begin
    FEnabled := Child.ReadAsBoolean('Enabled', False);
    FRegions.FromParserStruct(Child);
  end;
end;
{ @end $769228 }

{ @routine $769284 TXAIRegionManager_ToParserStruct }
procedure TXAIRegionManager.ToParserStruct(Parser: TOSWParserStruct);
var
  Child: TOSWParserStruct;
begin
  Child := Parser.AddChild('AIRegionManager');
  Child.WriteAsBoolean('Enabled', FEnabled);
  FRegions.ToParserStruct(Child);
end;
{ @end $769284 }

{ @routine $7692DC TXAIRegionManager_SetSpacePartition }
procedure TXAIRegionManager.SetSpacePartition(Value: TXSpacePartition);
begin
  FPartition := Value;
  if FPartition <> nil then
    FPartition.FOnSectorsChanged := DoOnChange;
end;
{ @end $7692DC }

{ @routine $7692F8 TXAIRegionManager_DoOnChange }
procedure TXAIRegionManager.DoOnChange(Child: TXSpaceChild; OldMinX, OldMinY, OldMaxX, OldMaxY: Integer);
var
  Index: Integer;
begin
  if FEnabled and (Child.FSceneObject is TXGameObject) then
    for Index := FRegions.Count - 1 downto 0 do
      FRegions.GetItems(Index).DoOnChange(Child, OldMinX, OldMinY, OldMaxX, OldMaxY);
end;
{ @end $7692F8 }

{ @routine $76935C TXAIRegionManager_DoGameObjectDelete }
procedure TXAIRegionManager.DoGameObjectDelete(GameObject: TXGameObject);
var
  Index: Integer;
  Region: TXAIRegion;
begin
  if GameObject <> nil then
    for Index := FRegions.Count - 1 downto 0 do
    begin
      Region := FRegions.GetItems(Index);
      if Region.DeleteGroup(TXGroup(GameObject.FGroup)) then
        Region.ExecDeclude(GameObject);
    end;
end;
{ @end $76935C }

{ @routine $7693AC TXAIRegionManager_DoUpdateObject }
procedure TXAIRegionManager.DoUpdateObject(GameObject: TXGameObject; Notify: Boolean);
var
  Index: Integer;
begin
  if GameObject <> nil then
    for Index := FRegions.Count - 1 downto 0 do
      FRegions.GetItems(Index).DoUpdateObject(GameObject, Notify);
end;
{ @end $7693AC }

{ @routine $7693E8 TXAIRegionManager_DoScanObjects }
procedure TXAIRegionManager.DoScanObjects;
var
  Index: Integer;
begin
  for Index := FRegions.Count - 1 downto 0 do
    if not FRegions.GetItems(Index).FScanObjects and FRegions.GetItems(Index).FEnabled then
      FRegions.GetItems(Index).DoScanObjects(False, True);
end;
{ @end $7693E8 }

// @unit-initialization $769480
// @unit-finalization $769438
initialization
end.
