unit XScenario;

interface

uses Classes, OSWPersistentClasses, XStateMachine, OSWSerializer, OSWGeometry, OSWMisc, XDateTimeManager, XCamera, XCameraTrack, XGroup, XTypes;

type
  TXScenario = class;
  TXScenarioList = class;
  TXAction = class;
  TXActionClass = class of TXAction;

  TXAction = class(TObject) // @size $18
  public
    FCanPlayImmediately: Boolean; // @offset $04
    FDeltaTime: Double; // @offset $08
    FOwner: TXScenario; // @offset $10
    FScenarioStateName: AnsiString; // @offset $14
    constructor Create(AOwner: TXScenario); virtual; // @addr $7A2934 @slot $00
    procedure Assign(Source: TXAction); virtual; // @addr $7A29A0 @slot $04
    procedure SaveToBinStream(Stream: TStream); virtual; // @addr $7A2734 @slot $08
    procedure LoadFromBinStream(Stream: TStream); virtual; // @addr $7A276C @slot $0C
    procedure FromParserStruct(Node: TOSWParserStruct); virtual; // @addr $7A27E0 @slot $10
    procedure ToParserStruct(Node: TOSWParserStruct); virtual; // @addr $7A28AC @slot $14
    procedure DoPlay; virtual; // @addr $7A29C4 @slot $18
    function GetStateMachine: TXStateMachine; // @addr $7A270C
    procedure SetDeltaTime(Value: Double); // @addr $7A2720
    destructor Destroy; override; // @addr $7A2978
    function GetProject: TObject; // @addr $7A26F8
    function GetPlayers: TObject; // @addr $7A26E4
    function GetScenarioList: TXScenarioList; // @unbound
    procedure SetScenario(Value: TXScenario); // @unbound
  published
    property DeltaTime: Double read FDeltaTime write SetDeltaTime;
    property Scenario: TXScenario read FOwner write SetScenario;
    property ScenarioStateName: AnsiString read FScenarioStateName write FScenarioStateName;
    property Players: TObject read GetPlayers;
    property Project: TObject read GetProject;
    property ScenarioList: TXScenarioList read GetScenarioList;
    property StateMachine: TXStateMachine read GetStateMachine;
    property CanPlayImmediately: Boolean read FCanPlayImmediately write FCanPlayImmediately;
  end;

  TXActionCamera = class(TXAction) // @size $1C
  public
    FCameraName: AnsiString; // @offset $18
    procedure Assign(Source: TXAction); override; // @addr $7A2D58 @slot $04
    procedure SaveToBinStream(Stream: TStream); override; // @addr $7A2C28 @slot $08
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $7A2C48 @slot $0C
    procedure FromParserStruct(Node: TOSWParserStruct); override; // @addr $7A2CA8 @slot $10
    procedure ToParserStruct(Node: TOSWParserStruct); override; // @addr $7A2D20 @slot $14
    function GetCameraList: TXCameraList; // @addr $7A2C08
    procedure DoPlay; override; // @addr $7A2D88 @slot $18
  published
    property CameraList: TXCameraList read GetCameraList;
    property CameraName: AnsiString read FCameraName write FCameraName;
  end;

  TXActionCameraTrack = class(TXAction) // @size $1C
  public
    FCameraTrackName: AnsiString; // @offset $18
    procedure Assign(Source: TXAction); override; // @addr $7A2B78 @slot $04
    procedure SaveToBinStream(Stream: TStream); override; // @addr $7A2A40 @slot $08
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $7A2A60 @slot $0C
    procedure FromParserStruct(Node: TOSWParserStruct); override; // @addr $7A2AC0 @slot $10
    procedure ToParserStruct(Node: TOSWParserStruct); override; // @addr $7A2B3C @slot $14
    function GetCameraTrackList: TXCameraTrackList; // @addr $7A29FC
    function GetCameraTrack: TXCameraTrack; // @addr $7A2A1C
    procedure DoPlay; override; // @addr $7A2BA8 @slot $18
  published
    property CameraTrackName: AnsiString read FCameraTrackName write FCameraTrackName;
    property CameraTrackList: TXCameraTrackList read GetCameraTrackList;
    property CameraTrack: TXCameraTrack read GetCameraTrack;
  end;

  TXActionGroup = class(TXAction) // @size $98
  public
    FGroupName: AnsiString; // @offset $18
    FPlayerName: AnsiString; // @offset $1C
    FSMStateName: AnsiString; // @offset $20
    FSMVariables: TStringList; // @offset $24
    FGREnabled: Boolean; // @offset $28
    FGRStateTargetObjectPlayerName: AnsiString; // @offset $2C
    FGRStateTargetObjectGroupName: AnsiString; // @offset $30
    FGRStateTargetObjectCustomName: AnsiString; // @offset $34
    FGRStateTargetPosition: TOSWCoordinates; // @offset $38
    FGRStateTargetAngle: Single; // @offset $3C
    FGRMinX: Single; // @offset $40
    FGRMinY: Single; // @offset $44
    FGROffsetX: Single; // @offset $48
    FGROffsetY: Single; // @offset $4C
    FGRRandomOffset: Boolean; // @offset $50
    FGRAngle: Single; // @offset $54
    FGRPermitWidthReflection: Boolean; // @offset $58
    FGRPermitHeightReflection: Boolean; // @offset $59
    FGRMakeCollectingPoints: Boolean; // @offset $5A
    FGRSmoothPointsEnd: Boolean; // @offset $5B
    FGRSmoothPointsStart: Boolean; // @offset $5C
    FGRUseArrowAngle: Boolean; // @offset $5D
    FGRStretchFactor: Single; // @offset $60
    FGOGGridCols: Integer; // @offset $64
    FGOGNeedDefragmentation: Boolean; // @offset $68
    FGOGGridFormat: TXGridFormat; // @offset $69
    FGOGMinCols: Integer; // @offset $6C
    FGOGMaxCols: Integer; // @offset $70
    FGRStretchBrushCols: Integer; // @offset $74
    FGRStretchBrushTrgPos: TAffineVector; // @offset $78
    FGRStretchBrushTrgAngle: Single; // @offset $84
    FGRStretchBrushHDir: TAffineVector; // @offset $88
    FGRStretchBrushTag: Integer; // @offset $94
    constructor Create(AOwner: TXScenario); override; // @addr $7A4114 @slot $00
    destructor Destroy; override; // @addr $7A416C
    procedure Assign(Source: TXAction); override; // @addr $7A3FBC @slot $04
    procedure SaveToBinStream(Stream: TStream); override; // @addr $7A2E80 @slot $08
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $7A30F8 @slot $0C
    procedure FromParserStruct(Node: TOSWParserStruct); override; // @addr $7A33B4 @slot $10
    procedure ToParserStruct(Node: TOSWParserStruct); override; // @addr $7A3A48 @slot $14
    function GetPlayer: TObject; // @addr $7A2DF0
    function GetGroup: TXGroup; // @addr $7A2DD0
    function GetStateTargetObject: TObject; // @addr $7A2E14
    procedure DoPlay; override; // @addr $7A41A4 @slot $18
    procedure DoRecord(Group: TXGroup); // @addr $7A430C
    procedure SetSMVariables(Value: TStringList); // @unbound
    procedure SetGRStateTargetPosition(Value: TOSWCoordinates); // @unbound
  published
    property GroupName: AnsiString read FGroupName write FGroupName;
    property PlayerName: AnsiString read FPlayerName write FPlayerName;
    property SMStateName: AnsiString read FSMStateName write FSMStateName;
    property SMVariables: TStringList read FSMVariables write SetSMVariables;
    property GREnabled: Boolean read FGREnabled write FGREnabled;
    property GRStateTargetObjectPlayerName: AnsiString read FGRStateTargetObjectPlayerName write FGRStateTargetObjectPlayerName;
    property GRStateTargetObjectGroupName: AnsiString read FGRStateTargetObjectGroupName write FGRStateTargetObjectGroupName;
    property GRStateTargetObjectCustomName: AnsiString read FGRStateTargetObjectCustomName write FGRStateTargetObjectCustomName;
    property GRStateTargetPosition: TOSWCoordinates read FGRStateTargetPosition write SetGRStateTargetPosition;
    property GRMinX: Single read FGRMinX write FGRMinX;
    property GRMinY: Single read FGRMinY write FGRMinY;
    property GROffsetX: Single read FGROffsetX write FGROffsetX;
    property GROffsetY: Single read FGROffsetY write FGROffsetY;
    property GRRandomOffset: Boolean read FGRRandomOffset write FGRRandomOffset;
    property GRAngle: Single read FGRAngle write FGRAngle;
    property GRPermitWidthReflection: Boolean read FGRPermitWidthReflection write FGRPermitWidthReflection;
    property GRPermitHeightReflection: Boolean read FGRPermitHeightReflection write FGRPermitHeightReflection;
    property GRSmoothPointsEnd: Boolean read FGRSmoothPointsEnd write FGRSmoothPointsEnd;
    property GRSmoothPointsStart: Boolean read FGRSmoothPointsStart write FGRSmoothPointsStart;
    property GRUseArrowAngle: Boolean read FGRUseArrowAngle write FGRUseArrowAngle;
    property GOGNeedDefragmentation: Boolean read FGOGNeedDefragmentation write FGOGNeedDefragmentation;
    property GOGGridFormat: TXGridFormat read FGOGGridFormat write FGOGGridFormat;
    property GOGMinCols: Integer read FGOGMinCols write FGOGMinCols;
    property GOGMaxCols: Integer read FGOGMaxCols write FGOGMaxCols;
    property GOGGridCols: Integer read FGOGGridCols write FGOGGridCols;
    property GRStateTargetAngle: Single read FGRStateTargetAngle write FGRStateTargetAngle;
    property GRMakeCollectingPoints: Boolean read FGRMakeCollectingPoints write FGRMakeCollectingPoints;
    property GRStretchFactor: Single read FGRStretchFactor write FGRStretchFactor;
    property Group: TXGroup read GetGroup;
    property Player: TObject read GetPlayer;
    property StateTargetObject: TObject read GetStateTargetObject;
    property GRStretchBrushCols: Integer read FGRStretchBrushCols write FGRStretchBrushCols;
    property GRStretchBrushTrgAngle: Single read FGRStretchBrushTrgAngle write FGRStretchBrushTrgAngle;
    property GRStretchBrushTag: Integer read FGRStretchBrushTag write FGRStretchBrushTag;
  end;

  TXScenarioProgressMode = (spmNone, spmRecording, spmPlaying); // @size $01

  TXScenario = class(TObject) // @size $28
  public
    FActions: TPersistentObjectList; // @offset $04
    FOwner: TXScenarioList; // @offset $08
    FName: AnsiString; // @offset $0C
    FRecording: Boolean; // @offset $10
    FElapsed: Double; // @offset $18
    FMode: TXScenarioProgressMode; // @offset $20
    FCurrentAction: Integer; // @offset $24
    constructor Create(AOwner: TXScenarioList); // @addr $7A48D0
    procedure SaveToBinStream(Stream: TStream); // @addr $7A45E8
    procedure LoadFromBinStream(Stream: TStream; Append: Boolean); // @addr $7A46F4
    function AddAction(ActionClass: TXActionClass): TXAction; // @addr $7A4AEC
    function CountActions: Integer; // @addr $7A4B0C
    procedure ClearActions; // @addr $7A4B14
    function GetAction(Index: Integer): TXAction; // @addr $7A45D4
    function GetPlayingAction: TXAction; // @addr $7A4598
    function GetStateMachine: TXStateMachine; // @addr $7A4588
    function GetPlayers: TObject; // @addr $7A4564
    procedure EndRecordingAction; // @addr $7A4A6C
    procedure BeginPlayingScenario; // @addr $7A4A74
    procedure EndPlayingScenario; // @addr $7A4A88
    procedure PlayScenarioImmediately; // @addr $7A4A90
    destructor Destroy; override; // @addr $7A4930
    function GetProject: TObject; // @addr $7A4574
    function GetDateTimeManager: TXDateTimeManager; // @addr $7A45C0
    procedure DoProgress(const Times: TProgressTimes); // @addr $7A4964
    procedure BeginRecordingActionGroup(Value: TXGroup); // @addr $7A4A00
    procedure SetScenarioProgressMode(Value: TXScenarioProgressMode); // @unbound
    procedure SetPlayingActionIndex(Index: Integer); // @unbound
    function GetPlayingPercent: Integer; // @unbound
    procedure SetAction(Index: Integer; Action: TXAction); // @unbound
    procedure ToParserStruct(Node: TOSWParserStruct); // @unbound
    procedure FromParserStruct(Node: TOSWParserStruct; Append: Boolean); // @unbound
    procedure BeginRecordingScenario; // @unbound
    procedure ContinueRecordingScenario; // @unbound
    procedure EndRecordingScenario; // @unbound
    procedure ContinuePlayingScenario; // @unbound
    procedure DeleteAction(Index: Integer); // @unbound
    function InsertAction(Index: Integer; ActionClass: TXActionClass): TXAction; // @unbound
    function RemoveAction(Action: TXAction): Integer; // @unbound
    function IndexOf(Action: TXAction): Integer; // @unbound
    procedure DoOffsetDeltaTime(Offset: Double); overload; // @unbound
    procedure DoOffsetDeltaTime(Offset: Double; First, Last: Integer); overload; // @unbound
    procedure AddScenario(Scenario: TXScenario; Offset: Double); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString; Append: Boolean); // @unbound
    procedure SaveToTextFile(const FileName: AnsiString); // @unbound
    procedure LoadFromTextFile(const FileName: AnsiString; Append: Boolean); // @unbound
  published
    property ScenarioList: TXScenarioList read FOwner write FOwner;
    property ScenarioName: AnsiString read FName write FName;
    property RecordingAction: Boolean read FRecording;
    property DeltaTime: Double read FElapsed;
    property ScenarioProgressMode: TXScenarioProgressMode read FMode write SetScenarioProgressMode;
    property Players: TObject read GetPlayers;
    property Project: TObject read GetProject;
    property StateMachine: TXStateMachine read GetStateMachine;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
    property PlayingActionIndex: Integer read FCurrentAction write SetPlayingActionIndex;
    property PlayingAction: TXAction read GetPlayingAction;
    property PlayingPercent: Integer read GetPlayingPercent;
  end;

  TXScenarioList = class(TObject) // @size $28
  public
    FItems: TPersistentObjectList; // @offset $04
    FOwner: TObject; // @offset $08
    FStateMachine: TXStateMachine; // @offset $0C
    FCurrentIndex: Integer; // @offset $10
    FOnAction: TNotifyEvent; // @offset $18
    FOnRecord: TNotifyEvent; // @offset $20
    function GetScenario(Index: Integer): TXScenario; // @addr $7A4C3C
    function AddScenario: TXScenario; // @addr $7A4E64
    function CountScenarios: Integer; // @addr $7A4E88
    procedure ClearScenarios; // @addr $7A4E90
    function GetCurrentScenarioName: AnsiString; // @addr $7A4BD0
    procedure SetCurrentScenarioName(const Name: AnsiString); // @addr $7A4C00
    function GetCurrentScenario: TXScenario; // @addr $7A4B94
    procedure BeforeCurrentScenarioChange; // @addr $7A4B50
    function IndexOf(const Name: AnsiString): Integer; overload; // @addr $7A4EA8
    procedure SaveToBinStream(Stream: TStream); // @addr $7A4C50
    procedure LoadFromBinStream(Stream: TStream; Append: Boolean); // @addr $7A4D04
    constructor Create(AOwner: TObject); // @addr $7A4DAC
    destructor Destroy; override; // @addr $7A4E04
    procedure SetCurrentScenarioIndex(Value: Integer); // @addr $7A4BBC
    function GetCurrentScenarioProgressMode: TXScenarioProgressMode; // @addr $7A4C1C
    function GetProject: TObject; // @addr $7A4B20
    function GetDateTimeManager: TXDateTimeManager; // @addr $7A4B30
    procedure DoProgress(const Times: TProgressTimes); // @addr $7A4E40
    procedure SetCurrentScenario(Value: TXScenario); // @unbound
    function GetCurrentScenarioIndex: Integer; // @unbound
    procedure SetCurrentScenarioProgressMode(Value: TXScenarioProgressMode); // @unbound
    procedure SetScenario(Index: Integer; Scenario: TXScenario); // @unbound
    procedure SetScenarioByName(Name: AnsiString; Scenario: TXScenario); // @unbound
    function GetScenarioByName(Name: AnsiString): TXScenario; // @unbound
    procedure FromParserStruct(Node: TOSWParserStruct; Append: Boolean); // @unbound
    procedure ToParserStruct(Node: TOSWParserStruct); // @unbound
    procedure SetStateMachine(Value: TXStateMachine); // @unbound
    procedure DeleteScenario(Index: Integer); // @unbound
    function InsertScenario(Index: Integer): TXScenario; // @unbound
    function RemoveScenario(Scenario: TXScenario): Integer; // @unbound
    function IndexOf(Scenario: TXScenario): Integer; overload; // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString; Append: Boolean); // @unbound
    procedure SaveToTextFile(const FileName: AnsiString); // @unbound
    procedure LoadFromTextFile(const FileName: AnsiString; Append: Boolean); // @unbound
  published
    property StateMachine: TXStateMachine read FStateMachine write SetStateMachine;
    property Players: TObject read FOwner;
    property Project: TObject read GetProject;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
    property CurrentScenario: TXScenario read GetCurrentScenario write SetCurrentScenario;
    property CurrentScenarioIndex: Integer read GetCurrentScenarioIndex write SetCurrentScenarioIndex;
    property CurrentScenarioName: AnsiString read GetCurrentScenarioName write SetCurrentScenarioName;
    property CurrentScenarioProgressMode: TXScenarioProgressMode read GetCurrentScenarioProgressMode write SetCurrentScenarioProgressMode;
    property OnCurrentScenarioPlayingActionEvent: TNotifyEvent read FOnAction write FOnAction;
    property OnCurrentScenarioRecordingActionEvent: TNotifyEvent read FOnRecord write FOnRecord;
  end;

