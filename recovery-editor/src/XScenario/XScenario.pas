unit XScenario;

interface

uses
  Classes, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWSerializer, XTypes, XStateMachine, XGroup, XCamera, XCameraTrack,
  XDateTimeManager;

type
  TXAction = class;
  TXActionCamera = class;
  TXActionCameraTrack = class;
  TXActionGroup = class;
  TXScenario = class;
  TXScenarioList = class;
  TXActionClass = class of TXAction;

  TXAction = class
  private
    FCanPlayImmediately: Boolean;
    FDeltaTime: Double;
    FScenario: TXScenario;
    FScenarioStateName: string;
    function GetPlayers: TObject;
    function GetProject: TObject;
    function GetScenarioList: TXScenarioList;
    function GetStateMachine: TXStateMachine;
    procedure SetDeltaTime(Value: Double);
    procedure SetScenario(AScenario: TXScenario);
  public
    constructor Create(AScenario: TXScenario); virtual;
    procedure Assign(Source: TXAction); virtual;
    procedure SaveToBinStream(Stream: TStream); virtual;
    procedure LoadFromBinStream(Stream: TStream); virtual;
    procedure FromParserStruct(AParserStruct: TOSWParserStruct); virtual;
    procedure ToParserStruct(AParserStruct: TOSWParserStruct); virtual;
    destructor Destroy; override;
    procedure DoPlay; virtual;
  published
    property DeltaTime: Double read FDeltaTime write SetDeltaTime;
    property Scenario: TXScenario read FScenario write SetScenario;
    property ScenarioStateName: string read FScenarioStateName write FScenarioStateName;
    property Players: TObject read GetPlayers;
    property Project: TObject read GetProject;
    property ScenarioList: TXScenarioList read GetScenarioList;
    property StateMachine: TXStateMachine read GetStateMachine;
    property CanPlayImmediately: Boolean read FCanPlayImmediately write FCanPlayImmediately;
  end;

  TXActionCamera = class(TXAction)
  private
    FCameraName: string;
    function GetCameraList: TXCameraList;
  public
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    procedure FromParserStruct(AParserStruct: TOSWParserStruct); override;
    procedure ToParserStruct(AParserStruct: TOSWParserStruct); override;
    procedure Assign(Source: TXAction); override;
    procedure DoPlay; override;
    property CameraList: TXCameraList read GetCameraList;
    property CameraName: string read FCameraName write FCameraName;
  end;

  TXActionCameraTrack = class(TXAction)
  private
    FCameraTrackName: string;
    function GetCameraTrackList: TXCameraTrackList;
    function GetCameraTrack: TXCameraTrack;
  public
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    procedure FromParserStruct(AParserStruct: TOSWParserStruct); override;
    procedure ToParserStruct(AParserStruct: TOSWParserStruct); override;
    procedure Assign(Source: TXAction); override;
    procedure DoPlay; override;
    property CameraTrackList: TXCameraTrackList read GetCameraTrackList;
    property CameraTrack: TXCameraTrack read GetCameraTrack;
    property CameraTrackName: string read FCameraTrackName write FCameraTrackName;
  end;

  TXActionGroup = class(TXAction)
  private
    FGroupName: string;
    FPlayerName: string;
    FSMStateName: string;
    FSMVariables: TStringList;
    FGREnabled: Boolean;
    FGRStateTargetObjectPlayerName: string;
    FGRStateTargetObjectGroupName: string;
    FGRStateTargetObjectCustomName: string;
    FGRStateTargetPosition: TOSWCoordinates;
    FGRStateTargetAngle: Single;
    FGRMinX: Single;
    FGRMinY: Single;
    FGROffsetX: Single;
    FGROffsetY: Single;
    FGRRandomOffset: Boolean;
    FGRAngle: Single;
    FGRPermitWidthReflection: Boolean;
    FGRPermitHeightReflection: Boolean;
    FGRMakeCollectingPoints: Boolean;
    FGRSmoothPointsEnd: Boolean;
    FGRSmoothPointsStart: Boolean;
    FGRUseArrowAngle: Boolean;
    FGRStretchFactor: Single;
    FGOGGridCols: Integer;
    FGOGNeedDefragmentation: Boolean;
    FGOGGridFormat: TXGridFormat;
    FGOGMinCols: Integer;
    FGOGMaxCols: Integer;
    FGRStretchBrushCols: Integer;
    FGRStretchBrushTrgPos: TAffineVector;
    FGRStretchBrushTrgAngle: Single;
    FGRStretchBrushHDir: TAffineVector;
    FGRStretchBrushTag: Integer;
    function GetGroup: TXGroup;
    function GetPlayer: TObject;
    function GetStateTargetObject: TObject;
  public
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    procedure FromParserStruct(AParserStruct: TOSWParserStruct); override;
    procedure ToParserStruct(AParserStruct: TOSWParserStruct); override;
    procedure Assign(Source: TXAction); override;
    constructor Create(AScenario: TXScenario); override;
    destructor Destroy; override;
    procedure DoPlay; override;
    procedure DoRecord(Group: TXGroup);
    property Group: TXGroup read GetGroup;
    property Player: TObject read GetPlayer;
    property StateTargetObject: TObject read GetStateTargetObject;
    property GOGGridCols: Integer read FGOGGridCols write FGOGGridCols;
    property GOGGridFormat: TXGridFormat read FGOGGridFormat write FGOGGridFormat;
    property GOGMaxCols: Integer read FGOGMaxCols write FGOGMaxCols;
    property GOGMinCols: Integer read FGOGMinCols write FGOGMinCols;
    property GOGNeedDefragmentation: Boolean read FGOGNeedDefragmentation write FGOGNeedDefragmentation;
    property GRAngle: Single read FGRAngle write FGRAngle;
    property GREnabled: Boolean read FGREnabled write FGREnabled;
    property GRMakeCollectingPoints: Boolean read FGRMakeCollectingPoints write FGRMakeCollectingPoints;
    property GRMinX: Single read FGRMinX write FGRMinX;
    property GRMinY: Single read FGRMinY write FGRMinY;
    property GROffsetX: Single read FGROffsetX write FGROffsetX;
    property GROffsetY: Single read FGROffsetY write FGROffsetY;
    property GroupName: string read FGroupName write FGroupName;
    property GRPermitHeightReflection: Boolean read FGRPermitHeightReflection write FGRPermitHeightReflection;
    property GRPermitWidthReflection: Boolean read FGRPermitWidthReflection write FGRPermitWidthReflection;
    property GRRandomOffset: Boolean read FGRRandomOffset write FGRRandomOffset;
    property GRSmoothPointsEnd: Boolean read FGRSmoothPointsEnd write FGRSmoothPointsEnd;
    property GRSmoothPointsStart: Boolean read FGRSmoothPointsStart write FGRSmoothPointsStart;
    property GRStateTargetAngle: Single read FGRStateTargetAngle write FGRStateTargetAngle;
    property GRStateTargetObjectCustomName: string read FGRStateTargetObjectCustomName write FGRStateTargetObjectCustomName;
    property GRStateTargetObjectGroupName: string read FGRStateTargetObjectGroupName write FGRStateTargetObjectGroupName;
    property GRStateTargetObjectPlayerName: string read FGRStateTargetObjectPlayerName write FGRStateTargetObjectPlayerName;
    property GRStateTargetPosition: TOSWCoordinates read FGRStateTargetPosition write FGRStateTargetPosition;
    property GRStretchBrushCols: Integer read FGRStretchBrushCols write FGRStretchBrushCols;
    property GRStretchBrushHDir: TAffineVector read FGRStretchBrushHDir write FGRStretchBrushHDir;
    property GRStretchBrushTag: Integer read FGRStretchBrushTag write FGRStretchBrushTag;
    property GRStretchBrushTrgAngle: Single read FGRStretchBrushTrgAngle write FGRStretchBrushTrgAngle;
    property GRStretchBrushTrgPos: TAffineVector read FGRStretchBrushTrgPos write FGRStretchBrushTrgPos;
    property GRStretchFactor: Single read FGRStretchFactor write FGRStretchFactor;
    property GRUseArrowAngle: Boolean read FGRUseArrowAngle write FGRUseArrowAngle;
    property PlayerName: string read FPlayerName write FPlayerName;
    property SMStateName: string read FSMStateName write FSMStateName;
    property SMVariables: TStringList read FSMVariables write FSMVariables;
  end;

  TXScenarioProgressMode = (spmNone, spmRecording, spmPlaying);

  TXScenario = class
  private
    FActions: TPersistentObjectList;
    FScenarioList: TXScenarioList;
    FScenarioName: string;
    FRecordingAction: Boolean;
    FDeltaTime: Double;
    FScenarioProgressMode: TXScenarioProgressMode;
    FPlayingActionIndex: Integer;
    function GetPlayers: TObject;
    function GetProject: TObject;
    function GetStateMachine: TXStateMachine;
    procedure SetScenarioProgressMode(AScenarioProgressMode: TXScenarioProgressMode);
    procedure SetPlayingActionIndex(Value: Integer);
    function GetPlayingAction: TXAction;
    function GetPlayingPercent: Integer;
    function GetDateTimeManager: TXDateTimeManager;
    function GetAction(Index: Integer): TXAction;
  public
    procedure SaveToBinStream(Stream: TStream);
    procedure LoadFromBinStream(Stream: TStream; Append: Boolean);
    procedure ToParserStruct(AParserStruct: TOSWParserStruct);
    procedure FromParserStruct(AParserStruct: TOSWParserStruct; Append: Boolean);
    constructor Create(AScenarioList: TXScenarioList);
    destructor Destroy; override;
    procedure DoProgress(const ProgressTime: TProgressTimes);
    procedure BeginRecordingActionGroup(Group: TXGroup);
    procedure EndRecordingAction;
    procedure BeginRecordingScenario;
    procedure ContinueRecordingScenario;
    procedure EndRecordingScenario;
    procedure BeginPlayingScenario;
    procedure ContinuePlayingScenario;
    procedure EndPlayingScenario;
    procedure PlayScenarioImmediately;
    function AddAction(AClass: TXActionClass): TXAction;
    procedure DeleteAction(Index: Integer);
    function InsertAction(Index: Integer; AActionClass: TXActionClass): TXAction;
    function CountActions: Integer;
    procedure ClearActions;
    function IndexOf(AAction: TXAction): Integer;
    procedure DoOffsetDeltaTime(AFrom, ATo: Integer; ADelta: Double);
    procedure SaveToTextFile(const S: string);
    procedure LoadFromTextFile(const S: string; Append: Boolean);
    property Action[Index: Integer]: TXAction read GetAction;
    property Actions: TPersistentObjectList read FActions write FActions;
  published
    property ScenarioList: TXScenarioList read FScenarioList write FScenarioList;
    property ScenarioName: string read FScenarioName write FScenarioName;
    property RecordingAction: Boolean read FRecordingAction;
    property DeltaTime: Double read FDeltaTime;
    property ScenarioProgressMode: TXScenarioProgressMode read FScenarioProgressMode write SetScenarioProgressMode;
    property Players: TObject read GetPlayers;
    property Project: TObject read GetProject;
    property StateMachine: TXStateMachine read GetStateMachine;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
    property PlayingActionIndex: Integer read FPlayingActionIndex write SetPlayingActionIndex;
    property PlayingAction: TXAction read GetPlayingAction;
    property PlayingPercent: Integer read GetPlayingPercent;
  end;

  TXScenarioList = class
  private
    FScenarios: TPersistentObjectList;
    FPlayers: TObject;
    FStateMachine: TXStateMachine;
    FCurrentScenarioIndex: Integer;
    FOnCurrentScenarioPlayingActionEvent: TNotifyEvent;
    FOnCurrentScenarioRecordingActionEvent: TNotifyEvent;
    function GetProject: TObject;
    function GetDateTimeManager: TXDateTimeManager;
    function GetCurrentScenario: TXScenario;
    procedure SetCurrentScenario(AScenario: TXScenario);
    function GetCurrentScenarioIndex: Integer;
    procedure SetCurrentScenarioIndex(Index: Integer);
    function GetCurrentScenarioName: string;
    procedure SetCurrentScenarioName(const Name: string);
    function GetCurrentScenarioProgressMode: TXScenarioProgressMode;
    procedure SetCurrentScenarioProgressMode(AScenarioProgressMode: TXScenarioProgressMode);
    function GetScenario(Index: Integer): TXScenario;
    procedure SetStateMachine(AStateMachine: TXStateMachine);
  public
    procedure BeforeCurrentScenarioChange;
    procedure SaveToBinStream(Stream: TStream);
    procedure LoadFromBinStream(Stream: TStream; Append: Boolean);
    procedure FromParserStruct(AParserStruct: TOSWParserStruct; Append: Boolean);
    procedure ToParserStruct(AParserStruct: TOSWParserStruct);
    constructor Create(ThePlayers: TObject);
    destructor Destroy; override;
    procedure DoProgress(const ProgressTime: TProgressTimes);
    function AddScenario: TXScenario;
    function RemoveScenario(AScenario: TXScenario): Integer;
    function CountScenarios: Integer;
    procedure ClearScenarios;
    function IndexOf(AScenario: TXScenario): Integer; overload;
    function IndexOf(const Name: string): Integer; overload;
    procedure SaveToTextFile(const S: string);
    procedure LoadFromTextFile(const S: string; Append: Boolean);
    property Scenario[Index: Integer]: TXScenario read GetScenario;
    property Scenarios: TPersistentObjectList read FScenarios write FScenarios;
  published
    property StateMachine: TXStateMachine read FStateMachine write SetStateMachine;
    property Players: TObject read FPlayers;
    property Project: TObject read GetProject;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
    property CurrentScenario: TXScenario read GetCurrentScenario write SetCurrentScenario;
    property CurrentScenarioIndex: Integer read GetCurrentScenarioIndex write SetCurrentScenarioIndex;
    property CurrentScenarioName: string read GetCurrentScenarioName write SetCurrentScenarioName;
    property CurrentScenarioProgressMode: TXScenarioProgressMode read GetCurrentScenarioProgressMode write SetCurrentScenarioProgressMode;
    property OnCurrentScenarioPlayingActionEvent: TNotifyEvent read FOnCurrentScenarioPlayingActionEvent write FOnCurrentScenarioPlayingActionEvent;
    property OnCurrentScenarioRecordingActionEvent: TNotifyEvent read FOnCurrentScenarioRecordingActionEvent write FOnCurrentScenarioRecordingActionEvent;
  end;

