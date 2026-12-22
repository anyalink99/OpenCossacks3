unit XScenario;
{$I oc3.inc}

{ Scenario actions of the native unit XScenario (IDR segment _Unit319): recorded/played actions (TXAction, VMT
  0x7A2418; camera preset, camera track and group actions), the scenario (TXScenario, VMT 0x7A2668, size $28) and
  the player-wide scenario list (TXScenarioList, VMT 0x7A26D4, size $28). Field layout of the actions from
  port/decl/XScenario.pas; TXActionGroup (VMT 0x7A25B8, size $98), TXScenario and TXScenarioList from the
  disassembly of decomp/game-g/cossacks.exe (field names after the XML names their routines use). The virtual
  methods carry the names of the TXAction slots they implement (Sub_<VA of the TXAction routine>).
  Stream formats (scenario saves) are written field by field exactly as the game does. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWSerializer, XStateMachine;

type
  TXScenario = class;
  TXScenarioList = class;

  { TXAction (VMT 0x7A2418) }
  TXAction = class(TObject)
  public
    FCanPlayImmediately: Boolean;            { 04 }
    FDeltaTime: Double;                      { 08 }
    FScenario: TXScenario;                   { 10 }
    FScenarioStateName: String;              { 14 }
    constructor Create(AScenario: TXScenario); virtual;                    { slot $00, 0x7A2934 }
    destructor Destroy; override;                                          { 0x7A2978 }
    procedure Sub_007A29A0(Source: TXAction); virtual;                     { slot $04 assign }
    procedure Sub_007A2734(Stream: TStream); virtual;                      { slot $08 save }
    procedure Sub_007A276C(Stream: TStream); virtual;                      { slot $0C load }
    procedure Sub_007A27E0(P: TOSWParserStruct); virtual;                  { slot $10 load XML }
    procedure Sub_007A28AC(P: TOSWParserStruct); virtual;                  { slot $14 save XML }
    procedure Sub_007A29C4; virtual;                                       { slot $18 play }
    function Sub_007A26E4: TObject;                                        { TXPlayers }
    function Sub_007A26F8: TObject;                                        { TXProject }
    function Sub_007A270C: TXStateMachine;                                 { scenario state machine }
    procedure Sub_007A2720(DeltaTime: Double);                             { SetDeltaTime }
  end;

  TXActionClass = class of TXAction;

  { TXActionCamera (VMT 0x7A249C): applies a camera preset }
  TXActionCamera = class(TXAction)
  public
    FCameraName: String;                     { 18 }
    procedure Sub_007A29A0(Source: TXAction); override;                    { 0x7A2D58 }
    procedure Sub_007A2734(Stream: TStream); override;                     { 0x7A2C28 }
    procedure Sub_007A276C(Stream: TStream); override;                     { 0x7A2C48 }
    procedure Sub_007A27E0(P: TOSWParserStruct); override;                 { 0x7A2CA8 }
    procedure Sub_007A28AC(P: TOSWParserStruct); override;                 { 0x7A2D20 }
    procedure Sub_007A29C4; override;                                      { 0x7A2D88 }
    function Sub_007A2C08: TObject;                                        { TXCameraList }
  end;

  { TXActionCameraTrack (VMT 0x7A2528): starts a camera track }
  TXActionCameraTrack = class(TXAction)
  public
    FCameraTrackName: String;                { 18 }
    procedure Sub_007A29A0(Source: TXAction); override;                    { 0x7A2B78 }
    procedure Sub_007A2734(Stream: TStream); override;                     { 0x7A2A40 }
    procedure Sub_007A276C(Stream: TStream); override;                     { 0x7A2A60 }
    procedure Sub_007A27E0(P: TOSWParserStruct); override;                 { 0x7A2AC0 }
    procedure Sub_007A28AC(P: TOSWParserStruct); override;                 { 0x7A2B3C }
    procedure Sub_007A29C4; override;                                      { 0x7A2BA8 }
    function Sub_007A29FC: TObject;                                        { TXCameraTrackList }
    function Sub_007A2A1C: TObject;                                        { the track }
  end;

  { TXActionGroup (VMT 0x7A25B8): the state and the formation settings of a group }
  TXActionGroup = class(TXAction)
  public
    FGroupName: String;                      { 18 }
    FPlayerName: String;                     { 1C }
    FSMStateName: String;                    { 20 }
    FSMVariables: TStringList;               { 24 }
    FGREnabled: Boolean;                     { 28 }
    FGRStateTargetObjectPlayerName: String;  { 2C }
    FGRStateTargetObjectGroupName: String;   { 30 }
    FGRStateTargetObjectCustomName: String;  { 34 }
    FGRStateTargetPosition: TOSWCoordinates; { 38 }
    FGRStateTargetAngle: Single;             { 3C }
    FGRMinX: Single;                         { 40 }
    FGRMinY: Single;                         { 44 }
    FGROffsetX: Single;                      { 48 }
    FGROffsetY: Single;                      { 4C }
    FGRRandomOffset: Boolean;                { 50 }
    FGRAngle: Single;                        { 54 }
    FGRPermitWidthReflection: Boolean;       { 58 }
    FGRPermitHeightReflection: Boolean;      { 59 }
    FGRMakeCollectingPoints: Boolean;        { 5A }
    FGRSmoothPointsEnd: Boolean;             { 5B }
    FGRSmoothPointsStart: Boolean;           { 5C }
    FGRUseArrowAngle: Boolean;               { 5D }
    FGRStretchFactor: Single;                { 60 }
    FGOGGridCols: Integer;                   { 64 }
    FGOGNeedDefragmentation: Boolean;        { 68 }
    FGOGGridFormat: Byte;                    { 69 }
    FGOGMinCols: Integer;                    { 6C }
    FGOGMaxCols: Integer;                    { 70 }
    FGRStretchBrushCols: Integer;            { 74 }
    FGRStretchBrushTrgPos: TAffineVector;    { 78 }
    FGRStretchBrushTrgAngle: Single;         { 84 }
    FGRStretchBrushHDir: TAffineVector;      { 88 }
    FGRStretchBrushTag: Integer;             { 94 }
    constructor Create(AScenario: TXScenario); override;                   { 0x7A4114 }
    destructor Destroy; override;                                          { 0x7A416C }
    procedure Sub_007A29A0(Source: TXAction); override;                    { 0x7A3FBC }
    procedure Sub_007A2734(Stream: TStream); override;                     { 0x7A2E80 }
    procedure Sub_007A276C(Stream: TStream); override;                     { 0x7A30F8 }
    procedure Sub_007A27E0(P: TOSWParserStruct); override;                 { 0x7A33B4 }
    procedure Sub_007A28AC(P: TOSWParserStruct); override;                 { 0x7A3A48 }
    procedure Sub_007A29C4; override;                                      { 0x7A41A4 }
    function Sub_007A2DD0: TObject;                                        { the TXGroup }
    function Sub_007A2DF0: TObject;                                        { the TXPlayer }
    function Sub_007A2E14: TObject;                                        { the state target object }
    procedure Sub_007A430C(Group: TObject);                                { record from a TXGroup }
  end;

  { TXScenario (VMT 0x7A2668) }
  TXScenario = class(TObject)
  public
    FActions: TPersistentObjectList;         { 04 TXAction }
    FOwner: TXScenarioList;                  { 08 }
    FName: String;                           { 0C }
    FRecordLock: Boolean;                    { 10 }
    FTime: Double;                           { 18 }
    FState: Byte;                            { 20 0 stopped, 1 recording, 2 playing }
    FIndex: Integer;                         { 24 current action }
    constructor Create(AOwner: TXScenarioList);                            { 0x7A48D0 }
    destructor Destroy; override;                                          { 0x7A4930 }
    function Sub_007A4564: TObject;                                        { TXPlayers }
    function Sub_007A4574: TObject;                                        { TXProject }
    function Sub_007A4588: TXStateMachine;                                 { state machine }
    function Sub_007A4598: TXAction;                                       { current action }
    function Sub_007A45C0: TObject;                                        { TXDateTimeManager }
    function Sub_007A45D4(Index: Integer): TXAction;                       { action at }
    procedure Sub_007A45E8(Stream: TStream);                               { save }
    procedure Sub_007A46F4(Stream: TStream; Append: Boolean);              { load }
    procedure Sub_007A4964(const ProgressTime: TProgressTimes);            { progress }
    procedure Sub_007A4A00(Group: TObject);                                { record a TXGroup state }
    procedure Sub_007A4A6C;                                                { record unlock }
    procedure Sub_007A4A74;                                                { play }
    procedure Sub_007A4A88;                                                { stop }
    procedure Sub_007A4A90;                                                { play the immediate actions }
    function Sub_007A4AEC(AClass: TXActionClass): TXAction;                { add an action }
    function Sub_007A4B0C: Integer;                                        { action count }
    procedure Sub_007A4B14;                                                { clear }
  end;

  { TXScenarioList (VMT 0x7A26D4), owned by TXPlayers }
  TXScenarioList = class(TObject)
  public
    FScenarios: TPersistentObjectList;       { 04 TXScenario }
    FOwner: TObject;                         { 08 TXPlayers }
    FStateMachine: TXStateMachine;           { 0C }
    FCurrent: Integer;                       { 10 }
    FOnActionPlayed: TNotifyEvent;           { 18 }
    FOnActionRecorded: TNotifyEvent;         { 20 }
    constructor Create(AOwner: TObject);                                   { 0x7A4DAC }
    destructor Destroy; override;                                          { 0x7A4E04 }
    function Sub_007A4B20: TObject;                                        { TXProject }
    function Sub_007A4B30: TObject;                                        { TXDateTimeManager }
    procedure Sub_007A4B50;                                                { stop the current scenario }
    function Sub_007A4B94: TXScenario;                                     { current scenario }
    procedure Sub_007A4BBC(Index: Integer);                                { set the current index }
    function Sub_007A4BD0: String;                                         { current name }
    procedure Sub_007A4C00(const Name: String);                            { set the current by name }
    function Sub_007A4C1C: Byte;                                           { current state }
    function Sub_007A4C3C(Index: Integer): TXScenario;                     { scenario at }
    procedure Sub_007A4C50(Stream: TStream);                               { save }
    procedure Sub_007A4D04(Stream: TStream; Append: Boolean);              { load }
    procedure Sub_007A4E40(const ProgressTime: TProgressTimes);            { progress }
    function Sub_007A4E64: TXScenario;                                     { add a scenario }
    function Sub_007A4E88: Integer;                                        { count }
    procedure Sub_007A4E90;                                                { clear }
    function Sub_007A4EA8(const Name: String): Integer;                    { index by name }
  end;

{ function forms for callers that pass the list / scenario untyped }
function Sub_007A4B94(List: TObject): TXScenario;
procedure Sub_007A4BBC(List: TObject; Index: Integer);
procedure Sub_007A4C00(List: TObject; const Name: String);
procedure Sub_007A4A74(Scenario: TObject);
procedure Sub_007A4A88(Scenario: TObject);
procedure Sub_007A4A90(Scenario: TObject);

implementation

uses
  D7Compare, OSWGeometry, ValueReader, XProject, XPlayer, XGroup, XGameObject, XGameObjectsGrid, XCamera, XCameraTrack,
  XDateTimeManager;

{ ---------------------------------------------------------------- TXAction }

{ 0x7A2934 }
constructor TXAction.Create(AScenario: TXScenario);
begin
  FDeltaTime := 0;
  FScenario := AScenario;
  FScenarioStateName := '';
  FCanPlayImmediately := True;
end;

{ 0x7A2978 }
destructor TXAction.Destroy;
begin
  inherited Destroy;
end;

{ 0x7A26E4 }
function TXAction.Sub_007A26E4: TObject;
begin
  if FScenario <> nil then
    Result := FScenario.Sub_007A4564
  else
    Result := nil;
end;

{ 0x7A26F8 }
function TXAction.Sub_007A26F8: TObject;
begin
  if FScenario <> nil then
    Result := FScenario.Sub_007A4574
  else
    Result := nil;
end;

{ 0x7A270C }
function TXAction.Sub_007A270C: TXStateMachine;
begin
  if FScenario <> nil then
    Result := FScenario.Sub_007A4588
  else
    Result := nil;
end;

{ 0x7A2720 }
procedure TXAction.Sub_007A2720(DeltaTime: Double);
begin
  FDeltaTime := DeltaTime;
end;

{ 0x7A2734 }
procedure TXAction.Sub_007A2734(Stream: TStream);
begin
  if Stream = nil then Exit;
  Stream.Write(FDeltaTime, 8);
  ValueReader.Sub_00846A88(Stream, FScenarioStateName);
  Stream.Write(FCanPlayImmediately, 1);
end;

{ 0x7A276C }
procedure TXAction.Sub_007A276C(Stream: TStream);
begin
  if Stream = nil then Exit;
  Stream.Read(FDeltaTime, 8);
  FScenarioStateName := ValueReader.Sub_00846A44(Stream);
  Stream.Read(FCanPlayImmediately, 1);
end;

{ 0x7A27E0 }
procedure TXAction.Sub_007A27E0(P: TOSWParserStruct);
begin
  FDeltaTime := P.Sub_008969F8('DeltaTime', 0);
  FScenarioStateName := P.Sub_00896BAC('ScenarioStateName', '');
  FCanPlayImmediately := P.Sub_008967B4('CanPlayImmediately', False);
end;

{ 0x7A28AC. Quirk kept: CanPlayImmediately is read back (0x8967B4, the reader) instead of written. }
procedure TXAction.Sub_007A28AC(P: TOSWParserStruct);
begin
  P.Sub_00897028('DeltaTime', FDeltaTime);
  P.Sub_008971C4('ScenarioStateName', FScenarioStateName);
  P.Sub_008967B4('CanPlayImmediately', FCanPlayImmediately);
end;

{ 0x7A29A0 (FCanPlayImmediately is not copied) }
procedure TXAction.Sub_007A29A0(Source: TXAction);
begin
  if Source = nil then Exit;
  FDeltaTime := Source.FDeltaTime;
  FScenarioStateName := Source.FScenarioStateName;
end;

{ 0x7A29C4 }
procedure TXAction.Sub_007A29C4;
begin
  if (Sub_007A270C <> nil) and (Length(FScenarioStateName) > 0) then
  begin
    Sub_007A270C.FField0842 := Self;
    Sub_007A270C.Sub_008638E0(FScenarioStateName);
  end;
end;

{ ---------------------------------------------------------------- TXActionCameraTrack }

{ 0x7A29FC. PORT: the game passes the TXProject class reference (0x70EF78) as Self to GetCameraTrackList (0x710268)
  instead of the project, so the list it gets is read from the class data; kept literally. }
function TXActionCameraTrack.Sub_007A29FC: TObject;
begin
  if Sub_007A26F8 <> nil then
    Result := TXProject(Pointer(TXProject)).GetCameraTrackList
  else
    Result := nil;
end;

{ 0x7A2A1C }
function TXActionCameraTrack.Sub_007A2A1C: TObject;
begin
  if Sub_007A29FC <> nil then
    Result := TXCameraTrackList(Sub_007A29FC).Sub_005999B0(FCameraTrackName)
  else
    Result := nil;
end;

{ 0x7A2A40 }
procedure TXActionCameraTrack.Sub_007A2734(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited Sub_007A2734(Stream);
  ValueReader.Sub_00846A88(Stream, FCameraTrackName);
end;

{ 0x7A2A60 }
procedure TXActionCameraTrack.Sub_007A276C(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited Sub_007A276C(Stream);
  FCameraTrackName := ValueReader.Sub_00846A44(Stream);
end;

{ 0x7A2AC0 }
procedure TXActionCameraTrack.Sub_007A27E0(P: TOSWParserStruct);
begin
  inherited Sub_007A27E0(P);
  FCameraTrackName := P.Sub_00896BAC('CameraTrackName', '');
end;

{ 0x7A2B3C }
procedure TXActionCameraTrack.Sub_007A28AC(P: TOSWParserStruct);
begin
  inherited Sub_007A28AC(P);
  P.Sub_008971C4('CameraTrackName', FCameraTrackName);
end;

{ 0x7A2B78 }
procedure TXActionCameraTrack.Sub_007A29A0(Source: TXAction);
begin
  inherited Sub_007A29A0(Source);
  if Source is TXActionCameraTrack then
    FCameraTrackName := TXActionCameraTrack(Source).FCameraTrackName;
end;

{ 0x7A2BA8 }
procedure TXActionCameraTrack.Sub_007A29C4;
var
  Track: TXCameraTrack;
begin
  Track := TXCameraTrack(Sub_007A2A1C);
  if (Sub_007A29FC <> nil) and (Track <> nil) then
  begin
    Track.Sub_00597F54(0);
    if Track.Sub_00597F88 = 0 then { 0 = stop }
      Track.Sub_00597F8C(1);     { 1 = once }
    TXCameraTrackList(Sub_007A29FC).CurrentTrackName := FCameraTrackName;
    TXCameraTrackList(Sub_007A29FC).Enable := True;
  end;
  inherited Sub_007A29C4;
end;

{ ---------------------------------------------------------------- TXActionCamera }

{ 0x7A2C08 }
function TXActionCamera.Sub_007A2C08: TObject;
begin
  if Sub_007A26F8 <> nil then
    Result := TXProject(Sub_007A26F8).GetCameraList
  else
    Result := nil;
end;

{ 0x7A2C28 }
procedure TXActionCamera.Sub_007A2734(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited Sub_007A2734(Stream);
  ValueReader.Sub_00846A88(Stream, FCameraName);
end;

{ 0x7A2C48 }
procedure TXActionCamera.Sub_007A276C(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited Sub_007A276C(Stream);
  FCameraName := ValueReader.Sub_00846A44(Stream);
end;

{ 0x7A2CA8 }
procedure TXActionCamera.Sub_007A27E0(P: TOSWParserStruct);
begin
  inherited Sub_007A27E0(P);
  FCameraName := P.Sub_00896BAC('CameraName', '');
end;

{ 0x7A2D20 }
procedure TXActionCamera.Sub_007A28AC(P: TOSWParserStruct);
begin
  inherited Sub_007A28AC(P);
  P.Sub_008971C4('CameraName', FCameraName);
end;

{ 0x7A2D58 }
procedure TXActionCamera.Sub_007A29A0(Source: TXAction);
begin
  inherited Sub_007A29A0(Source);
  if Source is TXActionCamera then
    FCameraName := TXActionCamera(Source).FCameraName;
end;

{ 0x7A2D88: the preset name is passed as a ShortString (truncated to 255 characters) }
procedure TXActionCamera.Sub_007A29C4;
begin
  if Sub_007A2C08 <> nil then
    TXCameraList(Sub_007A2C08).Sub_007AA210(ShortString(FCameraName));
  inherited Sub_007A29C4;
end;

{ ---------------------------------------------------------------- TXActionGroup }

{ 0x7A4114 }
constructor TXActionGroup.Create(AScenario: TXScenario);
begin
  inherited Create(AScenario);
  FSMVariables := TStringList.Create;
  FGRStateTargetPosition := TOSWCoordinates.Create(nil);
end;

{ 0x7A416C }
destructor TXActionGroup.Destroy;
begin
  FSMVariables.Free;
  FGRStateTargetPosition.Free;
  inherited Destroy;
end;

{ 0x7A2DF0 }
function TXActionGroup.Sub_007A2DF0: TObject;
begin
  if Sub_007A26E4 <> nil then
    Result := TXPlayers(Sub_007A26E4).Sub_0078F90C(FPlayerName)
  else
    Result := nil;
end;

{ 0x7A2DD0 }
function TXActionGroup.Sub_007A2DD0: TObject;
var
  Player: TXPlayer;
begin
  Player := TXPlayer(Sub_007A2DF0);
  if Player <> nil then
    Result := TXGroups(Player.FGroups).Sub_007C0104(FGroupName)
  else
    Result := nil;
end;

{ 0x7A2E14 }
function TXActionGroup.Sub_007A2E14: TObject;
var
  Player: TXPlayer;
begin
  Result := nil;
  if Length(FGRStateTargetObjectPlayerName) <= 0 then Exit;
  if Sub_007A26E4 = nil then Exit;
  Player := TXPlayers(Sub_007A26E4).Sub_0078F90C(FGRStateTargetObjectPlayerName);
  if Player = nil then Exit;
  if Length(FGRStateTargetObjectGroupName) > 0 then
    Result := TXGroups(Player.FGroups).Sub_007C0104(FGRStateTargetObjectGroupName)
  else if Length(FGRStateTargetObjectCustomName) > 0 then
    Result := Player.Sub_0078E3F4(FGRStateTargetObjectCustomName);
end;

{ 0x7A2E80 }
procedure TXActionGroup.Sub_007A2734(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream = nil then Exit;
  inherited Sub_007A2734(Stream);
  ValueReader.Sub_00846A88(Stream, FGroupName);
  ValueReader.Sub_00846A88(Stream, FPlayerName);
  ValueReader.Sub_00846A88(Stream, FSMStateName);
  N := FSMVariables.Count;
  Stream.Write(N, 4);
  for I := 0 to FSMVariables.Count - 1 do
    ValueReader.Sub_00846A88(Stream, FSMVariables[I]);
  Stream.Write(FGREnabled, 1);
  ValueReader.Sub_00846A88(Stream, FGRStateTargetObjectPlayerName);
  ValueReader.Sub_00846A88(Stream, FGRStateTargetObjectGroupName);
  ValueReader.Sub_00846A88(Stream, FGRStateTargetObjectCustomName);
  Stream.Write(FGRStateTargetPosition.FCoords, 16);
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

{ 0x7A30F8 }
procedure TXActionGroup.Sub_007A276C(Stream: TStream);
var
  N, I: Integer;
  V: TVector;
begin
  if Stream = nil then Exit;
  inherited Sub_007A276C(Stream);
  FGroupName := ValueReader.Sub_00846A44(Stream);
  FPlayerName := ValueReader.Sub_00846A44(Stream);
  FSMStateName := ValueReader.Sub_00846A44(Stream);
  Stream.Read(N, 4);
  FSMVariables.Clear;
  for I := 1 to N do
    FSMVariables.Add(ValueReader.Sub_00846A44(Stream));
  Stream.Read(FGREnabled, 1);
  FGRStateTargetObjectPlayerName := ValueReader.Sub_00846A44(Stream);
  FGRStateTargetObjectGroupName := ValueReader.Sub_00846A44(Stream);
  FGRStateTargetObjectCustomName := ValueReader.Sub_00846A44(Stream);
  Stream.Read(V, 16);
  FGRStateTargetPosition.FCoords := V;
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

{ 0x7A33B4 }
procedure TXActionGroup.Sub_007A27E0(P: TOSWParserStruct);
begin
  inherited Sub_007A27E0(P);
  FGroupName := P.Sub_00896BAC('GroupName', '');
  FPlayerName := P.Sub_00896BAC('PlayerName', '');
  FSMStateName := P.Sub_00896BAC('SMStateName', '');
  P.Sub_008978C0('SMVariables', FSMVariables, False);
  FGREnabled := P.Sub_008967B4('GREnabled', False);
  FGRStateTargetObjectPlayerName := P.Sub_00896BAC('GRStateTargetObjectPlayerName', '');
  FGRStateTargetObjectGroupName := P.Sub_00896BAC('GRStateTargetObjectGroupName', '');
  FGRStateTargetObjectCustomName := P.Sub_00896BAC('GRStateTargetObjectCustomName', '');
  FGRStateTargetPosition.Sub_00890CD0(P.Sub_00896CD4('GRStateTargetPosition', @OSWGeometry.NullHmgVector, 4));
  FGRMinX := P.Sub_00896B1C('GRMinX', 0);
  FGRMinY := P.Sub_00896B1C('GRMinY', 0);
  FGROffsetX := P.Sub_00896B1C('GROffsetX', 0);
  FGROffsetY := P.Sub_00896B1C('GROffsetY', 0);
  FGRRandomOffset := P.Sub_008967B4('GRRandomOffset', False);
  FGRAngle := P.Sub_00896B1C('GRAngle', 0);
  FGRPermitWidthReflection := P.Sub_008967B4('GRPermitWidthReflection', False);
  FGRPermitHeightReflection := P.Sub_008967B4('GRPermitHeightReflection', False);
  FGRSmoothPointsEnd := P.Sub_008967B4('GRSmoothPointsEnd', False);
  FGRSmoothPointsStart := P.Sub_008967B4('GRSmoothPointsStart', False);
  FGRUseArrowAngle := P.Sub_008967B4('GRUseArrowAngle', False);
  FGOGNeedDefragmentation := P.Sub_008967B4('GOGNeedDefragmentation', False);
  FGOGGridFormat := Byte(P.Sub_00896A8C('GOGGridFormat', 0));
  FGOGMinCols := P.Sub_00896A8C('GOGMinCols', 0);
  FGOGMaxCols := P.Sub_00896A8C('GOGMaxCols', 0);
  FGOGGridCols := P.Sub_00896A8C('GOGGridCols', 0);
  FGRStateTargetAngle := P.Sub_00896B1C('GRStateTargetAngle', 0);
  FGRMakeCollectingPoints := P.Sub_008967B4('GRMakeCollectingPoints', False);
  FGRStretchFactor := P.Sub_00896B1C('GRStretchFactor', 0);
  FGRStretchBrushCols := P.Sub_00896A8C('GRStretchBrushCols', 0);
  FGRStretchBrushTrgPos := P.Sub_008974F4('GRStretchBrushTrgPos', OSWGeometry.NullVector, 3);
  FGRStretchBrushTrgAngle := P.Sub_00896B1C('GRStretchBrushTrgAngle', 0);
  FGRStretchBrushHDir := P.Sub_008974F4('GRStretchBrushHDir', OSWGeometry.NullVector, 3);
  FGRStretchBrushTag := P.Sub_00896A8C('GRStretchBrushTag', 0);
end;

{ 0x7A3A48 }
procedure TXActionGroup.Sub_007A28AC(P: TOSWParserStruct);
begin
  inherited Sub_007A28AC(P);
  P.Sub_008971C4('GroupName', FGroupName);
  P.Sub_008971C4('PlayerName', FPlayerName);
  P.Sub_008971C4('SMStateName', FSMStateName);
  P.Sub_00897B0C('SMVariables', FSMVariables, False);
  P.Sub_00896E90('GREnabled', FGREnabled);
  P.Sub_008971C4('GRStateTargetObjectPlayerName', FGRStateTargetObjectPlayerName);
  P.Sub_008971C4('GRStateTargetObjectGroupName', FGRStateTargetObjectGroupName);
  P.Sub_008971C4('GRStateTargetObjectCustomName', FGRStateTargetObjectCustomName);
  P.Sub_008972DC('GRStateTargetPosition', FGRStateTargetPosition.FCoords, 4);
  P.Sub_0089713C('GRMinX', FGRMinX);
  P.Sub_0089713C('GRMinY', FGRMinY);
  P.Sub_0089713C('GROffsetX', FGROffsetX);
  P.Sub_0089713C('GROffsetY', FGROffsetY);
  P.Sub_00896E90('GRRandomOffset', FGRRandomOffset);
  P.Sub_0089713C('GRAngle', FGRAngle);
  P.Sub_00896E90('GRPermitWidthReflection', FGRPermitWidthReflection);
  P.Sub_00896E90('GRPermitHeightReflection', FGRPermitHeightReflection);
  P.Sub_00896E90('GRSmoothPointsEnd', FGRSmoothPointsEnd);
  P.Sub_00896E90('GRSmoothPointsStart', FGRSmoothPointsStart);
  P.Sub_00896E90('GRUseArrowAngle', FGRUseArrowAngle);
  P.Sub_00896E90('GOGNeedDefragmentation', FGOGNeedDefragmentation);
  P.Sub_008970B0('GOGGridFormat', FGOGGridFormat);
  P.Sub_008970B0('GOGMinCols', FGOGMinCols);
  P.Sub_008970B0('GOGMaxCols', FGOGMaxCols);
  P.Sub_008970B0('GOGGridCols', FGOGGridCols);
  P.Sub_0089713C('GRStateTargetAngle', FGRStateTargetAngle);
  P.Sub_00896E90('GRMakeCollectingPoints', FGRMakeCollectingPoints);
  P.Sub_0089713C('GRStretchFactor', FGRStretchFactor);
  P.Sub_008970B0('GRStretchBrushCols', FGRStretchBrushCols);
  P.Sub_00897600('GRStretchBrushTrgPos', FGRStretchBrushTrgPos, 3);
  P.Sub_0089713C('GRStretchBrushTrgAngle', FGRStretchBrushTrgAngle);
  P.Sub_00897600('GRStretchBrushHDir', FGRStretchBrushHDir, 3);
  P.Sub_008970B0('GRStretchBrushTag', FGRStretchBrushTag);
end;

{ 0x7A3FBC }
procedure TXActionGroup.Sub_007A29A0(Source: TXAction);
var
  S: TXActionGroup;
begin
  inherited Sub_007A29A0(Source);
  if not (Source is TXActionGroup) then Exit;
  S := TXActionGroup(Source);
  FGroupName := S.FGroupName;
  FPlayerName := S.FPlayerName;
  FSMStateName := S.FSMStateName;
  FSMVariables.Assign(S.FSMVariables);
  FGREnabled := S.FGREnabled;
  FGRStateTargetObjectPlayerName := S.FGRStateTargetObjectPlayerName;
  FGRStateTargetObjectGroupName := S.FGRStateTargetObjectGroupName;
  FGRStateTargetObjectCustomName := S.FGRStateTargetObjectCustomName;
  FGRStateTargetPosition.Sub_00890CD0(S.FGRStateTargetPosition.FCoords);
  FGRMinX := S.FGRMinX;
  FGRMinY := S.FGRMinY;
  FGROffsetX := S.FGROffsetX;
  FGROffsetY := S.FGROffsetY;
  FGRRandomOffset := S.FGRRandomOffset;
  FGRAngle := S.FGRAngle;
  FGRPermitWidthReflection := S.FGRPermitWidthReflection;
  FGRPermitHeightReflection := S.FGRPermitHeightReflection;
  FGRSmoothPointsEnd := S.FGRSmoothPointsEnd;
  FGRSmoothPointsStart := S.FGRSmoothPointsStart;
  FGRUseArrowAngle := S.FGRUseArrowAngle;
  FGOGNeedDefragmentation := S.FGOGNeedDefragmentation;
  FGOGGridFormat := S.FGOGGridFormat;
  FGOGMinCols := S.FGOGMinCols;
  FGOGMaxCols := S.FGOGMaxCols;
  FGOGGridCols := S.FGOGGridCols;
  FGRStateTargetAngle := S.FGRStateTargetAngle;
  FGRMakeCollectingPoints := S.FGRMakeCollectingPoints;
  FGRStretchFactor := S.FGRStretchFactor;
  FGRStretchBrushCols := S.FGRStretchBrushCols;
  FGRStretchBrushTrgPos := S.FGRStretchBrushTrgPos;
  FGRStretchBrushTrgAngle := S.FGRStretchBrushTrgAngle;
  FGRStretchBrushHDir := S.FGRStretchBrushHDir;
  FGRStretchBrushTag := S.FGRStretchBrushTag;
end;

{ 0x7A41A4 }
procedure TXActionGroup.Sub_007A29C4;
var
  Group: TXGroup;
  Pos: TAffineVector;
  Grid: TXGameObjectsGrid;
begin
  Group := TXGroup(Sub_007A2DD0);
  if Group <> nil then
  begin
    Pos := FGRStateTargetPosition.Sub_00890D28;
    Group.Sub_007B1F64(FSMStateName, Sub_007A2E14, Pos);
    Group.FEnabled := FGREnabled;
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
    Grid := Group.FGameObjectsGrid;
    Grid.FField0529 := FGOGNeedDefragmentation;
    Grid.Sub_007C255C(FGOGGridFormat);
    Grid.Member1072 := FGOGMinCols;
    Grid.Member1062 := FGOGMaxCols;
    Grid.Sub_007C2544(FGOGGridCols);
    Group.SetStateTargetAngle(FGRStateTargetAngle);
    Group.FMakeCollectingPoints := FGRMakeCollectingPoints;
    Group.FStretchFactor := FGRStretchFactor;
    Group.FField0819 := FGRStretchBrushCols;
    Group.FField0822 := FGRStretchBrushTrgPos;
    Group.FField0820 := FGRStretchBrushTrgAngle;
    Group.FField0821 := FGRStretchBrushHDir;
    Group.FUnknown108 := FGRStretchBrushTag;
    Group.FGameObjectsGrid.Sub_007C0540;
    Group.Sub_007B0508;
  end;
  inherited Sub_007A29C4;
end;

{ 0x7A430C }
procedure TXActionGroup.Sub_007A430C(Group: TObject);
var
  G: TXGroup;
  T: TObject;
begin
  if Group = nil then Exit;
  G := TXGroup(Group);
  FGroupName := G.FName;
  FPlayerName := G.GetPlayerName;
  FSMStateName := G.FStateMachine.Sub_00863B2C;
  G.FStateMachine.FStack.Sub_00865750(FSMVariables);
  FGREnabled := G.FEnabled;
  T := G.FStateTargetObject;
  if T is TXGroup then
  begin
    FGRStateTargetObjectCustomName := '';
    FGRStateTargetObjectPlayerName := TXGroup(G.FStateTargetObject).GetPlayerName;
    FGRStateTargetObjectGroupName := TXGroup(G.FStateTargetObject).FName;
  end
  else if T is TXGameObject then
  begin
    FGRStateTargetObjectGroupName := '';
    FGRStateTargetObjectPlayerName := TXGameObject(G.FStateTargetObject).Sub_007C7E58;
    FGRStateTargetObjectCustomName := TXGameObject(G.FStateTargetObject).Sub_007C7D48;
  end
  else
  begin
    FGRStateTargetObjectPlayerName := '';
    FGRStateTargetObjectGroupName := '';
    FGRStateTargetObjectCustomName := '';
  end;
  FGRStateTargetPosition.Sub_00890CD0(G.FStateTargetPosition.FCoords);
  FGRMinX := G.FMinX;
  FGRMinY := G.FMinY;
  FGROffsetX := G.FOffsetX;
  FGROffsetY := G.FOffsetY;
  FGRRandomOffset := G.FRandomOffset;
  FGRAngle := G.FAngle;
  FGRPermitWidthReflection := G.FPermitWidthReflection;
  FGRPermitHeightReflection := G.FPermitHeightReflection;
  FGRSmoothPointsEnd := G.FSmoothPointsEnd;
  FGRSmoothPointsStart := G.FSmoothPointsStart;
  FGRUseArrowAngle := G.FUseArrowAngle;
  FGOGNeedDefragmentation := G.FGameObjectsGrid.FField0529;
  FGOGGridFormat := G.FGameObjectsGrid.Member1135;
  FGOGMinCols := G.FGameObjectsGrid.Member1072;
  FGOGMaxCols := G.FGameObjectsGrid.Member1062;
  FGOGGridCols := G.FGameObjectsGrid.Width;
  FGRStateTargetAngle := G.FStateTargetAngle;
  FGRMakeCollectingPoints := G.FMakeCollectingPoints;
  FGRStretchFactor := G.FStretchFactor;
  FGRStretchBrushCols := G.FField0819;
  FGRStretchBrushTrgPos := G.FField0822;
  FGRStretchBrushTrgAngle := G.FField0820;
  FGRStretchBrushHDir := G.FField0821;
  FGRStretchBrushTag := G.FUnknown108;
end;

{ ---------------------------------------------------------------- TXScenario }

{ 0x7A48D0 }
constructor TXScenario.Create(AOwner: TXScenarioList);
begin
  FActions := TPersistentObjectList.Create;
  FOwner := AOwner;
  FName := '';
  FTime := 0;
  FState := 0;
  FIndex := 0;
  FRecordLock := False;
end;

{ 0x7A4930 }
destructor TXScenario.Destroy;
begin
  Sub_007A4B14;
  FActions.Free;
  inherited Destroy;
end;

{ 0x7A4564 }
function TXScenario.Sub_007A4564: TObject;
begin
  if FOwner <> nil then
    Result := FOwner.FOwner
  else
    Result := nil;
end;

{ 0x7A4574 }
function TXScenario.Sub_007A4574: TObject;
begin
  if FOwner <> nil then
    Result := FOwner.Sub_007A4B20
  else
    Result := nil;
end;

{ 0x7A4588 }
function TXScenario.Sub_007A4588: TXStateMachine;
begin
  if FOwner <> nil then
    Result := FOwner.FStateMachine
  else
    Result := nil;
end;

{ 0x7A4598 }
function TXScenario.Sub_007A4598: TXAction;
begin
  if (FIndex >= 0) and (FIndex < Sub_007A4B0C) then
    Result := Sub_007A45D4(FIndex)
  else
    Result := nil;
end;

{ 0x7A45C0 }
function TXScenario.Sub_007A45C0: TObject;
begin
  if FOwner <> nil then
    Result := FOwner.Sub_007A4B30
  else
    Result := nil;
end;

{ 0x7A45D4 }
function TXScenario.Sub_007A45D4(Index: Integer): TXAction;
begin
  Result := TXAction(FActions.Sub_0089DF30(Index));
end;

{ 0x7A45E8 }
procedure TXScenario.Sub_007A45E8(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream = nil then Exit;
  ValueReader.Sub_00846A88(Stream, FName);
  N := Sub_007A4B0C;
  Stream.Write(N, 4);
  for I := 0 to Sub_007A4B0C - 1 do
  begin
    ValueReader.Sub_00846A88(Stream, AnsiString(Sub_007A45D4(I).ClassName));
    Sub_007A45D4(I).Sub_007A2734(Stream);
  end;
  Stream.Write(FRecordLock, 1);
  Stream.Write(FTime, 8);
  Stream.Write(FState, 1);
  Stream.Write(FIndex, 4);
end;

{ 0x7A46F4 }
procedure TXScenario.Sub_007A46F4(Stream: TStream; Append: Boolean);
var
  N, I: Integer;
  S: String;
begin
  if Stream = nil then Exit;
  if not Append then
    Sub_007A4B14;
  FName := ValueReader.Sub_00846A44(Stream);
  Stream.Read(N, 4);
  for I := 1 to N do
  begin
    S := ValueReader.Sub_00846A44(Stream);
    if SameText(S, 'TXAction') then
      Sub_007A4AEC(TXAction).Sub_007A276C(Stream)
    else if SameText(S, 'TXActionCamera') then
      Sub_007A4AEC(TXActionCamera).Sub_007A276C(Stream)
    else if SameText(S, 'TXActionCameraTrack') then
      Sub_007A4AEC(TXActionCameraTrack).Sub_007A276C(Stream)
    else if SameText(S, 'TXActionGroup') then
      Sub_007A4AEC(TXActionGroup).Sub_007A276C(Stream);
  end;
  Stream.Read(FRecordLock, 1);
  Stream.Read(FTime, 8);
  Stream.Read(FState, 1);
  Stream.Read(FIndex, 4);
end;

{ 0x7A4964 }
procedure TXScenario.Sub_007A4964(const ProgressTime: TProgressTimes);
begin
  case FState of
    1:
      FTime := TXDateTimeManager(Sub_007A45C0).GetCurrentIntervalFactor * ProgressTime.deltaTime + FTime;
    2:
      if Sub_007A4598 <> nil then
      begin
        FTime := TXDateTimeManager(Sub_007A45C0).GetCurrentIntervalFactor * ProgressTime.deltaTime + FTime;
        if NotTrue(Sub_007A4598.FDeltaTime > FTime) then
        begin
          Sub_007A4598.Sub_007A29C4;
          FTime := FTime - Sub_007A4598.FDeltaTime;
          Inc(FIndex);
          if Assigned(FOwner.FOnActionPlayed) then
            FOwner.FOnActionPlayed(Self);
        end;
      end
      else
        Sub_007A4A88;
  end;
end;

{ 0x7A4A00 }
procedure TXScenario.Sub_007A4A00(Group: TObject);
var
  A: TXAction;
  SM: TXStateMachine;
begin
  if FRecordLock then Exit;
  SM := TXGroup(Group).FStateMachine;
  if SM.FCurrentState = nil then Exit;
  if (SM.FCurrentState.FFlags and 1) = 0 then Exit;
  FRecordLock := True;
  A := Sub_007A4AEC(TXActionGroup);
  TXActionGroup(A).Sub_007A430C(Group);
  A.Sub_007A2720(FTime);
  FTime := 0;
  if Assigned(FOwner.FOnActionRecorded) then
    FOwner.FOnActionRecorded(Self);
end;

{ 0x7A4A6C }
procedure TXScenario.Sub_007A4A6C;
begin
  FRecordLock := False;
end;

{ 0x7A4A74 }
procedure TXScenario.Sub_007A4A74;
begin
  FState := 2;
  FTime := 0;
  FIndex := 0;
end;

{ 0x7A4A88 }
procedure TXScenario.Sub_007A4A88;
begin
  FState := 0;
end;

{ 0x7A4A90 }
procedure TXScenario.Sub_007A4A90;
begin
  if FState <> 2 then Exit;
  while Sub_007A4598 <> nil do
  begin
    if not Sub_007A4598.FCanPlayImmediately then Exit;
    FTime := 0;
    Sub_007A4598.Sub_007A29C4;
    Inc(FIndex);
    if Assigned(FOwner.FOnActionPlayed) then
      FOwner.FOnActionPlayed(Self);
  end;
  Sub_007A4A88;
end;

{ 0x7A4AEC }
function TXScenario.Sub_007A4AEC(AClass: TXActionClass): TXAction;
begin
  Result := AClass.Create(Self);
  FActions.Sub_0089DD90(Result);
end;

{ 0x7A4B0C }
function TXScenario.Sub_007A4B0C: Integer;
begin
  Result := FActions.FCount;
end;

{ 0x7A4B14 }
procedure TXScenario.Sub_007A4B14;
begin
  FActions.Clean;
end;

{ ---------------------------------------------------------------- TXScenarioList }

{ 0x7A4DAC }
constructor TXScenarioList.Create(AOwner: TObject);
begin
  FScenarios := TPersistentObjectList.Create;
  FOwner := AOwner;
  FStateMachine := TXStateMachine.Create;
  FCurrent := -1;
end;

{ 0x7A4E04 }
destructor TXScenarioList.Destroy;
begin
  Sub_007A4E90;
  FScenarios.Free;
  FStateMachine.Free;
  inherited Destroy;
end;

{ 0x7A4B20 }
function TXScenarioList.Sub_007A4B20: TObject;
begin
  if FOwner <> nil then
    Result := TXPlayers(FOwner).FProject
  else
    Result := nil;
end;

{ 0x7A4B30 }
function TXScenarioList.Sub_007A4B30: TObject;
begin
  if Sub_007A4B20 <> nil then
    Result := TXProject(Sub_007A4B20).GetDateTimeManager
  else
    Result := nil;
end;

{ 0x7A4B50 }
procedure TXScenarioList.Sub_007A4B50;
begin
  if Sub_007A4B94 = nil then Exit;
  if Sub_007A4B94.FState = 2 then
    Sub_007A4B94.Sub_007A4A88
  else if Sub_007A4B94.FState = 1 then
    Sub_007A4B94.Sub_007A4A6C;
end;

{ 0x7A4B94 }
function TXScenarioList.Sub_007A4B94: TXScenario;
begin
  if (FCurrent >= 0) and (FCurrent < FScenarios.FCount) then
    Result := TXScenario(FScenarios.Sub_0089DF30(FCurrent))
  else
    Result := nil;
end;

{ 0x7A4BBC }
procedure TXScenarioList.Sub_007A4BBC(Index: Integer);
begin
  Sub_007A4B50;
  FCurrent := Index;
end;

{ 0x7A4BD0 }
function TXScenarioList.Sub_007A4BD0: String;
begin
  if Sub_007A4B94 <> nil then
    Result := Sub_007A4B94.FName
  else
    Result := '';
end;

{ 0x7A4C00 }
procedure TXScenarioList.Sub_007A4C00(const Name: String);
begin
  Sub_007A4B50;
  FCurrent := Sub_007A4EA8(Name);
end;

{ 0x7A4C1C }
function TXScenarioList.Sub_007A4C1C: Byte;
begin
  if Sub_007A4B94 <> nil then
    Result := Sub_007A4B94.FState
  else
    Result := 0;
end;

{ 0x7A4C3C }
function TXScenarioList.Sub_007A4C3C(Index: Integer): TXScenario;
begin
  Result := TXScenario(FScenarios.Sub_0089DF30(Index));
end;

{ 0x7A4C50 }
procedure TXScenarioList.Sub_007A4C50(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream = nil then Exit;
  N := Sub_007A4E88;
  Stream.Write(N, 4);
  for I := 0 to Sub_007A4E88 - 1 do
    Sub_007A4C3C(I).Sub_007A45E8(Stream);
  FStateMachine.Sub_00863620(Stream);
  ValueReader.Sub_00846A88(Stream, Sub_007A4BD0);
end;

{ 0x7A4D04 }
procedure TXScenarioList.Sub_007A4D04(Stream: TStream; Append: Boolean);
var
  N, I: Integer;
begin
  if Stream = nil then Exit;
  if not Append then
    Sub_007A4E90;
  Stream.Read(N, 4);
  for I := 1 to N do
    Sub_007A4E64.Sub_007A46F4(Stream, False);
  FStateMachine.Sub_00863780(Stream);
  Sub_007A4C00(ValueReader.Sub_00846A44(Stream));
end;

{ 0x7A4E40 }
procedure TXScenarioList.Sub_007A4E40(const ProgressTime: TProgressTimes);
begin
  if Sub_007A4B94 <> nil then
    Sub_007A4B94.Sub_007A4964(ProgressTime);
end;

{ 0x7A4E64 }
function TXScenarioList.Sub_007A4E64: TXScenario;
begin
  Result := TXScenario.Create(Self);
  FScenarios.Sub_0089DD90(Result);
end;

{ 0x7A4E88 }
function TXScenarioList.Sub_007A4E88: Integer;
begin
  Result := FScenarios.FCount;
end;

{ 0x7A4E90 }
procedure TXScenarioList.Sub_007A4E90;
begin
  Sub_007A4C00('');
  FScenarios.Clean;
end;

{ 0x7A4EA8 }
function TXScenarioList.Sub_007A4EA8(const Name: String): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Sub_007A4E88 - 1 do
    if SameText(Name, TXScenario(FScenarios.Sub_0089DF30(I)).FName) then
    begin
      Result := I;
      Exit;
    end;
end;

{ ---------------------------------------------------------------- function forms }

function Sub_007A4B94(List: TObject): TXScenario;
begin
  Result := TXScenarioList(List).Sub_007A4B94;
end;

procedure Sub_007A4BBC(List: TObject; Index: Integer);
begin
  TXScenarioList(List).Sub_007A4BBC(Index);
end;

procedure Sub_007A4C00(List: TObject; const Name: String);
begin
  TXScenarioList(List).Sub_007A4C00(Name);
end;

procedure Sub_007A4A74(Scenario: TObject);
begin
  TXScenario(Scenario).Sub_007A4A74;
end;

procedure Sub_007A4A88(Scenario: TObject);
begin
  TXScenario(Scenario).Sub_007A4A88;
end;

procedure Sub_007A4A90(Scenario: TObject);
begin
  TXScenario(Scenario).Sub_007A4A90;
end;

end.