function CompareActions(First, Second: TObject): Integer; // @unbound

implementation

uses OSWApplicationFileIO, XMisc, SysUtils, XPlayer, XProject, XGameObject, XGameObjectsGrid;


function CompareActions(First, Second: TObject): Integer;
begin
  Result := System.Round((TXAction(First).FDeltaTime - TXAction(Second).FDeltaTime) * 1000);
end;

{ @routine $7A26E4 TXAction_GetPlayers }
function TXAction.GetPlayers: TObject;
begin
  if Assigned(FOwner) then Result := FOwner.GetPlayers else Result := nil;
end;
{ @end $7A26E4 }

{ @routine $7A26F8 TXAction_GetProject }
function TXAction.GetProject: TObject;
begin
  if Assigned(FOwner) then Result := FOwner.GetProject else Result := nil;
end;
{ @end $7A26F8 }

function TXAction.GetScenarioList: TXScenarioList;
begin
  if FOwner <> nil then Result := FOwner.FOwner else Result := nil;
end;

{ @routine $7A270C TXAction_GetStateMachine }
function TXAction.GetStateMachine: TXStateMachine;
begin
  if Assigned(FOwner) then Result := FOwner.GetStateMachine else Result := nil;
end;
{ @end $7A270C }

{ @routine $7A2720 TXAction_SetDeltaTime }
procedure TXAction.SetDeltaTime(Value: Double);
begin
  FDeltaTime := Value;