implementation

uses
  SysUtils, OSWApplicationFileIO, OSWGeometry, XMisc, XProject, XPlayer, XGameObject, XGameObjectsGrid;

function TXAction.GetPlayers: TObject;
begin
  if FScenario <> nil then
    Result := FScenario.GetPlayers
  else
    Result := nil;
end;

function TXAction.GetProject: TObject;
begin
  if FScenario <> nil then
    Result := FScenario.GetProject
  else
    Result := nil;
end;

function TXAction.GetScenarioList: TXScenarioList;
begin
  if FScenario <> nil then
    Result := FScenario.ScenarioList
  else
    Result := nil;
end;

function TXAction.GetStateMachine: TXStateMachine;
begin
  if FScenario <> nil then
    Result := FScenario.GetStateMachine
  else
    Result := nil;
end;

procedure TXAction.SetDeltaTime(Value: Double);
begin
  FDeltaTime := Value;
end;

procedure TXAction.SetScenario(AScenario: TXScenario);
begin
  FScenario := AScenario;
end;

procedure TXAction.SaveToBinStream(Stream: TStream);
begin
  if Stream = nil then
    Exit;
  Stream.Write(FDeltaTime, 8);
  SaveStrStream(Stream, FScenarioStateName);
  Stream.Write(FCanPlayImmediately, 1);
