unit XManager;
{$I oc3.inc}

{ Edit and game (input/command) managers of the project. Field layout from port\decl\XManager.pas (TXGameManager)
  and the disassembly of decomp\game-g\cossacks.exe (raw +$xx fields named by their 32-bit offset).
  Routines marked "PORT: not yet ported" still need their body from the bundle/disassembly. }

interface

uses Classes, Types, Controls, OSWMisc, OSWPersistentClasses, OSWVectorTypes, XCmd, XPicked,
  XStretchBrush, XGameObject, XGui;

type
  TXManagerVector2 = array[0..1] of Single;   { X, Z pair passed by address (0x7414A8, 0x7414D4, 0x74209C) }
  PXManagerVector2 = ^TXManagerVector2;

  TXEditManager = class(TObject)
  public { t5: FField0164 read by XDScriptGameObject }
    FProject: TObject;                           { 04 TXProject }
    FField0008: LongWord;                        { 08 pending command bits 0..31 }
    FField000C: array[0..$157] of Byte;          { 0C..163 (not recovered yet) }
    FField0164: TXPickedObjects;                 { 164 class 0x75DC9C }
    FField0168: array[0..$183] of Byte;          { 168..2EB (not recovered yet) }
    FField02EC: TPersistentObjectList;           { 2EC }
  public
    constructor Create(AProject: TObject);                                     { 0x73C290 }
    destructor Destroy; override;                                              { 0x73C2E8 }
    function Sub_0073C328: Boolean;                                            { mouse navigation mode }
    procedure Sub_0073C330(Sender: TObject; const DeltaTime, NewTime: Double); { progress }
    procedure Sub_0073D864;                                                    { reset }
    procedure Sub_0073DA98;
    procedure Sub_0073DAB8;
    procedure Sub_0073DBDC(N: Byte);                                           { include command bit }
    procedure Sub_0073DBF4(N: Byte);                                           { exclude command bit }
    procedure Sub_0073DC0C;                                                    { clear command bits }
    function Sub_0073DC1C(N: Byte): Boolean;                                   { command bit set }
    procedure Sub_0073DC30(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure Sub_0073E7BC(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Sub_0073E7D4(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Sub_0073E7EC(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure Sub_0073E804(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Sub_0073E80C(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Sub_0073E814(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure Sub_0073E82C(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
      var Handled: Boolean);
    property Field164: TXPickedObjects read FField0164;
    property FPickedObjects: TXPickedObjects read FField0164;
  end;

  TXGameManager = class(TObject)
  public
    FProject: TObject; { 04 TXProject }
    FField0590: Word; { 08 pending command bits 0..15 }
    FField000C: Integer; { 0C }
    FField0010: Integer; { 10 }
    FField0014: Integer; { 14 }
    FField0018: Integer; { 18 }
    FField001C: TAffineVector; { 1C }
    FField0028: TAffineVector; { 28 }
    FField0034: array[0..5] of Integer; { 34 }
    FField004C: Byte; { 4C selection-brush state }
    FField0050: array[0..9] of Integer; { 50 }
    FField0078: TAffineVector; { 78 }
    FField0084: TAffineVector; { 84 }
    FField0090: Byte; { 90 arrow-brush state }
    FField0094: Integer; { 94 }
    FField0098: Integer; { 98 }
    FField009C: Integer; { 9C }
    FField00A0: Integer; { A0 }
    FField00A4: TAffineVector; { A4 }
    FField00B0: TAffineVector; { B0 }
    FField00BC: TAffineVector; { BC }
    FField00C8: TAffineVector; { C8 }
    FField00D4: Byte; { D4 stretch-brush state }
    FField0261: TAffineVector; { D8 }
    FField0258: Single; { E4 }
    FField0259: Single; { E8 }
    FField0260: Single; { EC }
    FPickedObjects: TXPickedGameObjects; { F0 }
    FCommands: TXCmds; { F4 }
    FActiveCommand: TXCmd; { F8 }
    FField0175: TObject; { FC }
    FCommandTarget: TOSWCoordinates; { 100 }
    FCommandMode: Byte; { 104 }
    FPlayer: TObject; { 108 TXPlayer }
    FField010C: Single; { 10C camera wheel step }
    FField0110: Single; { 110 camera speed factor }
    FField0487: TShiftState; { 114 }
    FCameraControlMode: Byte; { 115 }
    FField0180: Boolean; { 116 }
    FField0179: Boolean; { 117 }
    FField0830: Boolean; { 118 }
    FField0600: Byte; { 119 }
    FField0101: Boolean; { 11A }
    FRestrictSelection: Boolean; { 11B }
    FField0756: Boolean; { 11C }
    FField0829: TXFormationLogicBase; { 120 }
    FField0759: Integer; { 124 }
    FSelectionChanged: Boolean; { 128 }
    FMouseState: Byte; { 129 }
    FField0758: TPersistentObjectList; { 12C }
    FField0827: TXStretchGroupCollection; { 130 }
    FField0836: Boolean; { 134 }
    FField0599: Boolean; { 135 }
    FField1011: Boolean; { 136 }
    FField0831: Boolean; { 137 }
    FField0835: TAffineVector; { 138 }
    FField0832: TAffineVector; { 144 }
    FStretchGameObject: TXGameObject; { 150 }
    FField0833: TAffineVector; { 154 }
    FStretchBrushLocked: Boolean; { 160 }
    FField0839: TAffineVector; { 164 }
    FField0837: TAffineVector; { 170 }
    FStretchBrushLockedOffset: Single; { 17C }
    FField0838: TAffineVector; { 180 }
    FField0834: TPersistentObjectList; { 18C }
    FField0762: Boolean; { 190 }
    constructor Create(AProject: TObject);                                     { 0x740950 }
    destructor Destroy; override;                                              { 0x740A48 }
    function GetGuiBaseControl: TXBaseControl;                                 { 0x7406D0 }
    function GetTerrain: TObject;                                              { 0x7406DC render tree +B4 }
    function GetSelectionBrush: TObject;                                       { 0x740700 render tree +C8 }
    function GetArrowBrush: TObject;                                           { 0x740724 render tree +F0 }
    function GetRenderTree: TObject;                                           { 0x740748 }
    function GetCameraList: TObject;                                           { 0x740754 render tree +BC }
    procedure SetGUIGameCursor(Value: Byte);                                   { 0x740768 }
    procedure SetGUICommand(Value: TXCmd);                                     { 0x740770 }
    procedure SetGUICommandTargetPosition(const Value: TVector);               { 0x74085C }
    function GetPlayers: TObject;                                              { 0x740868 }
    procedure SetPlayer(Value: TObject);                                       { 0x740878 }
    procedure SetDirectPlayer(Value: TObject);                                 { 0x7408E4 }
    function GetGroups: TObject;                                               { 0x74093C }
    procedure Sub_0073EFCC(var Value: Single; X, Y: Single);                   { height callback of the brushes }
    procedure Sub_0073EFF0;
    procedure Sub_0073F45C;
    procedure Sub_0073F868;
    function Sub_0073FA38(AList: TPersistentObjectList; const AFrom, ATo: TAffineVector; var AObject: TObject;
      var AHit: TAffineVector): Boolean; overload;                              { ray pick (nested 0x73F8F8) }
    function Sub_0073FA38(AList: PtrInt; const AFrom, ATo: TAffineVector; var AObject: TObject;
      var AHit: TAffineVector): Boolean; overload;                              { AList = 0 (nil) callers }
    procedure Sub_0073FC60(AGroups: TXStretchGroupCollection);
    procedure Sub_0073FD54;
    procedure Sub_00740AB8(Sender: TObject; const DeltaTime, NewTime: Double); { progress }
    procedure Sub_00741258;                                                    { reset }
    function Sub_007413D0: Byte;
    procedure Sub_007413D4(Value: Byte);
    procedure Sub_007413E8;
    procedure Sub_00741438;
    function Sub_0074148C: Byte;
    procedure Sub_00741494(Value: Byte);
    procedure Sub_007414A8(const P: TXManagerVector2);
    procedure Sub_007414D4(const P: TXManagerVector2);
    procedure Sub_007414F0(A: Single);
    procedure Sub_00741510(A, B: Single);
    procedure Sub_00741538(N: Byte);                                           { include command bit }
    procedure Sub_0074155C(N: Byte);                                           { exclude command bit }
    procedure Sub_00741574;
    function Sub_007415A0(N: Byte): Boolean;                                   { command bit set }
    procedure Sub_007415B4(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure Sub_007417E4(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Sub_0074191C(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Sub_00741B50(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
      var Handled: Boolean);
    procedure Sub_00741BE8(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure Sub_00741C00(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure Sub_00741C18(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Sub_00741C54(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Sub_00741C90;
    procedure Sub_00742010(A: TObject);
    procedure Sub_00742054(Node: TObject);                                     { load }
    procedure Sub_0074206C(Node: TObject);                                     { save }
    function GetStretchBrush: TXStretchBrush;                                  { 0x742070 render tree +138 }
    function Sub_00742094: Byte;
    procedure Sub_0074209C(const P: TXManagerVector2; A, B: Integer);
    procedure Sub_007420D8(const P: TXManagerVector2; X, Y: Integer);           { P unused (as native) }
    procedure Sub_007422B8(Value: Byte);
    procedure Sub_007422CC;
    procedure Sub_007422D0;
    function Sub_007424B8: Boolean;                                            { GetIsMouseNavigationMode }
    procedure SetCameraControlMode(Value: Byte);                               { 0x7424C0 }
    procedure SetFormationSLogic(Value: TXFormationLogicBase);                 { 0x7424FC }
    procedure Sub_00742518(Value: Byte);                                       { begin the selection rectangle (mode) }
    procedure Sub_007425E0;                                                    { begin update }
    procedure Sub_00742600;                                                    { end update }
    procedure Sub_00742628(Clear: Boolean);
    procedure Sub_00742674;
    procedure Sub_00742688;
    procedure Sub_00742890(Clear: Boolean);
    procedure Sub_00742918;
    procedure SetUseTargetBrush(Value: Boolean);                               { 0x742A2C }
    function Sub_00742A48: Boolean;
    procedure Sub_00742AA0(Value: Single);
    procedure Sub_00742AB0(Value: Single);
    function GetIsMouseNavigationMode: Boolean;
    property F130: TXStretchGroupCollection read FField0827;
    property FField108: TObject read FPlayer;
  end;

{ standalone form used by the script layer (XDScriptProject 0x6AE538) }
procedure Sub_00742518(GM: TXGameManager; Value: Byte);

implementation

uses OSWGeometry, OSWScene, XProject, XPlayer, XRenderer, XCamera, XSelectionBrush, GameUnit214, XTerrain,
  XArrowBrush, GameUnit245, XButton;

procedure Sub_00742518(GM: TXGameManager; Value: Byte);
begin
  GM.Sub_00742518(Value);
end;

{ TXEditManager }

constructor TXEditManager.Create(AProject: TObject);
begin
  inherited Create;
  FProject := AProject;
  FField0164 := TXPickedObjects.Create(FProject);
  Sub_0073D864;
end;

destructor TXEditManager.Destroy;
begin
  FField0164.Free;
  FField02EC.Sub_0089E1B4;
  inherited Destroy;
end;

function TXEditManager.Sub_0073C328: Boolean;
begin
  Result := Sub_0073DC1C(6);
end;

procedure TXEditManager.Sub_0073C330(Sender: TObject; const DeltaTime, NewTime: Double);
begin
  // PORT: not yet ported (0x73C330, 5382 bytes)
end;

procedure TXEditManager.Sub_0073D864;
begin
  // PORT: not yet ported (0x73D864)
end;

procedure TXEditManager.Sub_0073DA98;
begin
  // PORT: not yet ported (0x73DA98)
end;

procedure TXEditManager.Sub_0073DAB8;
begin
  // PORT: not yet ported (0x73DAB8)
end;

procedure TXEditManager.Sub_0073DBDC(N: Byte);
begin
  if N <= 31 then
    FField0008 := FField0008 or (LongWord(1) shl (N and $7F));
end;

procedure TXEditManager.Sub_0073DBF4(N: Byte);
begin
  if N <= 31 then
    FField0008 := FField0008 and not (LongWord(1) shl (N and $7F));
end;

procedure TXEditManager.Sub_0073DC0C;
begin
  FField0008 := 0;
end;

function TXEditManager.Sub_0073DC1C(N: Byte): Boolean;
begin
  Result := (N <= 31) and ((FField0008 shr (N and $7F)) and 1 <> 0);
end;

procedure TXEditManager.Sub_0073DC30(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  // PORT: not yet ported (0x73DC30)
end;

procedure TXEditManager.Sub_0073E7BC(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  Sub_0073DC30(Sender, Shift, X, Y);
end;

procedure TXEditManager.Sub_0073E7D4(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  Sub_0073DC30(Sender, Shift, X, Y);
end;

procedure TXEditManager.Sub_0073E7EC(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
end;

procedure TXEditManager.Sub_0073E804(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
end;

procedure TXEditManager.Sub_0073E80C(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
end;

procedure TXEditManager.Sub_0073E814(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
end;

procedure TXEditManager.Sub_0073E82C(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin
  // PORT: not yet ported (0x73E82C)
end;

{ TXGameManager }

constructor TXGameManager.Create(AProject: TObject);
begin
  inherited Create;
  FField010C := 1.0;   { +10C camera wheel step }
  FField0110 := 0.5;   { +110 camera speed factor }
  FProject := AProject;
  FField0758 := TPersistentObjectList.Create;
  FPickedObjects := TXPickedGameObjects.Create(FProject);
  FCommands := TXCmds.Create;
  FCommandTarget := TOSWCoordinates.Create(nil);
  FPlayer := nil;
  FField0101 := False;
  FRestrictSelection := True;
  FField0827 := nil;
  FField1011 := True;
  FField0831 := False;
  FField0834 := TPersistentObjectList.Create;
  FField0834.FOwnsItems := False;
  FField0762 := True;
  Sub_00741258;
  FPickedObjects.FEnableEvent := True;
end;

destructor TXGameManager.Destroy;
begin
  FField0758.Free;
  FPickedObjects.Free;
  FCommands.Free;
  FCommandTarget.Free;
  FField0827.Free;
  FField0834.Free;
  inherited Destroy;
end;

function TXGameManager.GetGuiBaseControl: TXBaseControl;
begin
  Result := TXProject(FProject).GetGuiBaseControl;
end;

function TXGameManager.GetRenderTree: TObject;
begin
  Result := TXProject(FProject).GetRenderTree;
end;

function TXGameManager.GetTerrain: TObject;
begin
  if GetRenderTree <> nil then
    Result := TXRenderTree(GetRenderTree).FTerrain
  else
    Result := nil;
end;

function TXGameManager.GetSelectionBrush: TObject;
begin
  if GetRenderTree <> nil then
    Result := TXRenderTree(GetRenderTree).FSelectionBrush
  else
    Result := nil;
end;

function TXGameManager.GetArrowBrush: TObject;
begin
  if GetRenderTree <> nil then
    Result := TXRenderTree(GetRenderTree).FArrowBrush
  else
    Result := nil;
end;

function TXGameManager.GetCameraList: TObject;
begin
  Result := TXRenderTree(GetRenderTree).FCameraList;
end;

procedure TXGameManager.SetGUIGameCursor(Value: Byte);
begin
  FCommandMode := Value;
end;

procedure TXGameManager.SetGUICommand(Value: TXCmd);
var
  C: TXCmd;
begin
  FActiveCommand := Value;
  SetGUIGameCursor(0);
  Sub_00741574;
  FField0175 := nil;
  FCommandTarget.Sub_00890CD0(NullHmgVector);
  if FActiveCommand = nil then
    Exit;
  C := FActiveCommand;
  if C.FNeedTargetUnit and C.FNeedTargetStretchLine then
    SetGUIGameCursor(2)
  else if C.FNeedTargetStretchLine then
    SetGUIGameCursor(1)
  else if FActiveCommand.FNeedTargetUnit and FActiveCommand.FNeedTargetArrowLine then
    SetGUIGameCursor(8)
  else
  begin
    C := FActiveCommand;
    if C.FNeedTargetUnit and C.FNeedTargetTerrain then
      SetGUIGameCursor(7)
    else if C.FNeedTargetArrowLine then
      SetGUIGameCursor(5)
    else if C.FNeedTargetUnit then
      SetGUIGameCursor(6)
    else if C.FNeedTargetTerrain then
      SetGUIGameCursor(4);
  end;
  if FCommandMode = 0 then
    Sub_00741538(9);
end;

procedure TXGameManager.SetGUICommandTargetPosition(const Value: TVector);
begin
  FCommandTarget.Sub_00890CD0(Value);
end;

function TXGameManager.GetPlayers: TObject;
begin
  if FProject <> nil then
    Result := TXProject(FProject).FPlayers
  else
    Result := nil;
end;

procedure TXGameManager.SetPlayer(Value: TObject);
begin
  Sub_00741258;
  FPlayer := Value;
  if Value <> nil then
    TXPlayer(Value).Sub_0078E444(2);
  if (FField0827 = nil) or (FField0827.Owner <> FPlayer) then
  begin
    FField0827.Free;
    FField0827 := TXStretchGroupCollection.Create(FPlayer);
    FField0827.FField0985 := True;
  end;
  TXProject(FProject).GetCamera.FField0139 := Value;
end;

procedure TXGameManager.SetDirectPlayer(Value: TObject);
begin
  FPlayer := Value;
  if (FField0827 = nil) or (FField0827.Owner <> FPlayer) then
  begin
    FField0827.Free;
    FField0827 := TXStretchGroupCollection.Create(FPlayer);
    FField0827.FField0985 := True;
  end;
  TXProject(FProject).GetCamera.FField0139 := Value;
end;

function TXGameManager.GetGroups: TObject;
begin
  if FPlayer <> nil then
    Result := TXPlayer(FPlayer).FGroups   { TXPlayer +30 }
  else
    Result := nil;
end;

procedure TXGameManager.Sub_0073EFCC(var Value: Single; X, Y: Single);
begin
  Value := TXTerrain(GetTerrain).Sub_0080FFE0(X, Y);
end;

procedure TXGameManager.Sub_0073EFF0;
begin
  // PORT: not yet ported (0x73EFF0, 1129 bytes: apply the selection rectangle)
end;

procedure TXGameManager.Sub_0073F45C;
begin
  // PORT: not yet ported (0x73F45C, 1034 bytes: update the selection brush)
end;

procedure TXGameManager.Sub_0073F868;
var
  V: TAffineVector;
begin
  if GetArrowBrush = nil then
    Exit;
  TXArrowBrush(GetArrowBrush).FStartPoint.Sub_00890D00(FField0078);
  TXArrowBrush(GetArrowBrush).FEndPoint.Sub_00890D00(FField0084);
  GameUnit245.Sub_005F2C64(FPickedObjects.FObjects, V);
  TXArrowBrush(GetArrowBrush).FField0757.Sub_00890D00(V);
  V := TXArrowBrush(GetArrowBrush).FStartPoint.Sub_00890D28;
  TXArrowBrush(GetArrowBrush).FField0763.Sub_00890D00(V);
end;

procedure TXGameManager.Sub_0073F8F8;
begin
  // PORT: body missing (0x73F8F8, 320 bytes)
end;

function TXGameManager.Sub_0073FA38(AMode: Integer; const AFrom, ATo: TAffineVector; var AObject: TObject;
  var AHit: TAffineVector): Boolean;
begin
  // PORT: not yet ported (0x73FA38, 552 bytes: ray pick)
  Result := False;
end;

procedure TXGameManager.Sub_0073FC60(AGroups: TObject);
begin
  // PORT: not yet ported (0x73FC60)
end;

procedure TXGameManager.Sub_0073FD54;
begin
  // PORT: not yet ported (0x73FD54, 2428 bytes: stretch brush placement)
end;

function TXGameManager.Sub_00740AB8(Sender: TObject; const DeltaTime, NewTime: Double): Integer;
begin
  // PORT: not yet ported (0x740AB8, 1945 bytes: per-frame command processing)
  Result := 0;
end;

procedure TXGameManager.Sub_00741258;
begin
  Sub_00741574;
  FField0759 := 0;
  FSelectionChanged := False;
  FField000C := 0;
  FField0010 := 0;
  FField0014 := 0;
  FField0018 := 0;
  FField001C := NullVector;
  FField0028 := NullVector;
  FField004C := 0;
  if GetSelectionBrush <> nil then
    TXSelectionBrush(GetSelectionBrush).Sub_00511668;
  Sub_004A21B4(FField0078, NullVector);
  Sub_004A21B4(FField0084, NullVector);
  FField0090 := 0;
  Sub_0073F868;
  FField00D4 := 0;
  FField0261 := NullVector;
  FField0258 := 0;
  FField0259 := 0;
  FField0260 := 0;
  FPickedObjects.Sub_0075E0FC;
  FCommands.Clear;
  GetGuiBaseControl.Sub_0076FD10;
  SetGUICommand(nil);
  FCommandMode := 0;
  FCameraControlMode := 1;
  FField0180 := True;
  FField0179 := True;
  FMouseState := 0;
  if (FField0827 = nil) or (FField0827.Owner <> FPlayer) then
  begin
    FField0827.Free;
    FField0827 := TXStretchGroupCollection.Create(FPlayer);
    FField0827.FField0985 := True;
  end;
  FStretchBrushLocked := False;
  FStretchGameObject := nil;
end;

function TXGameManager.Sub_007413D0: Byte;
begin
  Result := FField004C;
end;

procedure TXGameManager.Sub_007413D4(Value: Byte);
begin
  FField004C := Value;
  if Value <> 3 then
    Sub_00741538(3);
end;

procedure TXGameManager.Sub_007413E8;
var
  P: TXProject;
  V: TAffineVector;
begin
  P := TXProject(FProject);
  FField000C := P.FMouseX;
  FField0010 := P.FMouseY;
  if not FRestrictSelection then
  begin
    V := P.Sub_00716420(FField000C, FField0010);
    FField001C := V;
  end;
end;

procedure TXGameManager.Sub_00741438;
var
  P: TXProject;
  V: TAffineVector;
begin
  P := TXProject(FProject);
  FField0014 := P.FMouseX;
  FField0018 := P.FMouseY;
  if not FRestrictSelection then
  begin
    V := P.Sub_00716420(P.FMouseX, P.FMouseY);
    FField0028 := V;
  end;
end;

function TXGameManager.Sub_0074148C: Byte;
begin
  Result := FField0090;
end;

procedure TXGameManager.Sub_00741494(Value: Byte);
begin
  FField0090 := Value;
  if Value <> 0 then
    Sub_00741538(1);
end;

procedure TXGameManager.Sub_007414A8(const P: TXManagerVector2);
begin
  Sub_004A2188(FField0078, P[0], 0, -P[1]);
  FCommandTarget.Sub_00890D00(FField0078);
end;

procedure TXGameManager.Sub_007414D4(const P: TXManagerVector2);
begin
  Sub_004A2188(FField0084, P[0], 0, -P[1]);
end;

procedure TXGameManager.Sub_007414F0(A: Single);
begin
  Sub_00741538(5);
  FField0258 := A;
end;

procedure TXGameManager.Sub_00741510(A, B: Single);
begin
  Sub_00741538(6);
  FField0259 := A;
  FField0260 := B;
end;

procedure TXGameManager.Sub_00741538(N: Byte);
begin
  if (N > 15) or ((FField0590 shr (N and $7F)) and 1 = 0) then
    if N <= 15 then
      FField0590 := FField0590 or Word(1 shl (N and $7F));
end;

procedure TXGameManager.Sub_0074155C(N: Byte);
begin
  if N <= 15 then
    FField0590 := FField0590 and not Word(1 shl (N and $7F));
end;

procedure TXGameManager.Sub_00741574;
begin
  FField0590 := 0;
  FField0090 := 0;
  FField00D4 := 0;
  FField004C := 0;
  FField0830 := False;
end;

function TXGameManager.Sub_007415A0(N: Byte): Boolean;
begin
  Result := (N <= 15) and ((FField0590 shr (N and $7F)) and 1 <> 0);
end;

procedure TXGameManager.Sub_007415B4(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  // PORT: not yet ported (0x7415B4, mouse move)
end;

procedure TXGameManager.Sub_007417E4(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  // PORT: not yet ported (0x7417E4, mouse down)
end;

procedure TXGameManager.Sub_0074191C(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  // PORT: not yet ported (0x74191C, mouse up)
end;

procedure TXGameManager.Sub_00741B50(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin
  GetGuiBaseControl.Sub_0076BF8C(Sender, Shift, WheelDelta, MousePos);
  if (FCameraControlMode = 1) and FField0179 then
  begin
    if WheelDelta > 0 then
      Sub_007414F0(TXProject(FProject).GetCamera.FElasticDistance - FField010C)
    else
      Sub_007414F0(TXProject(FProject).GetCamera.FElasticDistance + FField010C);
  end;
end;

procedure TXGameManager.Sub_00741BE8(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
end;

procedure TXGameManager.Sub_00741C00(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
end;

procedure TXGameManager.Sub_00741C18(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  GameUnit214.Sub_005A2464(Key);
  GetGuiBaseControl.Sub_0076E864(Key, Shift);
  GetGuiBaseControl.Sub_007704C8;
end;

procedure TXGameManager.Sub_00741C54(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  GameUnit214.Sub_005A24B4(Key);
  GetGuiBaseControl.Sub_0076EABC(Key, Shift);
  GetGuiBaseControl.Sub_007704C8;
end;

procedure TXGameManager.Sub_00741C90;
begin
  // PORT: not yet ported (0x741C90, 894 bytes: selection changed)
end;

procedure TXGameManager.Sub_00742010(A: TObject);
begin
  TXProject(FProject).GetScene.Sub_004CFEDC;
  if (A is TXButton) and (TXButton(A).Tag <> 0) then
    SetGUICommand(TXCmd(TXButton(A).Tag));   { button +0C (Tag) holds its command }
  TXProject(FProject).GetScene.Sub_004CFEE0;
end;

procedure TXGameManager.Sub_00742054(Node: TObject);
begin
  FField010C := 1.0;
  FField0110 := 0.5;
end;

procedure TXGameManager.Sub_0074206C(Node: TObject);
begin
end;

function TXGameManager.GetStretchBrush: TXStretchBrush;
begin
  if GetRenderTree <> nil then
    Result := TXRenderTree(GetRenderTree).FStretchBrush
  else
    Result := nil;
end;

function TXGameManager.Sub_00742094: Byte;
begin
  Result := FField00D4;
end;

procedure TXGameManager.Sub_0074209C(const P: TXManagerVector2; A, B: Integer);
begin
  Sub_004A2188(FField00C8, P[0], 0, -P[1]);
  FField009C := A;
  FField00A0 := B;
end;

procedure TXGameManager.Sub_007420D8;
begin
  // PORT: not yet ported (0x7420D8, 480 bytes)
end;

procedure TXGameManager.Sub_007422B8(Value: Byte);
begin
  FField00D4 := Value;
  if Value <> 0 then
    Sub_00741538(2);
end;

procedure TXGameManager.Sub_007422CC;
begin
end;

procedure TXGameManager.Sub_007422D0;
begin
  // PORT: not yet ported (0x7422D0, 477 bytes)
end;

function TXGameManager.Sub_007424B8: Boolean;
begin
  Result := Sub_007415A0(6);
end;

function TXGameManager.GetIsMouseNavigationMode: Boolean;
begin
  Result := Sub_007424B8;
end;

procedure TXGameManager.SetCameraControlMode(Value: Byte);
var
  C: TXCamera;
begin
  FCameraControlMode := Value;
  TXProject(FProject).GetCamera.Sub_007AC124(Value = 1);
  C := TXProject(FProject).GetCamera;
  C.FField0230 := not C.FField0100;
end;

procedure TXGameManager.SetFormationSLogic(Value: TXFormationLogicBase);
begin
  if Value = nil then
    Value := TXPlayers(GetPlayers).FFrmPoint;   { players +74 }
  FField0829 := Value;
end;

procedure TXGameManager.Sub_00742518(Value: Byte);
var
  P: TXProject;
begin
  if Sub_007415A0(3) then
    Exit;
  Sub_00742890(True);
  if Value = 0 then
    Exit;
  SetGUICommand(nil);
  Sub_007425E0;
  FField0600 := Value;
  Sub_007413D4(1);
  Sub_007413E8;
  P := TXProject(FProject);
  FField000C := P.FMouse.DownPos.X;
  FField0010 := P.FMouse.DownPos.Y;
  FField0014 := P.FMouse.DownPos.X;
  FField0018 := P.FMouse.DownPos.Y;
  if not FRestrictSelection then
  begin
    FField001C := P.Sub_00716420(P.FMouse.DownPos.X, P.FMouse.DownPos.Y);
    FField0028 := P.Sub_00716420(P.FMouse.DownPos.X, P.FMouse.DownPos.Y);
  end;
end;

procedure TXGameManager.Sub_007425E0;
begin
  Inc(FField0759);
  if FField0759 = 1 then
    GetGuiBaseControl.Sub_0076FEFC;
end;

procedure TXGameManager.Sub_00742600;
begin
  if FField0759 > 0 then
  begin
    Dec(FField0759);
    if (FField0759 = 0) and FSelectionChanged then
      Sub_00741C90;
  end;
end;

procedure TXGameManager.Sub_00742628(Clear: Boolean);
begin
  if Sub_007415A0(3) then
  begin
    FField004C := 0;
    TXSelectionBrush(GetSelectionBrush).SetVisible(False);   { VMT +38 }
    Sub_0074155C(3);
    FField0600 := 0;
    Sub_00742600;
    if Clear then
      FActiveCommand := nil;
  end;
end;

procedure TXGameManager.Sub_00742674;
begin
  GetGuiBaseControl.Sub_0076FECC;
end;

procedure TXGameManager.Sub_00742688;
begin
  // PORT: not yet ported (0x742688, 517 bytes)
end;

procedure TXGameManager.Sub_00742890(Clear: Boolean);
begin
  if Sub_007415A0(2) then
  begin
    FField00D4 := 0;
    GetStretchBrush.Sub_00795CCC(False);
    Sub_0074155C(2);
    FCommandMode := 0;
    if Clear then
      FActiveCommand := nil;
  end;
  if Sub_007415A0(1) then
  begin
    FField00D4 := 0;
    TOSWBaseSceneObject(GetArrowBrush).SetVisible(False);   { VMT +38 }
    Sub_0074155C(1);
    FCommandMode := 0;
    if Clear then
      FActiveCommand := nil;
  end;
end;

procedure TXGameManager.Sub_00742918;
begin
  // PORT: not yet ported (0x742918)
end;

procedure TXGameManager.SetUseTargetBrush(Value: Boolean);
begin
  FField0836 := Value;
  GetStretchBrush.FField0846 := Value;
end;

function TXGameManager.Sub_00742A48: Boolean;
begin
  Result := not (Sub_004A323C(FField0094 - FField009C, FField0098 - FField00A0) < 25.0);
end;

procedure TXGameManager.Sub_00742AA0(Value: Single);
begin
  FField010C := Value;
end;

procedure TXGameManager.Sub_00742AB0(Value: Single);
begin
  FField0110 := Value;
end;

end.