end;
{ @end $7A2720 }

procedure TXAction.SetScenario(Value: TXScenario);
begin
  FOwner := Value;
end;

{ @routine $7A2734 TXAction_SaveToBinStream }
procedure TXAction.SaveToBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    Stream.Write(FDeltaTime, SizeOf(FDeltaTime));
    SaveStrStream(Stream, FScenarioStateName);
    Stream.Write(FCanPlayImmediately, SizeOf(FCanPlayImmediately));
  end;
end;
{ @end $7A2734 }

{ @routine $7A276C TXAction_LoadFromBinStream }
procedure TXAction.LoadFromBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    Stream.Read(FDeltaTime, SizeOf(FDeltaTime));
    FScenarioStateName := LoadStrStream(Stream);
    Stream.Read(FCanPlayImmediately, SizeOf(FCanPlayImmediately));
  end;
end;
{ @end $7A276C }

{ @routine $7A27E0 TXAction_FromParserStruct }
procedure TXAction.FromParserStruct(Node: TOSWParserStruct);
begin
  FDeltaTime := Node.ReadAsDouble('DeltaTime', 0);
  FScenarioStateName := Node.ReadAsString('ScenarioStateName', '');
  FCanPlayImmediately := Node.ReadAsBoolean('CanPlayImmediately', False);
end;
{ @end $7A27E0 }

{ @routine $7A28AC TXAction_ToParserStruct }
procedure TXAction.ToParserStruct(Node: TOSWParserStruct);
begin
  Node.WriteAsDouble('DeltaTime', FDeltaTime);
  Node.WriteAsString('ScenarioStateName', FScenarioStateName);
  Node.ReadAsBoolean('CanPlayImmediately', FCanPlayImmediately);
end;
{ @end $7A28AC }

{ @routine $7A2934 TXAction_Create }
constructor TXAction.Create(AOwner: TXScenario);
begin
  FDeltaTime := 0;
  FOwner := AOwner;
  FScenarioStateName := '';
  FCanPlayImmediately := True;
end;
{ @end $7A2934 }

{ @routine $7A2978 TXAction_Destroy }
destructor TXAction.Destroy;
begin
  inherited Destroy;
end;
{ @end $7A2978 }

{ @routine $7A29A0 TXAction_Assign }
procedure TXAction.Assign(Source: TXAction);
begin
  if Assigned(Source) then
  begin
    FDeltaTime := Source.FDeltaTime;
    FScenarioStateName := Source.FScenarioStateName;
  end;
end;
{ @end $7A29A0 }

{ @routine $7A29C4 TXAction_DoPlay }
procedure TXAction.DoPlay;
begin
  if (GetStateMachine <> nil) and (Length(FScenarioStateName) > 0) then
  begin
    Pointer(GetStateMachine.FTagObjectByStateMachine) := Self;
    GetStateMachine.ExecuteState(FScenarioStateName);
  end;
end;
{ @end $7A29C4 }

{ @routine $7A29FC TXActionCameraTrack_GetCameraTrackList }
function TXActionCameraTrack.GetCameraTrackList: TXCameraTrackList;
begin
  if GetProject <> nil then Result := TXProject(Pointer(TXProject)).GetCameraTrackList
  else Result := nil;
end;
{ @end $7A29FC }

{ @routine $7A2A1C TXActionCameraTrack_GetCameraTrack }
function TXActionCameraTrack.GetCameraTrack: TXCameraTrack;
begin
  if GetCameraTrackList <> nil then Result := GetCameraTrackList.Get(FCameraTrackName) else Result := nil;
end;
{ @end $7A2A1C }

{ @routine $7A2A40 TXActionCameraTrack_SaveToBinStream }
procedure TXActionCameraTrack.SaveToBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    inherited SaveToBinStream(Stream);
    SaveStrStream(Stream, FCameraTrackName);
  end;
end;
{ @end $7A2A40 }

{ @routine $7A2A60 TXActionCameraTrack_LoadFromBinStream }
procedure TXActionCameraTrack.LoadFromBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    inherited LoadFromBinStream(Stream);
    FCameraTrackName := LoadStrStream(Stream);
  end;
end;
{ @end $7A2A60 }

{ @routine $7A2AC0 TXActionCameraTrack_FromParserStruct }
procedure TXActionCameraTrack.FromParserStruct(Node: TOSWParserStruct);
begin
  inherited FromParserStruct(Node);
  FCameraTrackName := Node.ReadAsString('CameraTrackName', '');
end;
{ @end $7A2AC0 }

{ @routine $7A2B3C TXActionCameraTrack_ToParserStruct }
procedure TXActionCameraTrack.ToParserStruct(Node: TOSWParserStruct);
begin
  inherited ToParserStruct(Node);
  Node.WriteAsString('CameraTrackName', FCameraTrackName);
end;
{ @end $7A2B3C }

{ @routine $7A2B78 TXActionCameraTrack_Assign }
procedure TXActionCameraTrack.Assign(Source: TXAction);
begin
  inherited Assign(Source);
  if Source is TXActionCameraTrack then FCameraTrackName := TXActionCameraTrack(Source).FCameraTrackName;
end;
{ @end $7A2B78 }

{ @routine $7A2BA8 TXActionCameraTrack_DoPlay }
procedure TXActionCameraTrack.DoPlay;
var
  Track: TXCameraTrack;
begin
  Track := GetCameraTrack;
  if (GetCameraTrackList <> nil) and Assigned(Track) then
  begin
    Track.SetCurrentTrackPointIndex(0);
    if Track.GetMovementMode = mmNone then Track.SetMovementMode(mmDoTrackOnce);
    GetCameraTrackList.SetCurrentTrackName(FCameraTrackName);
    GetCameraTrackList.SetEnable(True);
  end;
  inherited DoPlay;
end;
{ @end $7A2BA8 }

{ @routine $7A2C08 TXActionCamera_GetCameraList }
function TXActionCamera.GetCameraList: TXCameraList;
begin
  if GetProject <> nil then Result := TXProject(GetProject).GetCameraList else Result := nil;
end;
{ @end $7A2C08 }

{ @routine $7A2C28 TXActionCamera_SaveToBinStream }
procedure TXActionCamera.SaveToBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    inherited SaveToBinStream(Stream);
    SaveStrStream(Stream, FCameraName);
  end;
end;
{ @end $7A2C28 }

{ @routine $7A2C48 TXActionCamera_LoadFromBinStream }
procedure TXActionCamera.LoadFromBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    inherited LoadFromBinStream(Stream);
    FCameraName := LoadStrStream(Stream);
  end;
end;
{ @end $7A2C48 }

{ @routine $7A2CA8 TXActionCamera_FromParserStruct }
procedure TXActionCamera.FromParserStruct(Node: TOSWParserStruct);
begin
  inherited FromParserStruct(Node);
  FCameraName := Node.ReadAsString('CameraName', '');
end;
{ @end $7A2CA8 }

{ @routine $7A2D20 TXActionCamera_ToParserStruct }
procedure TXActionCamera.ToParserStruct(Node: TOSWParserStruct);
begin
  inherited ToParserStruct(Node);
  Node.WriteAsString('CameraName', FCameraName);
end;
{ @end $7A2D20 }

{ @routine $7A2D58 TXActionCamera_Assign }
procedure TXActionCamera.Assign(Source: TXAction);
begin
  inherited Assign(Source);
  if Source is TXActionCamera then FCameraName := TXActionCamera(Source).FCameraName;
end;
{ @end $7A2D58 }

{ @routine $7A2D88 TXActionCamera_DoPlay }
procedure TXActionCamera.DoPlay;
begin
  if GetCameraList <> nil then GetCameraList.SetCurrentCamera(FCameraName);
  inherited DoPlay;
end;
{ @end $7A2D88 }

{ @routine $7A2DD0 TXActionGroup_GetGroup }
function TXActionGroup.GetGroup: TXGroup;
var
  Player: TXPlayer;
begin
  Player := TXPlayer(GetPlayer);
  if Assigned(Player) then Result := TXGroups(Player.FGroups).GetGroupByName(FGroupName) else Result := nil;