end;

procedure TXAction.LoadFromBinStream(Stream: TStream);
begin
  if Stream = nil then
    Exit;
  Stream.Read(FDeltaTime, 8);
  FScenarioStateName := LoadStrStream(Stream);
  Stream.Read(FCanPlayImmediately, 1);
end;

procedure TXAction.FromParserStruct(AParserStruct: TOSWParserStruct);
begin
  FDeltaTime := AParserStruct.ReadAsDouble('DeltaTime', 0);
  FScenarioStateName := AParserStruct.ReadAsString('ScenarioStateName', '');
  FCanPlayImmediately := AParserStruct.ReadAsBoolean('CanPlayImmediately', False);
end;

procedure TXAction.ToParserStruct(AParserStruct: TOSWParserStruct);
begin
  AParserStruct.WriteAsDouble('DeltaTime', FDeltaTime);
  AParserStruct.WriteAsString('ScenarioStateName', FScenarioStateName);
  AParserStruct.ReadAsBoolean('CanPlayImmediately', FCanPlayImmediately);
end;

constructor TXAction.Create(AScenario: TXScenario);
begin
  FDeltaTime := 0;
  FScenario := AScenario;
  FScenarioStateName := '';
  FCanPlayImmediately := True;
end;

destructor TXAction.Destroy;
begin
  inherited Destroy;
end;

procedure TXAction.Assign(Source: TXAction);
begin
  if Source = nil then
    Exit;
  FDeltaTime := Source.FDeltaTime;
  FScenarioStateName := Source.FScenarioStateName;
end;

procedure TXAction.DoPlay;
begin
  if (StateMachine <> nil) and (Length(FScenarioStateName) > 0) then
  begin
    StateMachine.Owner := Self;
    StateMachine.ExecuteState(FScenarioStateName);
  end;
end;

function TXActionCameraTrack.GetCameraTrackList: TXCameraTrackList;
begin
  if Project <> nil then
    Result := TXProject(TXProject).CameraTrackList
  else
    Result := nil;
end;

function TXActionCameraTrack.GetCameraTrack: TXCameraTrack;
begin
  if CameraTrackList <> nil then
    Result := CameraTrackList.Get(FCameraTrackName)
  else
    Result := nil;
end;

procedure TXActionCameraTrack.SaveToBinStream(Stream: TStream);
begin
  if Stream = nil then
    Exit;
  inherited SaveToBinStream(Stream);
  SaveStrStream(Stream, FCameraTrackName);
end;

procedure TXActionCameraTrack.LoadFromBinStream(Stream: TStream);
begin
  if Stream = nil then
    Exit;
  inherited LoadFromBinStream(Stream);
  FCameraTrackName := LoadStrStream(Stream);
end;

procedure TXActionCameraTrack.FromParserStruct(AParserStruct: TOSWParserStruct);
begin
  inherited FromParserStruct(AParserStruct);
  FCameraTrackName := AParserStruct.ReadAsString('CameraTrackName', '');
end;

procedure TXActionCameraTrack.ToParserStruct(AParserStruct: TOSWParserStruct);
begin
  inherited ToParserStruct(AParserStruct);
  AParserStruct.WriteAsString('CameraTrackName', FCameraTrackName);
end;

procedure TXActionCameraTrack.Assign(Source: TXAction);
begin
  inherited Assign(Source);
  if Source is TXActionCameraTrack then
    FCameraTrackName := TXActionCameraTrack(Source).FCameraTrackName;
end;

procedure TXActionCameraTrack.DoPlay;
var
  Track: TXCameraTrack;
begin
  Track := CameraTrack;
  if (CameraTrackList <> nil) and (Track <> nil) then
  begin
    Track.CurrentTrackPointIndex := 0;
    if Track.MovementMode = mmNone then
      Track.MovementMode := mmDoTrackOnce;
    CameraTrackList.CurrentTrackName := FCameraTrackName;
    CameraTrackList.Enable := True;
  end;
  inherited DoPlay;
end;

function TXActionCamera.GetCameraList: TXCameraList;
begin
  if Project <> nil then
    Result := TXProject(Project).CameraList
  else
    Result := nil;
end;

procedure TXActionCamera.SaveToBinStream(Stream: TStream);
begin
  if Stream = nil then
    Exit;
  inherited SaveToBinStream(Stream);
  SaveStrStream(Stream, FCameraName);
end;

procedure TXActionCamera.LoadFromBinStream(Stream: TStream);
begin
  if Stream = nil then
    Exit;
  inherited LoadFromBinStream(Stream);
  FCameraName := LoadStrStream(Stream);
end;

procedure TXActionCamera.FromParserStruct(AParserStruct: TOSWParserStruct);
begin
  inherited FromParserStruct(AParserStruct);
  FCameraName := AParserStruct.ReadAsString('CameraName', '');
end;

procedure TXActionCamera.ToParserStruct(AParserStruct: TOSWParserStruct);
begin
  inherited ToParserStruct(AParserStruct);
  AParserStruct.WriteAsString('CameraName', FCameraName);
end;

procedure TXActionCamera.Assign(Source: TXAction);
begin
  inherited Assign(Source);
  if Source is TXActionCamera then
    FCameraName := TXActionCamera(Source).FCameraName;
end;

procedure TXActionCamera.DoPlay;
begin
  if CameraList <> nil then
    CameraList.SetCurrentCamera(ShortString(FCameraName));
  inherited DoPlay;
end;

function TXActionGroup.GetGroup: TXGroup;
var
  GroupPlayer: TXPlayer;
begin
  GroupPlayer := TXPlayer(Player);
  if GroupPlayer <> nil then
    Result := GroupPlayer.Groups.GetGroupByName(FGroupName)
  else
    Result := nil;
end;

function TXActionGroup.GetPlayer: TObject;
begin
  if Players <> nil then
    Result := TXPlayers(Players).GetPlayerByName(FPlayerName)
  else
    Result := nil;