end;
{ @end $7A2DD0 }

{ @routine $7A2DF0 TXActionGroup_GetPlayer }
function TXActionGroup.GetPlayer: TObject;
begin
  if GetPlayers <> nil then Result := TObject(TXPlayers(GetPlayers).GetPlayerByName(FPlayerName)) else Result := nil;
end;
{ @end $7A2DF0 }

{ @routine $7A2E14 TXActionGroup_GetStateTargetObject }
function TXActionGroup.GetStateTargetObject: TObject;
var
  Player: TXPlayer;
begin
  Result := nil;
  if (Length(FGRStateTargetObjectPlayerName) > 0) and (GetPlayers <> nil) then
  begin
    Player := TXPlayer(TXPlayers(GetPlayers).GetPlayerByName(FGRStateTargetObjectPlayerName));
    if Assigned(Player) then
      if Length(FGRStateTargetObjectGroupName) > 0 then Result := TXGroups(Player.FGroups).GetGroupByName(FGRStateTargetObjectGroupName)
      else if Length(FGRStateTargetObjectCustomName) > 0 then Result := Player.GetGameObjectByCustomName(FGRStateTargetObjectCustomName);
  end;
end;
{ @end $7A2E14 }

procedure TXActionGroup.SetSMVariables(Value: TStringList);
begin
  FSMVariables.Assign(Value);
end;

procedure TXActionGroup.SetGRStateTargetPosition(Value: TOSWCoordinates);
begin
  FGRStateTargetPosition.Assign(Value);
end;

{ @routine $7A2E80 TXActionGroup_SaveToBinStream }
procedure TXActionGroup.SaveToBinStream(Stream: TStream);
var
  I, N: Integer;
begin
  if Assigned(Stream) then
  begin
    inherited SaveToBinStream(Stream);
    SaveStrStream(Stream, FGroupName);
    SaveStrStream(Stream, FPlayerName);
    SaveStrStream(Stream, FSMStateName);
    N := FSMVariables.Count;
    Stream.Write(N, SizeOf(N));
    for I := 0 to FSMVariables.Count - 1 do SaveStrStream(Stream, FSMVariables[I]);
    Stream.Write(FGREnabled, SizeOf(FGREnabled));
    SaveStrStream(Stream, FGRStateTargetObjectPlayerName);
    SaveStrStream(Stream, FGRStateTargetObjectGroupName);
    SaveStrStream(Stream, FGRStateTargetObjectCustomName);
    Stream.Write(FGRStateTargetPosition.FCoords, SizeOf(TVector));
    Stream.Write(FGRMinX, SizeOf(FGRMinX));
    Stream.Write(FGRMinY, SizeOf(FGRMinY));
    Stream.Write(FGROffsetX, SizeOf(FGROffsetX));
    Stream.Write(FGROffsetY, SizeOf(FGROffsetY));
    Stream.Write(FGRRandomOffset, SizeOf(FGRRandomOffset));
    Stream.Write(FGRAngle, SizeOf(FGRAngle));
    Stream.Write(FGRPermitWidthReflection, SizeOf(FGRPermitWidthReflection));
    Stream.Write(FGRPermitHeightReflection, SizeOf(FGRPermitHeightReflection));
    Stream.Write(FGRSmoothPointsEnd, SizeOf(FGRSmoothPointsEnd));
    Stream.Write(FGRSmoothPointsStart, SizeOf(FGRSmoothPointsStart));
    Stream.Write(FGRUseArrowAngle, SizeOf(FGRUseArrowAngle));
    Stream.Write(FGOGNeedDefragmentation, SizeOf(FGOGNeedDefragmentation));
    Stream.Write(FGOGGridFormat, SizeOf(FGOGGridFormat));
    Stream.Write(FGOGMinCols, SizeOf(FGOGMinCols));
    Stream.Write(FGOGMaxCols, SizeOf(FGOGMaxCols));
    Stream.Write(FGOGGridCols, SizeOf(FGOGGridCols));
    Stream.Write(FGRStateTargetAngle, SizeOf(FGRStateTargetAngle));
    Stream.Write(FGRMakeCollectingPoints, SizeOf(FGRMakeCollectingPoints));
    Stream.Write(FGRStretchFactor, SizeOf(FGRStretchFactor));
    Stream.Write(FGRStretchBrushCols, SizeOf(FGRStretchBrushCols));
    Stream.Write(FGRStretchBrushTrgPos, SizeOf(FGRStretchBrushTrgPos));
    Stream.Write(FGRStretchBrushTrgAngle, SizeOf(FGRStretchBrushTrgAngle));
    Stream.Write(FGRStretchBrushHDir, SizeOf(FGRStretchBrushHDir));
    Stream.Write(FGRStretchBrushTag, SizeOf(FGRStretchBrushTag));
  end;
end;
{ @end $7A2E80 }

{ @routine $7A30F8 TXActionGroup_LoadFromBinStream }
procedure TXActionGroup.LoadFromBinStream(Stream: TStream);
var
  Value: AnsiString;
  I, N: Integer;
  Position: TVector;
begin
  if Assigned(Stream) then
  begin
    inherited LoadFromBinStream(Stream);
    FGroupName := LoadStrStream(Stream);
    FPlayerName := LoadStrStream(Stream);
    FSMStateName := LoadStrStream(Stream);
    Stream.Read(N, SizeOf(N));
    FSMVariables.Clear;
    for I := 0 to N - 1 do
    begin
      Value := LoadStrStream(Stream);
      FSMVariables.Add(Value);
    end;
    Stream.Read(FGREnabled, SizeOf(FGREnabled));
    FGRStateTargetObjectPlayerName := LoadStrStream(Stream);
    FGRStateTargetObjectGroupName := LoadStrStream(Stream);
    FGRStateTargetObjectCustomName := LoadStrStream(Stream);
    Stream.Read(Position, SizeOf(Position));
    FGRStateTargetPosition.FCoords := Position;
    Stream.Read(FGRMinX, SizeOf(FGRMinX));
    Stream.Read(FGRMinY, SizeOf(FGRMinY));
    Stream.Read(FGROffsetX, SizeOf(FGROffsetX));
    Stream.Read(FGROffsetY, SizeOf(FGROffsetY));
    Stream.Read(FGRRandomOffset, SizeOf(FGRRandomOffset));
    Stream.Read(FGRAngle, SizeOf(FGRAngle));
    Stream.Read(FGRPermitWidthReflection, SizeOf(FGRPermitWidthReflection));
    Stream.Read(FGRPermitHeightReflection, SizeOf(FGRPermitHeightReflection));
    Stream.Read(FGRSmoothPointsEnd, SizeOf(FGRSmoothPointsEnd));
    Stream.Read(FGRSmoothPointsStart, SizeOf(FGRSmoothPointsStart));
    Stream.Read(FGRUseArrowAngle, SizeOf(FGRUseArrowAngle));
    Stream.Read(FGOGNeedDefragmentation, SizeOf(FGOGNeedDefragmentation));
    Stream.Read(FGOGGridFormat, SizeOf(FGOGGridFormat));
    Stream.Read(FGOGMinCols, SizeOf(FGOGMinCols));
    Stream.Read(FGOGMaxCols, SizeOf(FGOGMaxCols));
    Stream.Read(FGOGGridCols, SizeOf(FGOGGridCols));
    Stream.Read(FGRStateTargetAngle, SizeOf(FGRStateTargetAngle));
    Stream.Read(FGRMakeCollectingPoints, SizeOf(FGRMakeCollectingPoints));
    Stream.Read(FGRStretchFactor, SizeOf(FGRStretchFactor));
    Stream.Read(FGRStretchBrushCols, SizeOf(FGRStretchBrushCols));
    Stream.Read(FGRStretchBrushTrgPos, SizeOf(FGRStretchBrushTrgPos));
    Stream.Read(FGRStretchBrushTrgAngle, SizeOf(FGRStretchBrushTrgAngle));
    Stream.Read(FGRStretchBrushHDir, SizeOf(FGRStretchBrushHDir));
    Stream.Read(FGRStretchBrushTag, SizeOf(FGRStretchBrushTag));
  end;
end;
{ @end $7A30F8 }

{ @routine $7A33B4 TXActionGroup_FromParserStruct }
procedure TXActionGroup.FromParserStruct(Node: TOSWParserStruct);
begin
  inherited FromParserStruct(Node);
  FGroupName := Node.ReadAsString('GroupName', '');
  FPlayerName := Node.ReadAsString('PlayerName', '');
  FSMStateName := Node.ReadAsString('SMStateName', '');
  Node.ReadAsStrings('SMVariables', FSMVariables, False);
  FGREnabled := Node.ReadAsBoolean('GREnabled', False);
  FGRStateTargetObjectPlayerName := Node.ReadAsString('GRStateTargetObjectPlayerName', '');
  FGRStateTargetObjectGroupName := Node.ReadAsString('GRStateTargetObjectGroupName', '');
  FGRStateTargetObjectCustomName := Node.ReadAsString('GRStateTargetObjectCustomName', '');
  FGRStateTargetPosition.SetAsVector(Node.ReadAsVector('GRStateTargetPosition', NullHmgVector, 4));
  FGRMinX := Node.ReadAsSingle('GRMinX', 0);
  FGRMinY := Node.ReadAsSingle('GRMinY', 0);
  FGROffsetX := Node.ReadAsSingle('GROffsetX', 0);
  FGROffsetY := Node.ReadAsSingle('GROffsetY', 0);
  FGRRandomOffset := Node.ReadAsBoolean('GRRandomOffset', False);
  FGRAngle := Node.ReadAsSingle('GRAngle', 0);
  FGRPermitWidthReflection := Node.ReadAsBoolean('GRPermitWidthReflection', False);
  FGRPermitHeightReflection := Node.ReadAsBoolean('GRPermitHeightReflection', False);
  FGRSmoothPointsEnd := Node.ReadAsBoolean('GRSmoothPointsEnd', False);
  FGRSmoothPointsStart := Node.ReadAsBoolean('GRSmoothPointsStart', False);
  FGRUseArrowAngle := Node.ReadAsBoolean('GRUseArrowAngle', False);
  FGOGNeedDefragmentation := Node.ReadAsBoolean('GOGNeedDefragmentation', False);
  FGOGGridFormat := TXGridFormat(Node.ReadAsInteger('GOGGridFormat', Ord(gfNone)));
  FGOGMinCols := Node.ReadAsInteger('GOGMinCols', 0);
  FGOGMaxCols := Node.ReadAsInteger('GOGMaxCols', 0);
  FGOGGridCols := Node.ReadAsInteger('GOGGridCols', 0);
  FGRStateTargetAngle := Node.ReadAsSingle('GRStateTargetAngle', 0);
  FGRMakeCollectingPoints := Node.ReadAsBoolean('GRMakeCollectingPoints', False);
  FGRStretchFactor := Node.ReadAsSingle('GRStretchFactor', 0);
  FGRStretchBrushCols := Node.ReadAsInteger('GRStretchBrushCols', 0);
  FGRStretchBrushTrgPos := Node.ReadAsAffineVector('GRStretchBrushTrgPos', NullVector, 3);
  FGRStretchBrushTrgAngle := Node.ReadAsSingle('GRStretchBrushTrgAngle', 0);
  FGRStretchBrushHDir := Node.ReadAsAffineVector('GRStretchBrushHDir', NullVector, 3);
  FGRStretchBrushTag := Node.ReadAsInteger('GRStretchBrushTag', 0);
end;
{ @end $7A33B4 }

{ @routine $7A3A48 TXActionGroup_ToParserStruct }
procedure TXActionGroup.ToParserStruct(Node: TOSWParserStruct);
begin
  inherited ToParserStruct(Node);
  Node.WriteAsString('GroupName', FGroupName);
  Node.WriteAsString('PlayerName', FPlayerName);
  Node.WriteAsString('SMStateName', FSMStateName);
  Node.WriteAsStrings('SMVariables', FSMVariables, False);
  Node.WriteAsBoolean('GREnabled', FGREnabled);
  Node.WriteAsString('GRStateTargetObjectPlayerName', FGRStateTargetObjectPlayerName);
  Node.WriteAsString('GRStateTargetObjectGroupName', FGRStateTargetObjectGroupName);
  Node.WriteAsString('GRStateTargetObjectCustomName', FGRStateTargetObjectCustomName);
  Node.WriteAsVector('GRStateTargetPosition', FGRStateTargetPosition.FCoords, 4);
  Node.WriteAsSingle('GRMinX', FGRMinX);
  Node.WriteAsSingle('GRMinY', FGRMinY);
  Node.WriteAsSingle('GROffsetX', FGROffsetX);
  Node.WriteAsSingle('GROffsetY', FGROffsetY);
  Node.WriteAsBoolean('GRRandomOffset', FGRRandomOffset);
  Node.WriteAsSingle('GRAngle', FGRAngle);
  Node.WriteAsBoolean('GRPermitWidthReflection', FGRPermitWidthReflection);
  Node.WriteAsBoolean('GRPermitHeightReflection', FGRPermitHeightReflection);
  Node.WriteAsBoolean('GRSmoothPointsEnd', FGRSmoothPointsEnd);
  Node.WriteAsBoolean('GRSmoothPointsStart', FGRSmoothPointsStart);
  Node.WriteAsBoolean('GRUseArrowAngle', FGRUseArrowAngle);
  Node.WriteAsBoolean('GOGNeedDefragmentation', FGOGNeedDefragmentation);
  Node.WriteAsInteger('GOGGridFormat', Ord(FGOGGridFormat));
  Node.WriteAsInteger('GOGMinCols', FGOGMinCols);
  Node.WriteAsInteger('GOGMaxCols', FGOGMaxCols);
  Node.WriteAsInteger('GOGGridCols', FGOGGridCols);
  Node.WriteAsSingle('GRStateTargetAngle', FGRStateTargetAngle);
  Node.WriteAsBoolean('GRMakeCollectingPoints', FGRMakeCollectingPoints);
  Node.WriteAsSingle('GRStretchFactor', FGRStretchFactor);
  Node.WriteAsInteger('GRStretchBrushCols', FGRStretchBrushCols);
  Node.WriteAsAffineVector('GRStretchBrushTrgPos', FGRStretchBrushTrgPos, 3);
  Node.WriteAsSingle('GRStretchBrushTrgAngle', FGRStretchBrushTrgAngle);
  Node.WriteAsAffineVector('GRStretchBrushHDir', FGRStretchBrushHDir, 3);
  Node.WriteAsInteger('GRStretchBrushTag', FGRStretchBrushTag);
end;
{ @end $7A3A48 }

{ @routine $7A3FBC TXActionGroup_Assign }
procedure TXActionGroup.Assign(Source: TXAction);
begin
  inherited Assign(Source);
  if Source is TXActionGroup then
  begin
    FGroupName := TXActionGroup(Source).FGroupName;
    FPlayerName := TXActionGroup(Source).FPlayerName;
    FSMStateName := TXActionGroup(Source).FSMStateName;
    FSMVariables.Assign(TXActionGroup(Source).FSMVariables);
    FGREnabled := TXActionGroup(Source).FGREnabled;
    FGRStateTargetObjectPlayerName := TXActionGroup(Source).FGRStateTargetObjectPlayerName;
    FGRStateTargetObjectGroupName := TXActionGroup(Source).FGRStateTargetObjectGroupName;
    FGRStateTargetObjectCustomName := TXActionGroup(Source).FGRStateTargetObjectCustomName;
    FGRStateTargetPosition.SetAsVector(TXActionGroup(Source).FGRStateTargetPosition.FCoords);
    FGRMinX := TXActionGroup(Source).FGRMinX;
    FGRMinY := TXActionGroup(Source).FGRMinY;
    FGROffsetX := TXActionGroup(Source).FGROffsetX;
    FGROffsetY := TXActionGroup(Source).FGROffsetY;
    FGRRandomOffset := TXActionGroup(Source).FGRRandomOffset;
    FGRAngle := TXActionGroup(Source).FGRAngle;
    FGRPermitWidthReflection := TXActionGroup(Source).FGRPermitWidthReflection;
    FGRPermitHeightReflection := TXActionGroup(Source).FGRPermitHeightReflection;
    FGRSmoothPointsEnd := TXActionGroup(Source).FGRSmoothPointsEnd;
    FGRSmoothPointsStart := TXActionGroup(Source).FGRSmoothPointsStart;
    FGRUseArrowAngle := TXActionGroup(Source).FGRUseArrowAngle;
    FGOGNeedDefragmentation := TXActionGroup(Source).FGOGNeedDefragmentation;
    FGOGGridFormat := TXActionGroup(Source).FGOGGridFormat;
    FGOGMinCols := TXActionGroup(Source).FGOGMinCols;
    FGOGMaxCols := TXActionGroup(Source).FGOGMaxCols;
    FGOGGridCols := TXActionGroup(Source).FGOGGridCols;
    FGRStateTargetAngle := TXActionGroup(Source).FGRStateTargetAngle;
    FGRMakeCollectingPoints := TXActionGroup(Source).FGRMakeCollectingPoints;
    FGRStretchFactor := TXActionGroup(Source).FGRStretchFactor;
    FGRStretchBrushCols := TXActionGroup(Source).FGRStretchBrushCols;
    FGRStretchBrushTrgPos := TXActionGroup(Source).FGRStretchBrushTrgPos;
    FGRStretchBrushTrgAngle := TXActionGroup(Source).FGRStretchBrushTrgAngle;
    FGRStretchBrushHDir := TXActionGroup(Source).FGRStretchBrushHDir;
    FGRStretchBrushTag := TXActionGroup(Source).FGRStretchBrushTag;
  end;
end;
{ @end $7A3FBC }

{ @routine $7A4114 TXActionGroup_Create }
constructor TXActionGroup.Create(AOwner: TXScenario);
begin
  inherited Create(AOwner);
  FSMVariables := TStringList.Create;
  FGRStateTargetPosition := TOSWCoordinates.Create(nil);
end;
{ @end $7A4114 }

{ @routine $7A416C TXActionGroup_Destroy }
destructor TXActionGroup.Destroy;
begin
  FSMVariables.Free;
  FGRStateTargetPosition.Free;
  inherited Destroy;
end;
{ @end $7A416C }

{ @routine $7A41A4 TXActionGroup_DoPlay }
procedure TXActionGroup.DoPlay;
var
  Group: TXGroup;