end;

function TXActionGroup.GetStateTargetObject: TObject;
var
  Player: TXPlayer;
begin
  Result := nil;
  if Length(FGRStateTargetObjectPlayerName) <= 0 then
    Exit;
  if Players = nil then
    Exit;
  Player := TXPlayers(Players).GetPlayerByName(FGRStateTargetObjectPlayerName);
  if Player = nil then
    Exit;
  if Length(FGRStateTargetObjectGroupName) > 0 then
    Result := TXGroups(Player.Groups).GetGroupByName(FGRStateTargetObjectGroupName)
  else if Length(FGRStateTargetObjectCustomName) > 0 then
    Result := Player.GetGameObjectByCustomName(FGRStateTargetObjectCustomName);
end;

procedure TXActionGroup.SaveToBinStream(Stream: TStream);
var
  I, N: Integer;
begin
  if Stream = nil then
    Exit;
  inherited SaveToBinStream(Stream);
  SaveStrStream(Stream, FGroupName);
  SaveStrStream(Stream, FPlayerName);
  SaveStrStream(Stream, FSMStateName);
  N := FSMVariables.Count;
  Stream.Write(N, 4);
  for I := 0 to FSMVariables.Count - 1 do
    SaveStrStream(Stream, FSMVariables[I]);
  Stream.Write(FGREnabled, 1);
  SaveStrStream(Stream, FGRStateTargetObjectPlayerName);
  SaveStrStream(Stream, FGRStateTargetObjectGroupName);
  SaveStrStream(Stream, FGRStateTargetObjectCustomName);
  Stream.Write(FGRStateTargetPosition.AsVector, 16);
  Stream.Write(FGRMinX, 4);
  Stream.Write(FGRMinY, 4);
  Stream.Write(FGROffsetX, 4);
  Stream.Write(FGROffsetY, 4);
  Stream.Write(FGRRandomOffset, 1);
  Stream.Write(FGRAngle, 4);
  Stream.Write(FGRPermitWidthReflection, 1);
  Stream.Write(FGRPermitHeightReflection, 1);
  Stream.Write(FGRSmoothPointsEnd, 1);
  Stream.Write(FGRSmoothPointsStart, 1);
  Stream.Write(FGRUseArrowAngle, 1);
  Stream.Write(FGOGNeedDefragmentation, 1);
  Stream.Write(FGOGGridFormat, 1);
  Stream.Write(FGOGMinCols, 4);
  Stream.Write(FGOGMaxCols, 4);
  Stream.Write(FGOGGridCols, 4);
  Stream.Write(FGRStateTargetAngle, 4);
  Stream.Write(FGRMakeCollectingPoints, 1);
  Stream.Write(FGRStretchFactor, 4);
  Stream.Write(FGRStretchBrushCols, 4);
  Stream.Write(FGRStretchBrushTrgPos, 12);
  Stream.Write(FGRStretchBrushTrgAngle, 4);
  Stream.Write(FGRStretchBrushHDir, 12);
  Stream.Write(FGRStretchBrushTag, 4);
end;

procedure TXActionGroup.LoadFromBinStream(Stream: TStream);
var
  Variable: string;
  VariablesCount, I: Integer;
  Position: TVector;
begin
  if Stream = nil then
    Exit;
  inherited LoadFromBinStream(Stream);
  FGroupName := LoadStrStream(Stream);
  FPlayerName := LoadStrStream(Stream);
  FSMStateName := LoadStrStream(Stream);
  Stream.Read(VariablesCount, 4);
  FSMVariables.Clear;
  for I := 0 to VariablesCount - 1 do
  begin
    Variable := LoadStrStream(Stream);
    FSMVariables.Add(Variable);
  end;
  Stream.Read(FGREnabled, 1);
  FGRStateTargetObjectPlayerName := LoadStrStream(Stream);
  FGRStateTargetObjectGroupName := LoadStrStream(Stream);
  FGRStateTargetObjectCustomName := LoadStrStream(Stream);
  Stream.Read(Position, 16);
  FGRStateTargetPosition.DirectVector := Position;
  Stream.Read(FGRMinX, 4);
  Stream.Read(FGRMinY, 4);
  Stream.Read(FGROffsetX, 4);
  Stream.Read(FGROffsetY, 4);
  Stream.Read(FGRRandomOffset, 1);
  Stream.Read(FGRAngle, 4);
  Stream.Read(FGRPermitWidthReflection, 1);
  Stream.Read(FGRPermitHeightReflection, 1);
  Stream.Read(FGRSmoothPointsEnd, 1);
  Stream.Read(FGRSmoothPointsStart, 1);
  Stream.Read(FGRUseArrowAngle, 1);
  Stream.Read(FGOGNeedDefragmentation, 1);
  Stream.Read(FGOGGridFormat, 1);
  Stream.Read(FGOGMinCols, 4);
  Stream.Read(FGOGMaxCols, 4);
  Stream.Read(FGOGGridCols, 4);
  Stream.Read(FGRStateTargetAngle, 4);
  Stream.Read(FGRMakeCollectingPoints, 1);
  Stream.Read(FGRStretchFactor, 4);
  Stream.Read(FGRStretchBrushCols, 4);
  Stream.Read(FGRStretchBrushTrgPos, 12);
  Stream.Read(FGRStretchBrushTrgAngle, 4);
  Stream.Read(FGRStretchBrushHDir, 12);
  Stream.Read(FGRStretchBrushTag, 4);
end;