begin
  Group := GetGroup;
  if Assigned(Group) then
  begin
    Group.SwitchToState(FSMStateName, GetStateTargetObject, FGRStateTargetPosition.GetAsAffineVector);
    Group.Enabled := FGREnabled;
    Group.SetMinX(FGRMinX);
    Group.SetMinY(FGRMinY);
    Group.SetOffsetX(FGROffsetX);
    Group.SetOffsetY(FGROffsetY);
    Group.SetRandomOffset(FGRRandomOffset);
    Group.SetAngle(FGRAngle);
    Group.FPermitWidthReflection := FGRPermitWidthReflection;
    Group.FPermitHeightReflection := FGRPermitHeightReflection;
    Group.FSmoothPointsEnd := FGRSmoothPointsEnd;
    Group.FSmoothPointsStart := FGRSmoothPointsStart;
    Group.FUseArrowAngle := FGRUseArrowAngle;
    Group.GameObjectsGrid.FNeedsDefragmentation := FGOGNeedDefragmentation;
    Group.GameObjectsGrid.SetGridFormatChanged(FGOGGridFormat);
    Group.GameObjectsGrid.MinimumColumns := FGOGMinCols;
    Group.GameObjectsGrid.MaximumColumns := FGOGMaxCols;
    Group.GameObjectsGrid.SetGridColsChanged(FGOGGridCols);
    Group.SetStateTargetAngle(FGRStateTargetAngle);
    Group.FMakeCollectingPoints := FGRMakeCollectingPoints;
    Group.FStretchFactor := FGRStretchFactor;
    Group.FStretchBrushGroupCols := FGRStretchBrushCols;
    Group.FStretchBrushGroupTargetPosition := FGRStretchBrushTrgPos;
    Group.FStretchBrushGroupTargetAngle := FGRStretchBrushTrgAngle;
    Group.FStretchBrushGroupTargetDirection := FGRStretchBrushHDir;
    Group.FStretchBrushGroupIndex := FGRStretchBrushTag;
    Group.GameObjectsGrid.Rebuild;
    Group.StateMachineEvaluate;
  end;
  inherited DoPlay;
end;
{ @end $7A41A4 }

{ @routine $7A430C TXActionGroup_DoRecord }
procedure TXActionGroup.DoRecord(Group: TXGroup);
begin
  if Group <> nil then
  begin
    FGroupName := Group.GroupName;
    FPlayerName := Group.GetPlayerName;
    FSMStateName := Group.FStateMachine.GetCurrentStateName;
    Group.FStateMachine.FStack.AssignTo(FSMVariables);
    FGREnabled := Group.Enabled;
    if Group.FStateTargetObject is TXGroup then
    begin
      FGRStateTargetObjectCustomName := '';
      FGRStateTargetObjectPlayerName := TXGroup(Group.FStateTargetObject).GetPlayerName;
      FGRStateTargetObjectGroupName := TXGroup(Group.FStateTargetObject).GroupName;
    end
    else if Group.FStateTargetObject is TXGameObject then
    begin
      FGRStateTargetObjectGroupName := '';
      FGRStateTargetObjectPlayerName := TXGameObject(Group.FStateTargetObject).GetPlayerName;
      FGRStateTargetObjectCustomName := TXGameObject(Group.FStateTargetObject).GetCustomName;
    end
    else
    begin
      FGRStateTargetObjectPlayerName := '';
      FGRStateTargetObjectGroupName := '';
      FGRStateTargetObjectCustomName := '';
    end;
    FGRStateTargetPosition.SetAsVector(Group.FStateTargetPosition.FCoords);
    FGRMinX := Group.MinX;
    FGRMinY := Group.MinY;
    FGROffsetX := Group.FOffsetX;
    FGROffsetY := Group.FOffsetY;
    FGRRandomOffset := Group.FRandomOffset;
    FGRAngle := Group.FAngle;
    FGRPermitWidthReflection := Group.FPermitWidthReflection;
    FGRPermitHeightReflection := Group.FPermitHeightReflection;
    FGRSmoothPointsEnd := Group.FSmoothPointsEnd;
    FGRSmoothPointsStart := Group.FSmoothPointsStart;
    FGRUseArrowAngle := Group.FUseArrowAngle;
    FGOGNeedDefragmentation := Group.GameObjectsGrid.FNeedsDefragmentation;
    FGOGGridFormat := Group.GameObjectsGrid.RequestedFormation;
    FGOGMinCols := Group.GameObjectsGrid.MinimumColumns;
    FGOGMaxCols := Group.GameObjectsGrid.MaximumColumns;
    FGOGGridCols := Group.GameObjectsGrid.Width;
    FGRStateTargetAngle := Group.FSTArrowAngle;
    FGRMakeCollectingPoints := Group.FMakeCollectingPoints;
    FGRStretchFactor := Group.FStretchFactor;
    FGRStretchBrushCols := Group.FStretchBrushGroupCols;
    FGRStretchBrushTrgPos := Group.FStretchBrushGroupTargetPosition;
    FGRStretchBrushTrgAngle := Group.FStretchBrushGroupTargetAngle;
    FGRStretchBrushHDir := Group.FStretchBrushGroupTargetDirection;
    FGRStretchBrushTag := Group.FStretchBrushGroupIndex;
  end;
end;
{ @end $7A430C }

{ @routine $7A4564 TXScenario_GetPlayers }
function TXScenario.GetPlayers: TObject;
begin
  if Assigned(FOwner) then Result := FOwner.FOwner else Result := nil;
end;
{ @end $7A4564 }

{ @routine $7A4574 TXScenario_GetProject }
function TXScenario.GetProject: TObject;
begin
  if Assigned(FOwner) then Result := FOwner.GetProject else Result := nil;
end;
{ @end $7A4574 }

{ @routine $7A4588 TXScenario_GetStateMachine }
function TXScenario.GetStateMachine: TXStateMachine;
begin
  if Assigned(FOwner) then Result := FOwner.FStateMachine else Result := nil;
end;
{ @end $7A4588 }

procedure TXScenario.SetScenarioProgressMode(Value: TXScenarioProgressMode);
begin
  FMode := Value;
  FRecording := False;
end;

procedure TXScenario.SetPlayingActionIndex(Index: Integer);
begin
  if (Index >= 0) and (Index < CountActions) then FCurrentAction := Index;
end;

{ @routine $7A4598 TXScenario_GetPlayingAction }
function TXScenario.GetPlayingAction: TXAction;
begin
  if (FCurrentAction >= 0) and (FCurrentAction < CountActions) then Result := GetAction(FCurrentAction) else Result := nil;
end;
{ @end $7A4598 }

function TXScenario.GetPlayingPercent: Integer;
begin
  Result := OSWGeometry.Round(100 / CountActions * FCurrentAction);
end;

{ @routine $7A45C0 TXScenario_GetDateTimeManager }
function TXScenario.GetDateTimeManager: TXDateTimeManager;
begin
  if Assigned(FOwner) then Result := FOwner.GetDateTimeManager else Result := nil;
end;
{ @end $7A45C0 }

procedure TXScenario.SetAction(Index: Integer; Action: TXAction);
begin
  FActions.Put(Index, Action);
end;

{ @routine $7A45D4 TXScenario_GetAction }
function TXScenario.GetAction(Index: Integer): TXAction;
begin
  Result := TXAction(FActions.Get(Index));
end;
{ @end $7A45D4 }

{ @routine $7A45E8 TXScenario_SaveToBinStream }
procedure TXScenario.SaveToBinStream(Stream: TStream);
var
  I: Integer;
begin
  if Assigned(Stream) then
  begin
    SaveStrStream(Stream, FName);
    I := CountActions;
    Stream.Write(I, SizeOf(I));
    for I := 0 to CountActions - 1 do
    begin
      SaveStrStream(Stream, GetAction(I).ClassName);
      GetAction(I).SaveToBinStream(Stream);
    end;
    Stream.Write(FRecording, SizeOf(FRecording));
    Stream.Write(FElapsed, SizeOf(FElapsed));
    Stream.Write(FMode, SizeOf(FMode));
    Stream.Write(FCurrentAction, SizeOf(FCurrentAction));
  end;
end;
{ @end $7A45E8 }

{ @routine $7A46F4 TXScenario_LoadFromBinStream }
procedure TXScenario.LoadFromBinStream(Stream: TStream; Append: Boolean);
var
  I, N: Integer;
  ActionName: AnsiString;
begin
  if Assigned(Stream) then
  begin
    if not Append then ClearActions;
    FName := LoadStrStream(Stream);
    Stream.Read(N, SizeOf(N));
    for I := 0 to N - 1 do
    begin
      ActionName := LoadStrStream(Stream);
      if SameText(ActionName, 'TXAction') then AddAction(TXAction).LoadFromBinStream(Stream)
      else if SameText(ActionName, 'TXActionCamera') then AddAction(TXActionCamera).LoadFromBinStream(Stream)
      else if SameText(ActionName, 'TXActionCameraTrack') then AddAction(TXActionCameraTrack).LoadFromBinStream(Stream)
      else if SameText(ActionName, 'TXActionGroup') then AddAction(TXActionGroup).LoadFromBinStream(Stream);
    end;
    Stream.Read(FRecording, SizeOf(FRecording));
    Stream.Read(FElapsed, SizeOf(FElapsed));
    Stream.Read(FMode, SizeOf(FMode));
    Stream.Read(FCurrentAction, SizeOf(FCurrentAction));
  end;
end;
{ @end $7A46F4 }

procedure TXScenario.ToParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Actions, Entry: TOSWParserStruct;
begin
  Node.WriteAsString('ScenarioName', FName);
  Actions := Node.AddChild('Actions');
  for I := 0 to CountActions - 1 do
  begin
    Entry := Actions.AddChild('*');
    Entry.WriteAsString('ClassName', GetAction(I).ClassName);
    GetAction(I).ToParserStruct(Entry);
  end;
end;

procedure TXScenario.FromParserStruct(Node: TOSWParserStruct; Append: Boolean);
var
  Actions, Entry: TOSWParserStruct;
  I: Integer;
  ActionName: AnsiString;
begin
  if not Append then ClearActions;
  FName := Node.ReadAsString('ScenarioName', '');
  Actions := Node.GetChild('Actions');
  if Actions <> nil then
    for I := 0 to Actions.GetCount - 1 do
    begin
      Entry := Actions.GetChildByIndex(I);
      ActionName := Entry.ReadAsString('ClassName', '');
      if SameText(ActionName, 'TXAction') then AddAction(TXAction).FromParserStruct(Entry)
      else if SameText(ActionName, 'TXActionCamera') then AddAction(TXActionCamera).FromParserStruct(Entry)
      else if SameText(ActionName, 'TXActionCameraTrack') then AddAction(TXActionCameraTrack).FromParserStruct(Entry)
      else if SameText(ActionName, 'TXActionGroup') then AddAction(TXActionGroup).FromParserStruct(Entry);
    end;
end;

{ @routine $7A48D0 TXScenario_Create }
constructor TXScenario.Create(AOwner: TXScenarioList);
begin
  FActions := TPersistentObjectList.Create;
  FOwner := AOwner;
  FName := '';
  FElapsed := 0;
  FMode := spmNone;
  FCurrentAction := 0;
  FRecording := False;
end;
{ @end $7A48D0 }

{ @routine $7A4930 TXScenario_Destroy }
destructor TXScenario.Destroy;
begin
  ClearActions;
  FActions.Free;
  inherited Destroy;
end;
{ @end $7A4930 }

{ @routine $7A4964 TXScenario_DoProgress }
procedure TXScenario.DoProgress(const Times: TProgressTimes);
begin
  if FMode = spmRecording then
    FElapsed := FElapsed + Times.DeltaTime * GetDateTimeManager.GetCurrentIntervalFactor
  else if FMode = spmPlaying then
  begin
    if GetPlayingAction <> nil then
    begin
      FElapsed := FElapsed + Times.DeltaTime * GetDateTimeManager.GetCurrentIntervalFactor;
      if FElapsed >= GetPlayingAction.FDeltaTime then
      begin
        GetPlayingAction.DoPlay;
        FElapsed := FElapsed - GetPlayingAction.FDeltaTime;
        Inc(FCurrentAction);
        if Assigned(FOwner.FOnAction) then FOwner.FOnAction(Self);
      end;
    end
    else EndPlayingScenario;
  end;
end;
{ @end $7A4964 }

{ @routine $7A4A00 TXScenario_BeginRecordingActionGroup }
procedure TXScenario.BeginRecordingActionGroup(Value: TXGroup);
var
  Action: TXActionGroup;
begin
  if not FRecording and Assigned(Value.FStateMachine.FCurrentState) and
     (scScenarioRecord in Value.FStateMachine.FCurrentState.FFlags) then
  begin
    FRecording := True;
    Action := TXActionGroup(AddAction(TXActionGroup));
    Action.DoRecord(Value);
    Action.SetDeltaTime(FElapsed);
    FElapsed := 0;
    if Assigned(FOwner.FOnRecord) then FOwner.FOnRecord(Self);
  end;
end;
{ @end $7A4A00 }

{ @routine $7A4A6C TXScenario_EndRecordingAction }
procedure TXScenario.EndRecordingAction;
begin
  FRecording := False;
end;
{ @end $7A4A6C }

procedure TXScenario.BeginRecordingScenario;
begin
  ClearActions;
  FMode := spmRecording;
  FRecording := False;
  FElapsed := 0;
end;

procedure TXScenario.ContinueRecordingScenario;
begin
  FMode := spmRecording;
  FRecording := False;
end;

procedure TXScenario.EndRecordingScenario;
begin
  FMode := spmNone;
  FRecording := False;
end;

{ @routine $7A4A74 TXScenario_BeginPlayingScenario }
procedure TXScenario.BeginPlayingScenario;
begin
  FMode := spmPlaying;
  FElapsed := 0;
  FCurrentAction := 0;
end;
{ @end $7A4A74 }

procedure TXScenario.ContinuePlayingScenario;
begin
  FMode := spmPlaying;
end;

{ @routine $7A4A88 TXScenario_EndPlayingScenario }
procedure TXScenario.EndPlayingScenario;
begin
  FMode := spmNone;
end;
{ @end $7A4A88 }

{ @routine $7A4A90 TXScenario_PlayScenarioImmediately }
procedure TXScenario.PlayScenarioImmediately;
begin
  if FMode = spmPlaying then
  begin
    while GetPlayingAction <> nil do
    begin
      if not GetPlayingAction.FCanPlayImmediately then Exit;
      FElapsed := 0;
      GetPlayingAction.DoPlay;
      Inc(FCurrentAction);
      if Assigned(FOwner.FOnAction) then FOwner.FOnAction(Self);
    end;
    EndPlayingScenario;
  end;
end;
{ @end $7A4A90 }

{ @routine $7A4AEC TXScenario_AddAction }
function TXScenario.AddAction(ActionClass: TXActionClass): TXAction;
begin
  Result := ActionClass.Create(Self);
  FActions.Add(Result);
end;
{ @end $7A4AEC }

procedure TXScenario.DeleteAction(Index: Integer);
begin
  FActions.DeleteAndFree(Index);
end;

function TXScenario.InsertAction(Index: Integer; ActionClass: TXActionClass): TXAction;
begin
  Result := ActionClass.Create(Self);
  FActions.Insert(Index, Result);
end;

function TXScenario.RemoveAction(Action: TXAction): Integer;
begin
  Result := FActions.RemoveAndFree(Action);
end;

{ @routine $7A4B0C TXScenario_CountActions }
function TXScenario.CountActions: Integer;
begin
  Result := FActions.Count;
end;
{ @end $7A4B0C }

{ @routine $7A4B14 TXScenario_ClearActions }
procedure TXScenario.ClearActions;
begin
  FActions.Clean;
end;
{ @end $7A4B14 }

function TXScenario.IndexOf(Action: TXAction): Integer;
begin
  Result := FActions.IndexOf(Action);
end;

procedure TXScenario.DoOffsetDeltaTime(Offset: Double);
var
  I: Integer;
begin
  for I := 0 to CountActions - 1 do
    GetAction(I).SetDeltaTime(GetAction(I).FDeltaTime + Offset);
end;

procedure TXScenario.DoOffsetDeltaTime(Offset: Double; First, Last: Integer);
var
  I: Integer;
begin
  if (First <= Last) and (First >= 0) and (Last < CountActions) then
    for I := First to Last do
      GetAction(I).SetDeltaTime(GetAction(I).FDeltaTime + Offset);
end;

procedure TXScenario.AddScenario(Scenario: TXScenario; Offset: Double);
var
  I: Integer;
  Action: TXAction;
begin
  for I := 0 to Scenario.CountActions - 1 do
  begin
    Action := AddAction(TXActionClass(Scenario.GetAction(I).ClassType));
    Action.Assign(Scenario.GetAction(I));
    Action.SetDeltaTime(Offset + Action.FDeltaTime);
  end;
end;

procedure TXScenario.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXScenario.LoadFromBinFile(const FileName: AnsiString; Append: Boolean);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream, Append);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXScenario.SaveToTextFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileName <> '' then
  begin
    Parser := TOSWParserEx.Create;
    ToParserStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(FileName);
    Parser.Destroy;
  end;
end;

procedure TXScenario.LoadFromTextFile(const FileName: AnsiString; Append: Boolean);
var
  Parser: TOSWParserEx;
begin
  if FileStreamExists(FileName) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(FileName);
    if Parser.GetSection(0) <> nil then FromParserStruct(Parser.GetSection(0), Append);
    Parser.Destroy;
  end;
end;

{ @routine $7A4B20 TXScenarioList_GetProject }
function TXScenarioList.GetProject: TObject;
begin
  if Assigned(FOwner) then Result := TXPlayers(FOwner).Project else Result := nil;
end;
{ @end $7A4B20 }

{ @routine $7A4B30 TXScenarioList_GetDateTimeManager }
function TXScenarioList.GetDateTimeManager: TXDateTimeManager;
begin
  if GetProject <> nil then Result := TXProject(GetProject).GetDateTimeManager else Result := nil;
end;
{ @end $7A4B30 }