procedure TXActionGroup.FromParserStruct(AParserStruct: TOSWParserStruct);
begin
  inherited FromParserStruct(AParserStruct);
  FGroupName := AParserStruct.ReadAsString('GroupName', '');
  FPlayerName := AParserStruct.ReadAsString('PlayerName', '');
  FSMStateName := AParserStruct.ReadAsString('SMStateName', '');
  AParserStruct.ReadAsStrings('SMVariables', FSMVariables, False);
  FGREnabled := AParserStruct.ReadAsBoolean('GREnabled', False);
  FGRStateTargetObjectPlayerName := AParserStruct.ReadAsString('GRStateTargetObjectPlayerName', '');
  FGRStateTargetObjectGroupName := AParserStruct.ReadAsString('GRStateTargetObjectGroupName', '');
  FGRStateTargetObjectCustomName := AParserStruct.ReadAsString('GRStateTargetObjectCustomName', '');
  FGRStateTargetPosition.AsVector := AParserStruct.ReadAsVector('GRStateTargetPosition', NullHmgVector, 4);
  FGRMinX := AParserStruct.ReadAsSingle('GRMinX', 0);
  FGRMinY := AParserStruct.ReadAsSingle('GRMinY', 0);
  FGROffsetX := AParserStruct.ReadAsSingle('GROffsetX', 0);
  FGROffsetY := AParserStruct.ReadAsSingle('GROffsetY', 0);
  FGRRandomOffset := AParserStruct.ReadAsBoolean('GRRandomOffset', False);
  FGRAngle := AParserStruct.ReadAsSingle('GRAngle', 0);
  FGRPermitWidthReflection := AParserStruct.ReadAsBoolean('GRPermitWidthReflection', False);
  FGRPermitHeightReflection := AParserStruct.ReadAsBoolean('GRPermitHeightReflection', False);
  FGRSmoothPointsEnd := AParserStruct.ReadAsBoolean('GRSmoothPointsEnd', False);
  FGRSmoothPointsStart := AParserStruct.ReadAsBoolean('GRSmoothPointsStart', False);
  FGRUseArrowAngle := AParserStruct.ReadAsBoolean('GRUseArrowAngle', False);
  FGOGNeedDefragmentation := AParserStruct.ReadAsBoolean('GOGNeedDefragmentation', False);
  FGOGGridFormat := TXGridFormat(AParserStruct.ReadAsInteger('GOGGridFormat', 0));
  FGOGMinCols := AParserStruct.ReadAsInteger('GOGMinCols', 0);
  FGOGMaxCols := AParserStruct.ReadAsInteger('GOGMaxCols', 0);
  FGOGGridCols := AParserStruct.ReadAsInteger('GOGGridCols', 0);
  FGRStateTargetAngle := AParserStruct.ReadAsSingle('GRStateTargetAngle', 0);
  FGRMakeCollectingPoints := AParserStruct.ReadAsBoolean('GRMakeCollectingPoints', False);
  FGRStretchFactor := AParserStruct.ReadAsSingle('GRStretchFactor', 0);
  FGRStretchBrushCols := AParserStruct.ReadAsInteger('GRStretchBrushCols', 0);
  FGRStretchBrushTrgPos := AParserStruct.ReadAsAffineVector('GRStretchBrushTrgPos', NullVector, 3);
  FGRStretchBrushTrgAngle := AParserStruct.ReadAsSingle('GRStretchBrushTrgAngle', 0);
  FGRStretchBrushHDir := AParserStruct.ReadAsAffineVector('GRStretchBrushHDir', NullVector, 3);
  FGRStretchBrushTag := AParserStruct.ReadAsInteger('GRStretchBrushTag', 0);
end;

procedure TXActionGroup.ToParserStruct(AParserStruct: TOSWParserStruct);
begin
  inherited ToParserStruct(AParserStruct);
  AParserStruct.WriteAsString('GroupName', FGroupName);
  AParserStruct.WriteAsString('PlayerName', FPlayerName);
  AParserStruct.WriteAsString('SMStateName', FSMStateName);
  AParserStruct.WriteAsStrings('SMVariables', FSMVariables, False);
  AParserStruct.WriteAsBoolean('GREnabled', FGREnabled);
  AParserStruct.WriteAsString('GRStateTargetObjectPlayerName', FGRStateTargetObjectPlayerName);
  AParserStruct.WriteAsString('GRStateTargetObjectGroupName', FGRStateTargetObjectGroupName);
  AParserStruct.WriteAsString('GRStateTargetObjectCustomName', FGRStateTargetObjectCustomName);
  AParserStruct.WriteAsVector('GRStateTargetPosition', FGRStateTargetPosition.AsVector, 4);
  AParserStruct.WriteAsSingle('GRMinX', FGRMinX);
  AParserStruct.WriteAsSingle('GRMinY', FGRMinY);
  AParserStruct.WriteAsSingle('GROffsetX', FGROffsetX);
  AParserStruct.WriteAsSingle('GROffsetY', FGROffsetY);
  AParserStruct.WriteAsBoolean('GRRandomOffset', FGRRandomOffset);
  AParserStruct.WriteAsSingle('GRAngle', FGRAngle);
  AParserStruct.WriteAsBoolean('GRPermitWidthReflection', FGRPermitWidthReflection);
  AParserStruct.WriteAsBoolean('GRPermitHeightReflection', FGRPermitHeightReflection);
  AParserStruct.WriteAsBoolean('GRSmoothPointsEnd', FGRSmoothPointsEnd);
  AParserStruct.WriteAsBoolean('GRSmoothPointsStart', FGRSmoothPointsStart);
  AParserStruct.WriteAsBoolean('GRUseArrowAngle', FGRUseArrowAngle);
  AParserStruct.WriteAsBoolean('GOGNeedDefragmentation', FGOGNeedDefragmentation);
  AParserStruct.WriteAsInteger('GOGGridFormat', Integer(FGOGGridFormat));
  AParserStruct.WriteAsInteger('GOGMinCols', FGOGMinCols);
  AParserStruct.WriteAsInteger('GOGMaxCols', FGOGMaxCols);
  AParserStruct.WriteAsInteger('GOGGridCols', FGOGGridCols);
  AParserStruct.WriteAsSingle('GRStateTargetAngle', FGRStateTargetAngle);
  AParserStruct.WriteAsBoolean('GRMakeCollectingPoints', FGRMakeCollectingPoints);
  AParserStruct.WriteAsSingle('GRStretchFactor', FGRStretchFactor);
  AParserStruct.WriteAsInteger('GRStretchBrushCols', FGRStretchBrushCols);
  AParserStruct.WriteAsAffineVector('GRStretchBrushTrgPos', FGRStretchBrushTrgPos, 3);
  AParserStruct.WriteAsSingle('GRStretchBrushTrgAngle', FGRStretchBrushTrgAngle);
  AParserStruct.WriteAsAffineVector('GRStretchBrushHDir', FGRStretchBrushHDir, 3);
  AParserStruct.WriteAsInteger('GRStretchBrushTag', FGRStretchBrushTag);
end;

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
    FGRStateTargetPosition.AsVector := TXActionGroup(Source).FGRStateTargetPosition.AsVector;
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

constructor TXActionGroup.Create(AScenario: TXScenario);
begin
  inherited Create(AScenario);
  FSMVariables := TStringList.Create;
  FGRStateTargetPosition := TOSWCoordinates.Create(nil);
end;

destructor TXActionGroup.Destroy;
begin
  FSMVariables.Free;
  FGRStateTargetPosition.Free;
  inherited Destroy;
end;

procedure TXActionGroup.DoPlay;
var
  RecordedGroup: TXGroup;
  Position: TAffineVector;
begin
  RecordedGroup := Group;
  if RecordedGroup <> nil then
  begin
    Position := FGRStateTargetPosition.GetAsAffineVector;
    RecordedGroup.SwitchToState(FSMStateName, StateTargetObject, Position);
    RecordedGroup.Enabled := FGREnabled;
    RecordedGroup.MinX := FGRMinX;
    RecordedGroup.MinY := FGRMinY;
    RecordedGroup.OffsetX := FGROffsetX;
    RecordedGroup.OffsetY := FGROffsetY;
    RecordedGroup.RandomOffset := FGRRandomOffset;
    RecordedGroup.Angle := FGRAngle;
    RecordedGroup.PermitWidthReflection := FGRPermitWidthReflection;
    RecordedGroup.PermitHeightReflection := FGRPermitHeightReflection;
    RecordedGroup.SmoothPointsEnd := FGRSmoothPointsEnd;
    RecordedGroup.SmoothPointsStart := FGRSmoothPointsStart;
    RecordedGroup.UseArrowAngle := FGRUseArrowAngle;
    RecordedGroup.GameObjectsGrid.NeedDefragmentation := FGOGNeedDefragmentation;
    RecordedGroup.GameObjectsGrid.GridFormat := FGOGGridFormat;
    RecordedGroup.GameObjectsGrid.MinCols := FGOGMinCols;
    RecordedGroup.GameObjectsGrid.MaxCols := FGOGMaxCols;
    RecordedGroup.GameObjectsGrid.GridColsChanged := FGOGGridCols;
    RecordedGroup.StateTargetAngle := FGRStateTargetAngle;
    RecordedGroup.MakeCollectingPoints := FGRMakeCollectingPoints;
    RecordedGroup.StretchFactor := FGRStretchFactor;
    RecordedGroup.StretchBrushCols := FGRStretchBrushCols;
    RecordedGroup.StretchBrushTrgPos := FGRStretchBrushTrgPos;
    RecordedGroup.StretchBrushTrgAngle := FGRStretchBrushTrgAngle;
    RecordedGroup.StretchBrushHDir := FGRStretchBrushHDir;
    RecordedGroup.StretchBrushTag := FGRStretchBrushTag;
    RecordedGroup.GameObjectsGrid.Rebuild;
    RecordedGroup.StateMachineEvaluate;
  end;
  inherited DoPlay;