{ @routine $7A4B50 TXScenarioList_BeforeCurrentScenarioChange }
procedure TXScenarioList.BeforeCurrentScenarioChange;
begin
  if GetCurrentScenario <> nil then
    if GetCurrentScenario.FMode = spmPlaying then GetCurrentScenario.EndPlayingScenario
    else if GetCurrentScenario.FMode = spmRecording then GetCurrentScenario.EndRecordingAction;
end;
{ @end $7A4B50 }

{ @routine $7A4B94 TXScenarioList_GetCurrentScenario }
function TXScenarioList.GetCurrentScenario: TXScenario;
begin
  if (FCurrentIndex >= 0) and (FCurrentIndex < FItems.Count) then Result := TXScenario(FItems.Get(FCurrentIndex)) else Result := nil;
end;
{ @end $7A4B94 }

procedure TXScenarioList.SetCurrentScenario(Value: TXScenario);
begin
  BeforeCurrentScenarioChange;
  FCurrentIndex := IndexOf(Value);
end;

function TXScenarioList.GetCurrentScenarioIndex: Integer;
begin
  Result := FCurrentIndex;
end;

{ @routine $7A4BBC TXScenarioList_SetCurrentScenarioIndex }
procedure TXScenarioList.SetCurrentScenarioIndex(Value: Integer);
begin
  BeforeCurrentScenarioChange;
  FCurrentIndex := Value;
end;
{ @end $7A4BBC }

{ @routine $7A4BD0 TXScenarioList_GetCurrentScenarioName }
function TXScenarioList.GetCurrentScenarioName: AnsiString;
begin
  if GetCurrentScenario <> nil then Result := GetCurrentScenario.FName else Result := '';
end;
{ @end $7A4BD0 }

{ @routine $7A4C00 TXScenarioList_SetCurrentScenarioName }
procedure TXScenarioList.SetCurrentScenarioName(const Name: AnsiString);
begin
  BeforeCurrentScenarioChange;
  FCurrentIndex := IndexOf(Name);
end;
{ @end $7A4C00 }

{ @routine $7A4C1C TXScenarioList_GetCurrentScenarioProgressMode }
function TXScenarioList.GetCurrentScenarioProgressMode: TXScenarioProgressMode;
begin
  if GetCurrentScenario <> nil then Result := GetCurrentScenario.FMode else Result := spmNone;
end;
{ @end $7A4C1C }

procedure TXScenarioList.SetCurrentScenarioProgressMode(Value: TXScenarioProgressMode);
begin
  if GetCurrentScenario <> nil then GetCurrentScenario.SetScenarioProgressMode(Value);
end;

procedure TXScenarioList.SetScenario(Index: Integer; Scenario: TXScenario);
begin
  FItems.Put(Index, Scenario);
end;

{ @routine $7A4C3C TXScenarioList_GetScenario }
function TXScenarioList.GetScenario(Index: Integer): TXScenario;
begin
  Result := TXScenario(FItems.Get(Index));
end;
{ @end $7A4C3C }

procedure TXScenarioList.SetScenarioByName(Name: AnsiString; Scenario: TXScenario);
var
  Index: Integer;
begin
  Index := IndexOf(Name);
  if Index >= 0 then FItems.Put(Index, Scenario);
end;

function TXScenarioList.GetScenarioByName(Name: AnsiString): TXScenario;
var
  Index: Integer;
begin
  Index := IndexOf(Name);
  if Index >= 0 then Result := TXScenario(FItems.Get(Index)) else Result := nil;
end;

{ @routine $7A4C50 TXScenarioList_SaveToBinStream }
procedure TXScenarioList.SaveToBinStream(Stream: TStream);
var
  I: Integer;
begin
  if Assigned(Stream) then
  begin
    I := CountScenarios;
    Stream.Write(I, SizeOf(I));
    for I := 0 to CountScenarios - 1 do GetScenario(I).SaveToBinStream(Stream);
    FStateMachine.SaveToBinStream(Stream);
    SaveStrStream(Stream, GetCurrentScenarioName);
  end;
end;
{ @end $7A4C50 }

{ @routine $7A4D04 TXScenarioList_LoadFromBinStream }
procedure TXScenarioList.LoadFromBinStream(Stream: TStream; Append: Boolean);
var
  I, N: Integer;
begin
  if Assigned(Stream) then
  begin
    if not Append then ClearScenarios;
    Stream.Read(N, SizeOf(N));
    for I := 0 to N - 1 do AddScenario.LoadFromBinStream(Stream, False);
    FStateMachine.LoadFromBinStream(Stream);
    SetCurrentScenarioName(LoadStrStream(Stream));
  end;
end;
{ @end $7A4D04 }

procedure TXScenarioList.FromParserStruct(Node: TOSWParserStruct; Append: Boolean);
var
  UnreferencedParserLocal: array[0..3] of Byte;
  I: Integer;
  Scenarios, Entry: TOSWParserStruct;
begin
  if not Append then ClearScenarios;
  Scenarios := Node.GetChild('Scenarios');
  if Scenarios <> nil then
    for I := 0 to Scenarios.GetCount - 1 do
    begin
      Entry := Scenarios.GetChildByIndex(I);
      AddScenario.FromParserStruct(Entry, False);
    end;
  FStateMachine.FromParserStruct(Node, False);
  SetCurrentScenarioName(Node.ReadAsString('CurrentScenarioName', ''));
end;

procedure TXScenarioList.ToParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Scenarios, Entry: TOSWParserStruct;
begin
  Scenarios := Node.AddChild('Scenarios');
  for I := 0 to CountScenarios - 1 do
  begin
    Entry := Scenarios.AddChild('*');
    GetScenario(I).ToParserStruct(Entry);
  end;
  FStateMachine.ToParserStruct(Node);
  Node.WriteAsString('CurrentScenarioName', GetCurrentScenarioName);
end;

procedure TXScenarioList.SetStateMachine(Value: TXStateMachine);
begin
  FStateMachine.Assign(Value);
end;

{ @routine $7A4DAC TXScenarioList_Create }
constructor TXScenarioList.Create(AOwner: TObject);
begin
  FItems := TPersistentObjectList.Create;
  FOwner := AOwner;
  FStateMachine := TXStateMachine.Create;
  FCurrentIndex := -1;
end;
{ @end $7A4DAC }

{ @routine $7A4E04 TXScenarioList_Destroy }
destructor TXScenarioList.Destroy;
begin
  ClearScenarios;
  FItems.Free;
  FStateMachine.Free;
  inherited Destroy;
end;
{ @end $7A4E04 }

{ @routine $7A4E40 TXScenarioList_DoProgress }
procedure TXScenarioList.DoProgress(const Times: TProgressTimes);
begin
  if GetCurrentScenario <> nil then GetCurrentScenario.DoProgress(Times);
end;
{ @end $7A4E40 }

{ @routine $7A4E64 TXScenarioList_AddScenario }
function TXScenarioList.AddScenario: TXScenario;
begin
  Result := TXScenario.Create(Self);
  FItems.Add(Result);
end;
{ @end $7A4E64 }

procedure TXScenarioList.DeleteScenario(Index: Integer);
begin
  if Index = GetCurrentScenarioIndex then SetCurrentScenarioName('');
  FItems.DeleteAndFree(Index);
end;

function TXScenarioList.InsertScenario(Index: Integer): TXScenario;
var
  CurrentName: AnsiString;
begin
  Result := TXScenario.Create(Self);
  CurrentName := GetCurrentScenarioName;
  FItems.Insert(Index, Result);
  SetCurrentScenarioName(CurrentName);
end;

function TXScenarioList.RemoveScenario(Scenario: TXScenario): Integer;
begin
  if Scenario = GetCurrentScenario then SetCurrentScenarioName('');
  Result := FItems.RemoveAndFree(Scenario);
end;

{ @routine $7A4E88 TXScenarioList_CountScenarios }
function TXScenarioList.CountScenarios: Integer;
begin
  Result := FItems.Count;
end;
{ @end $7A4E88 }

{ @routine $7A4E90 TXScenarioList_ClearScenarios }
procedure TXScenarioList.ClearScenarios;
begin
  SetCurrentScenarioName('');
  FItems.Clean;
end;
{ @end $7A4E90 }

function TXScenarioList.IndexOf(Scenario: TXScenario): Integer;
begin
  Result := FItems.IndexOf(Scenario);
end;

{ @routine $7A4EA8 TXScenarioList_IndexOf }
function TXScenarioList.IndexOf(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to CountScenarios - 1 do
    if SameText(Name, TXScenario(FItems.Get(I)).FName) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $7A4EA8 }

procedure TXScenarioList.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXScenarioList.LoadFromBinFile(const FileName: AnsiString; Append: Boolean);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream, Append);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXScenarioList.SaveToTextFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileName <> '' then
  begin
    Parser := TOSWParserEx.Create;
    ToParserStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(FileName);
    Parser.Destroy;
  end;
end;

procedure TXScenarioList.LoadFromTextFile(const FileName: AnsiString; Append: Boolean);
var
  Parser: TOSWParserEx;
begin
  if FileStreamExists(FileName) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(FileName);
    if Parser.GetSection(0) <> nil then FromParserStruct(Parser.GetSection(0), Append);
    Parser.Destroy;
  end;
end;

// @unit-initialization $7A4F24
// @unit-finalization $7A4EF4
initialization
finalization
end.