end;

procedure TXActionGroup.DoRecord(Group: TXGroup);
var
  Target: TObject;
begin
  if Group = nil then
    Exit;
  FGroupName := Group.Name;
  FPlayerName := Group.GetPlayerName;
  FSMStateName := Group.StateMachine.GetCurrentStateName;
  Group.StateMachine.FStack.AssignTo(FSMVariables);
  FGREnabled := Group.Enabled;
  Target := Group.StateTargetObject;
  if Target is TXGroup then
  begin
    FGRStateTargetObjectCustomName := '';
    FGRStateTargetObjectPlayerName := TXGroup(Group.StateTargetObject).GetPlayerName;
    FGRStateTargetObjectGroupName := TXGroup(Group.StateTargetObject).Name;
  end
  else if Target is TXGameObject then
  begin
    FGRStateTargetObjectGroupName := '';
    FGRStateTargetObjectPlayerName := TXGameObject(Group.StateTargetObject).GetPlayerName;
    FGRStateTargetObjectCustomName := TXGameObject(Group.StateTargetObject).GetCustomName;
  end
  else
  begin
    FGRStateTargetObjectPlayerName := '';
    FGRStateTargetObjectGroupName := '';
    FGRStateTargetObjectCustomName := '';
  end;
  FGRStateTargetPosition.AsVector := Group.StateTargetPosition.AsVector;
  FGRMinX := Group.MinX;
  FGRMinY := Group.MinY;
  FGROffsetX := Group.OffsetX;
  FGROffsetY := Group.OffsetY;
  FGRRandomOffset := Group.RandomOffset;
  FGRAngle := Group.Angle;
  FGRPermitWidthReflection := Group.PermitWidthReflection;
  FGRPermitHeightReflection := Group.PermitHeightReflection;
  FGRSmoothPointsEnd := Group.SmoothPointsEnd;
  FGRSmoothPointsStart := Group.SmoothPointsStart;
  FGRUseArrowAngle := Group.UseArrowAngle;
  FGOGNeedDefragmentation := Group.GameObjectsGrid.NeedDefragmentation;
  FGOGGridFormat := Group.GameObjectsGrid.GridFormat;
  FGOGMinCols := Group.GameObjectsGrid.MinCols;
  FGOGMaxCols := Group.GameObjectsGrid.MaxCols;
  FGOGGridCols := Group.GameObjectsGrid.Width;
  FGRStateTargetAngle := Group.StateTargetAngle;
  FGRMakeCollectingPoints := Group.MakeCollectingPoints;
  FGRStretchFactor := Group.StretchFactor;
  FGRStretchBrushCols := Group.StretchBrushCols;
  FGRStretchBrushTrgPos := Group.StretchBrushTrgPos;
  FGRStretchBrushTrgAngle := Group.StretchBrushTrgAngle;
  FGRStretchBrushHDir := Group.StretchBrushHDir;
  FGRStretchBrushTag := Group.StretchBrushTag;
end;

function TXScenario.GetPlayers: TObject;
begin
  if FScenarioList <> nil then
    Result := FScenarioList.FPlayers
  else
    Result := nil;
end;

function TXScenario.GetProject: TObject;
begin
  if FScenarioList <> nil then
    Result := FScenarioList.GetProject
  else
    Result := nil;
end;

function TXScenario.GetStateMachine: TXStateMachine;
begin
  if FScenarioList <> nil then
    Result := FScenarioList.FStateMachine
  else
    Result := nil;
end;

procedure TXScenario.SetScenarioProgressMode(AScenarioProgressMode: TXScenarioProgressMode);
begin
  FScenarioProgressMode := AScenarioProgressMode;
  FRecordingAction := False;
end;

procedure TXScenario.SetPlayingActionIndex(Value: Integer);
begin
  if (Value >= 0) and (Value < CountActions) then
    FPlayingActionIndex := Value;
end;

function TXScenario.GetPlayingAction: TXAction;
begin
  if (FPlayingActionIndex >= 0) and (FPlayingActionIndex < CountActions) then
    Result := Action[FPlayingActionIndex]
  else
    Result := nil;
end;

function TXScenario.GetPlayingPercent: Integer;
begin
  Result := Round(100 / CountActions * FPlayingActionIndex);
end;

function TXScenario.GetDateTimeManager: TXDateTimeManager;
begin
  if FScenarioList <> nil then
    Result := FScenarioList.GetDateTimeManager
  else
    Result := nil;
end;

function TXScenario.GetAction(Index: Integer): TXAction;
begin
  Result := TXAction(FActions.Get(Index));
end;

procedure TXScenario.SaveToBinStream(Stream: TStream);
var
  I: Integer;
begin
  if Stream = nil then
    Exit;
  SaveStrStream(Stream, FScenarioName);
  I := CountActions;
  Stream.Write(I, 4);
  for I := 0 to CountActions - 1 do
  begin
    SaveStrStream(Stream, string(Action[I].ClassName));
    Action[I].SaveToBinStream(Stream);
  end;
  Stream.Write(FRecordingAction, 1);
  Stream.Write(FDeltaTime, 8);
  Stream.Write(FScenarioProgressMode, 1);
  Stream.Write(FPlayingActionIndex, 4);
end;

procedure TXScenario.LoadFromBinStream(Stream: TStream; Append: Boolean);
var
  ActionsCount, I: Integer;
  ActionName: string;
begin
  if Stream = nil then
    Exit;
  if not Append then
    ClearActions;
  FScenarioName := LoadStrStream(Stream);
  Stream.Read(ActionsCount, 4);
  for I := 0 to ActionsCount - 1 do
  begin
    ActionName := LoadStrStream(Stream);
    if SameText(ActionName, 'TXAction') then
      AddAction(TXAction).LoadFromBinStream(Stream)
    else if SameText(ActionName, 'TXActionCamera') then
      AddAction(TXActionCamera).LoadFromBinStream(Stream)
    else if SameText(ActionName, 'TXActionCameraTrack') then
      AddAction(TXActionCameraTrack).LoadFromBinStream(Stream)
    else if SameText(ActionName, 'TXActionGroup') then
      AddAction(TXActionGroup).LoadFromBinStream(Stream);
  end;
  Stream.Read(FRecordingAction, 1);
  Stream.Read(FDeltaTime, 8);
  Stream.Read(FScenarioProgressMode, 1);
  Stream.Read(FPlayingActionIndex, 4);
end;

procedure TXScenario.ToParserStruct(AParserStruct: TOSWParserStruct);
var
  I: Integer;
  ActionsStruct, ActionStruct: TOSWParserStruct;
begin
  AParserStruct.WriteAsString('ScenarioName', FScenarioName);
  ActionsStruct := AParserStruct.AddChild('Actions');
  for I := 0 to CountActions - 1 do
  begin
    ActionStruct := ActionsStruct.AddChild('*');
    ActionStruct.WriteAsString('ClassName', Action[I].ClassName);
    Action[I].ToParserStruct(ActionStruct);
  end;
end;

procedure TXScenario.FromParserStruct(AParserStruct: TOSWParserStruct; Append: Boolean);
var
  ActionsStruct, ActionStruct: TOSWParserStruct;
  I: Integer;
  ActionName: string;
begin
  if not Append then
    ClearActions;
  FScenarioName := AParserStruct.ReadAsString('ScenarioName', '');
  ActionsStruct := AParserStruct.Child['Actions'];
  if ActionsStruct <> nil then
    for I := 0 to ActionsStruct.Count - 1 do
    begin
      ActionStruct := ActionsStruct.ChildByIndex[I];
      ActionName := ActionStruct.ReadAsString('ClassName', '');
      if SameText(ActionName, 'TXAction') then
        AddAction(TXAction).FromParserStruct(ActionStruct)
      else if SameText(ActionName, 'TXActionCamera') then
        AddAction(TXActionCamera).FromParserStruct(ActionStruct)
      else if SameText(ActionName, 'TXActionCameraTrack') then
        AddAction(TXActionCameraTrack).FromParserStruct(ActionStruct)
      else if SameText(ActionName, 'TXActionGroup') then
        AddAction(TXActionGroup).FromParserStruct(ActionStruct);
    end;
end;

constructor TXScenario.Create(AScenarioList: TXScenarioList);
begin
  FActions := TPersistentObjectList.Create;
  FScenarioList := AScenarioList;
  FScenarioName := '';
  FDeltaTime := 0;
  FScenarioProgressMode := spmNone;
  FPlayingActionIndex := 0;
  FRecordingAction := False;
end;

destructor TXScenario.Destroy;
begin
  ClearActions;
  FActions.Free;
  inherited Destroy;
end;

procedure TXScenario.DoProgress(const ProgressTime: TProgressTimes);
begin
  if FScenarioProgressMode = spmRecording then
    FDeltaTime := DateTimeManager.CurrentIntervalFactor * ProgressTime.deltaTime + FDeltaTime
  else if FScenarioProgressMode = spmPlaying then
  begin
    if PlayingAction <> nil then
    begin
      FDeltaTime := DateTimeManager.CurrentIntervalFactor * ProgressTime.deltaTime + FDeltaTime;
      if PlayingAction.DeltaTime <= FDeltaTime then
      begin
        PlayingAction.DoPlay;
        FDeltaTime := FDeltaTime - PlayingAction.DeltaTime;
        Inc(FPlayingActionIndex);
        if Assigned(FScenarioList.OnCurrentScenarioPlayingActionEvent) then
          FScenarioList.OnCurrentScenarioPlayingActionEvent(Self);
      end;
    end
    else
      EndPlayingScenario;
  end;
end;

procedure TXScenario.BeginRecordingActionGroup(Group: TXGroup);
var
  RecordedAction: TXActionGroup;
begin
  if not FRecordingAction and Assigned(Group.StateMachine.CurrentState) and
    (scScenarioRecord in Group.StateMachine.CurrentState.Config) then
  begin
    FRecordingAction := True;
    RecordedAction := TXActionGroup(AddAction(TXActionGroup));
    RecordedAction.DoRecord(Group);
    RecordedAction.DeltaTime := FDeltaTime;
    FDeltaTime := 0;
    if Assigned(FScenarioList.OnCurrentScenarioRecordingActionEvent) then
      FScenarioList.OnCurrentScenarioRecordingActionEvent(Self);
  end;
end;

procedure TXScenario.EndRecordingAction;
begin
  FRecordingAction := False;
end;

procedure TXScenario.BeginRecordingScenario;
begin
  ClearActions;
  FScenarioProgressMode := spmRecording;
  FRecordingAction := False;
  FDeltaTime := 0;
end;

procedure TXScenario.ContinueRecordingScenario;
begin
  FScenarioProgressMode := spmRecording;
  FRecordingAction := False;
end;

procedure TXScenario.EndRecordingScenario;
begin
  FScenarioProgressMode := spmNone;
  FRecordingAction := False;
end;

procedure TXScenario.BeginPlayingScenario;
begin
  FScenarioProgressMode := spmPlaying;
  FDeltaTime := 0;
  FPlayingActionIndex := 0;
end;

procedure TXScenario.ContinuePlayingScenario;
begin
  FScenarioProgressMode := spmPlaying;
end;

procedure TXScenario.EndPlayingScenario;
begin
  FScenarioProgressMode := spmNone;
end;

procedure TXScenario.PlayScenarioImmediately;
begin
  if FScenarioProgressMode <> spmPlaying then
    Exit;
  while PlayingAction <> nil do
  begin
    if not PlayingAction.FCanPlayImmediately then
      Exit;
    FDeltaTime := 0;
    PlayingAction.DoPlay;
    Inc(FPlayingActionIndex);
    if Assigned(FScenarioList.FOnCurrentScenarioPlayingActionEvent) then
      FScenarioList.FOnCurrentScenarioPlayingActionEvent(Self);
  end;
  EndPlayingScenario;
end;

function TXScenario.AddAction(AClass: TXActionClass): TXAction;
begin
  Result := AClass.Create(Self);
  FActions.Add(Result);
end;

procedure TXScenario.DeleteAction(Index: Integer);
begin
  FActions.DeleteAndFree(Index);
end;

function TXScenario.InsertAction(Index: Integer; AActionClass: TXActionClass): TXAction;
begin
  Result := AActionClass.Create(Self);
  FActions.Insert(Index, Result);
end;

function TXScenario.CountActions: Integer;
begin
  Result := FActions.Count;
end;

procedure TXScenario.ClearActions;
begin
  FActions.Clean;
end;

function TXScenario.IndexOf(AAction: TXAction): Integer;
begin
  Result := FActions.IndexOf(AAction);
end;

procedure TXScenario.DoOffsetDeltaTime(AFrom, ATo: Integer; ADelta: Double);
var
  I: Integer;
begin
  if (AFrom <= ATo) and (AFrom >= 0) and (ATo < CountActions) then
    for I := AFrom to ATo do
      Action[I].DeltaTime := Action[I].DeltaTime + ADelta;
end;

procedure TXScenario.SaveToTextFile(const S: string);
var
  Parser: TOSWParserEx;
begin
  if S <> '' then
  begin
    Parser := TOSWParserEx.Create;
    ToParserStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(S);
    Parser.Destroy;
  end;
end;

procedure TXScenario.LoadFromTextFile(const S: string; Append: Boolean);
var
  Parser: TOSWParserEx;
begin
  if FileStreamExists(S) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(S);
    if Parser.Section[0] <> nil then
      FromParserStruct(Parser.Section[0], Append);
    Parser.Destroy;
  end;
end;

function TXScenarioList.GetProject: TObject;
begin
  if FPlayers <> nil then
    Result := TXPlayers(FPlayers).FProject
  else
    Result := nil;
end;

function TXScenarioList.GetDateTimeManager: TXDateTimeManager;
begin
  if Project <> nil then
    Result := TXProject(Project).DateTimeManager
  else
    Result := nil;
end;

procedure TXScenarioList.BeforeCurrentScenarioChange;
begin
  if CurrentScenario = nil then
    Exit;
  if CurrentScenario.ScenarioProgressMode = spmPlaying then
    CurrentScenario.EndPlayingScenario
  else if CurrentScenario.ScenarioProgressMode = spmRecording then
    CurrentScenario.EndRecordingAction;
end;

function TXScenarioList.GetCurrentScenario: TXScenario;
begin
  if (FCurrentScenarioIndex >= 0) and (FCurrentScenarioIndex < FScenarios.Count) then
    Result := TXScenario(FScenarios.Get(FCurrentScenarioIndex))
  else
    Result := nil;
end;

procedure TXScenarioList.SetCurrentScenario(AScenario: TXScenario);
begin
  BeforeCurrentScenarioChange;
  FCurrentScenarioIndex := IndexOf(AScenario);
end;

function TXScenarioList.GetCurrentScenarioIndex: Integer;
begin
  Result := FCurrentScenarioIndex;
end;

procedure TXScenarioList.SetCurrentScenarioIndex(Index: Integer);
begin
  BeforeCurrentScenarioChange;
  FCurrentScenarioIndex := Index;
end;

function TXScenarioList.GetCurrentScenarioName: string;
begin
  if CurrentScenario <> nil then
    Result := CurrentScenario.ScenarioName
  else
    Result := '';
end;

procedure TXScenarioList.SetCurrentScenarioName(const Name: string);
begin
  BeforeCurrentScenarioChange;
  FCurrentScenarioIndex := IndexOf(Name);
end;

function TXScenarioList.GetCurrentScenarioProgressMode: TXScenarioProgressMode;
begin
  if CurrentScenario <> nil then
    Result := CurrentScenario.ScenarioProgressMode
  else
    Result := spmNone;
end;

procedure TXScenarioList.SetCurrentScenarioProgressMode(AScenarioProgressMode: TXScenarioProgressMode);
begin
  if CurrentScenario <> nil then
    CurrentScenario.ScenarioProgressMode := AScenarioProgressMode;
end;

function TXScenarioList.GetScenario(Index: Integer): TXScenario;
begin
  Result := TXScenario(FScenarios.Get(Index));
end;

procedure TXScenarioList.SaveToBinStream(Stream: TStream);
var
  I: Integer;
begin
  if Stream = nil then
    Exit;
  I := CountScenarios;
  Stream.Write(I, 4);
  for I := 0 to CountScenarios - 1 do
    Scenario[I].SaveToBinStream(Stream);
  FStateMachine.SaveToBinStream(Stream);
  SaveStrStream(Stream, CurrentScenarioName);
end;

procedure TXScenarioList.LoadFromBinStream(Stream: TStream; Append: Boolean);
var
  ScenariosCount, I: Integer;
begin
  if Stream = nil then
    Exit;
  if not Append then
    ClearScenarios;
  Stream.Read(ScenariosCount, 4);
  for I := 0 to ScenariosCount - 1 do
    AddScenario.LoadFromBinStream(Stream, False);
  FStateMachine.LoadFromBinStream(Stream);
  SetCurrentScenarioName(LoadStrStream(Stream));
end;

procedure TXScenarioList.FromParserStruct(AParserStruct: TOSWParserStruct; Append: Boolean);
var
  I: Integer;
  ScenariosStruct, ScenarioStruct: TOSWParserStruct;
begin
  if not Append then
    ClearScenarios;
  ScenariosStruct := AParserStruct.Child['Scenarios'];
  if ScenariosStruct <> nil then
    for I := 0 to ScenariosStruct.Count - 1 do
    begin
      ScenarioStruct := ScenariosStruct.ChildByIndex[I];
      AddScenario.FromParserStruct(ScenarioStruct, False);
    end;
  FStateMachine.FromParserStruct(AParserStruct, False);
  CurrentScenarioName := AParserStruct.ReadAsString('CurrentScenarioName', '');
end;

procedure TXScenarioList.ToParserStruct(AParserStruct: TOSWParserStruct);
var
  I: Integer;
  ScenariosStruct, ScenarioStruct: TOSWParserStruct;
begin
  ScenariosStruct := AParserStruct.AddChild('Scenarios');
  for I := 0 to CountScenarios - 1 do
  begin
    ScenarioStruct := ScenariosStruct.AddChild('*');
    Scenario[I].ToParserStruct(ScenarioStruct);
  end;
  FStateMachine.ToParserStruct(AParserStruct);
  AParserStruct.WriteAsString('CurrentScenarioName', CurrentScenarioName);
end;

procedure TXScenarioList.SetStateMachine(AStateMachine: TXStateMachine);
begin
  FStateMachine.Assign(AStateMachine);
end;

constructor TXScenarioList.Create(ThePlayers: TObject);
begin
  FScenarios := TPersistentObjectList.Create;
  FPlayers := ThePlayers;
  FStateMachine := TXStateMachine.Create;
  FCurrentScenarioIndex := -1;
end;

destructor TXScenarioList.Destroy;
begin
  ClearScenarios;
  FScenarios.Free;
  FStateMachine.Free;
  inherited Destroy;
end;

procedure TXScenarioList.DoProgress(const ProgressTime: TProgressTimes);
begin
  if CurrentScenario <> nil then
    CurrentScenario.DoProgress(ProgressTime);
end;

function TXScenarioList.AddScenario: TXScenario;
begin
  Result := TXScenario.Create(Self);
  FScenarios.Add(Result);
end;

function TXScenarioList.RemoveScenario(AScenario: TXScenario): Integer;
begin
  if AScenario = CurrentScenario then
    CurrentScenarioName := '';
  Result := FScenarios.RemoveAndFree(AScenario);
end;

function TXScenarioList.CountScenarios: Integer;
begin
  Result := FScenarios.Count;
end;

procedure TXScenarioList.ClearScenarios;
begin
  SetCurrentScenarioName('');
  FScenarios.Clean;
end;

function TXScenarioList.IndexOf(AScenario: TXScenario): Integer;
begin
  Result := FScenarios.IndexOf(AScenario);
end;

function TXScenarioList.IndexOf(const Name: string): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to CountScenarios - 1 do
    if SameText(Name, TXScenario(FScenarios[I]).ScenarioName) then
    begin
      Result := I;
      Exit;
    end;
end;

procedure TXScenarioList.SaveToTextFile(const S: string);
var
  Parser: TOSWParserEx;
begin
  if S <> '' then
  begin
    Parser := TOSWParserEx.Create;
    ToParserStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(S);
    Parser.Destroy;
  end;
end;

procedure TXScenarioList.LoadFromTextFile(const S: string; Append: Boolean);
var
  Parser: TOSWParserEx;
begin
  if FileStreamExists(S) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(S);
    if Parser.Section[0] <> nil then
      FromParserStruct(Parser.Section[0], Append);
    Parser.Destroy;
  end;
end;

end.
