unit XTrackPoint;
{$I oc3.inc}

{ Track point of a game object (native unit XTrackPoint, code 0x7D08D0..0x7D6EFB): the list of way points, the
  movement modes (path, loop, ping-pong, reverse, group path), the preset driven acceleration/turning, the
  ballistic flight (jump) and the save-game state (format version 2). Ported literally from the disassembly of
  decomp/game-g/cossacks.exe (field layout from the constructor 0x7D2B88, the copy 0x7D2E38 and the save/load
  routines 0x7D4DD4/0x7D5494; instance size 0x178 on the 32-bit target). Float types and evaluation order follow the
  original x87 code: Single fields and locals, Double time slices, Extended temporaries. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, XGameObject, XTrackPointPreset;

type
  { set at +$49: e0 = animation by controller (0x7D1F6C), e1 = default, e2 = ballistic landing keeps the Y }
  TTrackFlag = (e0, e1, e2, e3, e4, e5, e6, e7);
  TTrackFlags = set of TTrackFlag;

  { VMT 0x7D07D8, size 0x18: a way point (pooled in G_009051F4) }
  TXTrackPointPointInfo = class(TObject)
  public
    FPosition: TAffineVector;                    { 04 }
    F10: Integer;                                { 10 group track index (0 = none) }
    F14: Boolean;                                { 14 fixed (not moved by the path search) }
  end;

  TXTrackPointAnimationEvent = procedure(Sender: TObject; var Done: Boolean) of object;

  { VMT 0x7D083C, size 0x178 }
  TXTrackPoint = class(TObject)
  private
    function GetMoving: Boolean;
    function GetVectorComponent(Index: Integer): Single;
    procedure SetVectorComponent(Index: Integer; Value: Single);
    function TargetDirection(Mode: Byte): TAffineVector;
    function AngleDeg(const A, B: TAffineVector): Single;
  public
    F4: Boolean;                                 { 04 }
    F8: TXGameObject;                            { 08 owner }
    FC: TPersistentObjectList;                   { 0C way points (TXTrackPointPointInfo) }
    F10: TAffineVector;                          { 10 external point }
    F1C: Boolean;                                { 1C use the external point }
    F20: TAffineVector;                          { 20 current target position }
    F2C: Integer;                                { 2C speed divisor (100) }
    F30: Single;                                 { 30 speed }
    F34: Integer;                                { 34 turn divisor (100) }
    F38: Single;                                 { 38 turn speed }
    F3C: Single;                                 { 3C reach distance }
    F40: Single;                                 { 40 turn cosine limit }
    F44: Integer;                                { 44 current point }
    FMoveMode: Byte;                             { 48 0 = stopped, 1..5 movement modes }
    F49: TTrackFlags;                            { 49 }
    F4C: AnsiString;                             { 4C state on start }
    F50: AnsiString;                             { 50 state on stop }
    F54: Single;                                 { 54 }
    F58: AnsiString;                             { 58 state on point }
    F5C: AnsiString;                             { 5C state at the end }
    F60: AnsiString;                             { 60 state at the first point }
    F64: AnsiString;                             { 64 }
    F68: AnsiString;                             { 68 state at the external point }
    F6C: Integer;                                { 6C index of F5C }
    F70: Integer;                                { 70 index of F74 }
    F74: AnsiString;                             { 74 }
    F78: TXGameObject;                           { 78 turn target }
    F7C: Byte;                                   { 7C turn mode }
    F80: TAffineVector;                          { 80 turn direction }
    F8C: TAffineVector;                          { 8C turn point }
    F98: AnsiString;                             { 98 state after the turn }
    F9C: Boolean;                                { 9C ballistic flight active }
    FA0: TAffineVector;                          { A0 flight start }
    FAC: TAffineVector;                          { AC flight end }
    FB8: TAffineVector;                          { B8 flight direction }
    FC4: Single;                                 { C4 flight angle (degrees) }
    FC8: Single;                                 { C8 flight speed }
    FCC: Single;                                 { CC flight time scale }
    FD0: Single;                                 { D0 }
    FD4: Single;                                 { D4 flight time }
    FD8: Single;                                 { D8 }
    FDC: Boolean;                                { DC orient along the flight }
    FE0: AnsiString;                             { E0 state on landing }
    FE4: Single;                                 { E4 time carried over }
    FE8: Integer;                                { E8 }
    FEC: TXTrackPointPreset;                     { EC preset }
    FF0: Single;                                 { F0 current speed }
    FF4: Single;                                 { F4 distance to the end }
    FF8: Single;                                 { F8 distance to the group stop }
    FFC: Byte;                                   { FC current move kind }
    FFD: Byte;                                   { FD move phase }
    FFE: Byte;                                   { FE wanted move kind }
    FFF: Boolean;                                { FF random animation frame }
    F100: TXTrackPointMoveInfo;                  { 100 previous move info }
    F104: TXTrackPointMoveInfo;                  { 104 current move info }
    F108: Boolean;                               { 108 }
    F10C: Single;                                { 10C wanted speed }
    F110: Single;                                { 110 base speed }
    F114: Boolean;                               { 114 align to the flagman }
    F115: Boolean;                               { 115 }
    F118: AnsiString;                            { 118 state on preset change }
    F11C: TXTrackPointPreset;                    { 11C pending preset }
    F120: AnsiString;                            { 120 pending animation }
    F124: Single;                                { 124 }
    F128: Integer;                               { 128 }
    F12C: Integer;                               { 12C group path index (-1 = own points) }
    F130: TAffineVectorList;                     { 130 group path points }
    F134: Boolean;                               { 134 }
    F138: Single;                                { 138 }
    F13C: Single;                                { 13C }
    F140: Single;                                { 140 }
    F144: Single;                                { 144 }
    F148: Single;                                { 148 }
    F14C: AnsiString;                            { 14C }
    F150: AnsiString;                            { 150 }
    F154: AnsiString;                            { 154 }
    F158: Boolean;                               { 158 }
    F15C: TObject;                               { 15C occupied castle wall cell (TXCastleWallCell) }
    F160: TObject;                               { 160 wanted castle wall cell (TXCastleWallCell) }
    F164: TObject;                               { 164 }
    F168: Boolean;                               { 168 path search on }
    F16C: Single;                                { 16C path search step }
    F170: Single;                                { 170 }
    F174: Integer;                               { 174 path search quad tree }

    constructor Create(AOwner: TXGameObject);                       { 0x7D2B88 }
    destructor Destroy; override;                                   { 0x7D2DB4 }
    function Sub_007D5D24: AnsiString; virtual;                     { slot 0: owner name }

    procedure Sub_007D0910(A: Single);                              { turn by A degrees }
    procedure Sub_007D09E4(var D: Double);                          { move forward }
    function Sub_007D0AD4(S: Single; D: Double): Boolean;           { turn to the target }
    function Sub_007D0BE4(P: TAffineVector; S: Single; D: Double): Boolean;  { turn to P }
    procedure Sub_007D0CE0(var P1: Double);                         { accelerated move }
    procedure Sub_007D14A0(var D: Double);                          { idle turn }
    procedure Sub_007D1618(var D: Double);                          { strafe }
    function Sub_007D1824: Boolean;
    function Sub_007D1968: Boolean;
    function Sub_007D1A24: Boolean;
    procedure Sub_007D1AA0(B: Byte);                                { set the movement mode }
    function MovementMode: Byte;                                    { 0x7D1CF8 raw }
    function Sub_007D1CF8: Boolean;                                 { 0x7D1CF8 moving }
    procedure Sub_007D1D34(Index: Integer);                         { set the current point }
    procedure Sub_007D1DAC(I: Integer);
    function Sub_007D1E20: Integer;                                 { point count }
    function Sub_007D1E28: Integer;                                 { first point (0) }
    function Sub_007D1E2C: Integer;                                 { last point }
    procedure Sub_007D1E34(Index: Integer; ARandom: Boolean);
    procedure Sub_007D1E94(const Name: AnsiString; ARandom: Boolean);
    procedure Sub_007D1F00(Index: Integer; ARandom: Boolean);
    procedure Sub_007D1F6C(const A: AnsiString);                    { play an animation by name }
    procedure Sub_007D2070(const A: AnsiString);
    procedure Sub_007D208C(const A: AnsiString);
    function Sub_007D20A8: Integer;
    function Sub_007D20D0: Integer;
    procedure Sub_007D20F8(V: TXTrackPointPreset);
    procedure Sub_007D2144(V: TXTrackPointPreset);                  { set the preset }
    procedure Sub_007D223C;                                         { update the target position }
    procedure Sub_007D2310(V: TAffineVector);
    procedure Sub_007D23CC(A: Boolean);
    procedure Sub_007D23D8(V: TAffineVector);
    function Sub_007D2404: TAffineVector;                           { turn target vector }
    procedure Sub_007D243C;
    function Sub_007D2458: Boolean;
    function Sub_007D2570(Mode: Byte): Single;
    function Sub_007D2678(Mode: Byte): Boolean;
    procedure Sub_007D2788(Value: Byte);                            { set the turn mode }
    procedure Sub_007D297C;
    procedure Sub_007D2998;                                         { distances to the end }
    procedure Sub_007D2E38(A: TXTrackPoint);                        { assign }
    function Sub_007D3060: Integer;                                 { next point index }
    function Sub_007D3118(Identifier: Integer): Integer;
    procedure Sub_007D316C(DT: Double);                             { progress }
    procedure Sub_007D31D0;
    procedure Sub_007D31F8(DT: Double);                             { move without preset }
    procedure Sub_007D383C(DT: Double);                             { move with preset }
    procedure Sub_007D3D98;                                         { point reached }
    procedure Sub_007D3F00;                                         { choose the move kind }
    procedure Sub_007D40E8(var Done: Boolean);                      { choose the animation }
    procedure Sub_007D4714;
    procedure Sub_007D4730(Sender: TObject; var Done: Boolean);     { animation event }
    procedure Sub_007D47A8(DT: Double);                             { turn progress }
    procedure Sub_007D496C(DT: Double);                             { ballistic flight progress }
    function Sub_007D4C44(I: Integer): TAffineVector;
    function Sub_007D4D78: TAffineVector;
    procedure Sub_007D4DD4(Stream: TStream);                        { load }
    procedure Sub_007D5494(Stream: TStream);                        { save }
    function Sub_007D5A2C(I: Integer): TXTrackPointPointInfo;
    function Sub_007D5A40(const V: TAffineVector): TXTrackPointPointInfo;   { add a point }
    function Sub_007D5A50(A: Integer; const V: TAffineVector): TXTrackPointPointInfo;  { insert a point }
    procedure Sub_007D5A8C(A: Integer);                             { delete a point }
    procedure Sub_007D5AC0;                                         { clear the points }
    function PortTakeWay(const Way: array of Single; OnTheWay: Boolean): Boolean;   { PORT: SendWays }
    procedure Sub_007D5AF0(Value: Single);                          { select the move info }
    procedure Sub_007D5B88(Value: Single);                          { set the speed }
    procedure Sub_007D5C00;
    procedure Sub_007D5CF4(Value: Single);
    function Sub_007D5D0C: Byte;
    procedure Sub_007D5D38(const V: TAffineVector);
    function Sub_007D5D78(I: Integer): TAffineVector;
    procedure Sub_007D5DC8;
    procedure Sub_007D5DDC(DT: Double);                             { move along the group path }
    procedure Sub_007D6348(A, B, C, D: TAffineVector);
    function Sub_007D6460(Index: Integer; P2, P3: TAffineVector; A2: Integer): Boolean;
    procedure Sub_007D6968(Index: Integer);                         { path search step }
    procedure Sub_007D6E70(A: TObject);

    property FField48: Boolean read GetMoving;
    property F48: Boolean read GetMoving;
    property FField_44: Integer read F44 write F44;
    property FFieldF8: Single read FF8 write FF8;
    property F84: Single index $84 read GetVectorComponent write SetVectorComponent;
    property F88: Single index $88 read GetVectorComponent write SetVectorComponent;
    property F90: Single index $90 read GetVectorComponent write SetVectorComponent;
    property F94: Single index $94 read GetVectorComponent write SetVectorComponent;
    property FA4: Single index $A4 read GetVectorComponent write SetVectorComponent;
    property FA8: Single index $A8 read GetVectorComponent write SetVectorComponent;
    property FBC: Single index $BC read GetVectorComponent write SetVectorComponent;
    property FC0: Single index $C0 read GetVectorComponent write SetVectorComponent;
  end;

procedure Sub_007D08D0(P: TXTrackPointPointInfo);                   { return a point to the pool }
function Sub_007D08E0: TXTrackPointPointInfo;                       { take a point from the pool }
{ PORT: called after the turn target (F78) was set; a destroyed turn target is forgotten (see the implementation) }
procedure PortWatchTurnTarget(TP: TXTrackPoint);

var
  G_008FA5E8: Single = 0;                        { path search look-ahead distance }
  G_008FA5EC: Single = 9.8;                      { gravity of the ballistic flight }
  G_009051F4: TPersistentObjectList = nil;       { pool of TXTrackPointPointInfo }

implementation

uses
  D7Math, Types, D7Compare, OC3Random, OSWGeometry, OSWMisc, OSWScene, OSWApplicationFileIO, ValueReader, XMath, XDateTimeManager,
  XProject, XResource, XMap, XWorld, XCollisionMask, XTopology, XGroup, XRecordManager, XCastleCollection,
  XLODProxyActor, XAnimation, XBaseActor, XCollisionInertia, XTerrain;

const
  CExt0_2: Extended = 0.2;
  CExt1_6: Extended = 1.6;
  CExt0_1: Extended = 0.1;
  CExt0_34: Extended = 0.34;
  CHalfPi: Single = 1.5707963705062866;          { 0x3FC90FDB }

function ChangedBit4(O: TXGameObject): Boolean; inline;
begin
  Result := (PByte(@O.FChanges)^ and $10) <> 0;
end;

procedure Sub_007D08D0(P: TXTrackPointPointInfo);
begin
  G_009051F4.Sub_0089DD90(P);
end;

function Sub_007D08E0: TXTrackPointPointInfo;
begin
  if G_009051F4.Count > 0 then
    Result := TXTrackPointPointInfo(G_009051F4.Sub_0089E560)
  else
    Result := TXTrackPointPointInfo.Create;
  Result.F10 := 0;
  Result.F14 := False;
end;

{ TXTrackPoint helpers (code shared by several original routines, same operations in the same order) }

function TXTrackPoint.GetMoving: Boolean;
begin
  Result := FMoveMode <> 0;
end;

function TXTrackPoint.GetVectorComponent(Index: Integer): Single;
begin
  case Index of
    $84: Result := F80[1];
    $88: Result := F80[2];
    $90: Result := F8C[1];
    $94: Result := F8C[2];
    $A4: Result := FA0[1];
    $A8: Result := FA0[2];
    $BC: Result := FB8[1];
  else
    Result := FB8[2];
  end;
end;

procedure TXTrackPoint.SetVectorComponent(Index: Integer; Value: Single);
begin
  case Index of
    $84: F80[1] := Value;
    $88: F80[2] := Value;
    $90: F8C[1] := Value;
    $94: F8C[2] := Value;
    $A4: FA0[1] := Value;
    $A8: FA0[2] := Value;
    $BC: FB8[1] := Value;
  else
    FB8[2] := Value;
  end;
end;

function TXTrackPoint.TargetDirection(Mode: Byte): TAffineVector;
begin
  Result := F8.Sub_007CC45C;
  case Mode of
    1:
      if F78 <> nil then
      begin
        Sub_004A2520(F78.FPosition.Sub_00890D28, F8.FPosition.Sub_00890D28, Result);
        Result[1] := 0;
      end;
    2:
      begin
        Sub_004A2520(F8C, F8.FPosition.Sub_00890D28, Result);
        Result[1] := 0;
      end;
    3:
      begin
        Result := F80;
        Result[1] := 0;
      end;
  end;
end;

function TXTrackPoint.AngleDeg(const A, B: TAffineVector): Single;
begin
  Result := Sub_004A6520(Sub_004A67B8(Sub_004A6E64(Sub_004A3528(A, B), -1, 1)));
end;

{ 0x7D0910 }
procedure TXTrackPoint.Sub_007D0910(A: Single);
var
  O: TXGameObject;
  L: TVector;
  V: Single;
begin
  A := Sub_004A64E4(A);
  O := F8;
  O.FUp.FCoords := Sub_004A3B68(O.FUp.FCoords, PAffineVector(@O.FDirection.FCoords)^, A);
  L := O.Sub_004CA558;
  V := -Sub_004A6520(Sub_004A6838(L[1], Sub_004A31C8(L[0], L[2])));
  if L[0] < 0.0 then
  begin
    if L[1] < 0.0 then
      V := 180.0 - V
    else
      V := -180.0 - V;
  end;
  O.FRotation.FCoords[2] := V;
  O.FField0226 := True;
end;

{ 0x7D09E4 }
procedure TXTrackPoint.Sub_007D09E4(var D: Double);
var
  L, S: Single;
  V, W: TAffineVector;
  O: TXGameObject;
begin
  S := Sub_00872CE4.GetCurrentIntervalFactor * (D * 1000.0) * F30 / F2C;
  V := F8.FPosition.Sub_00890D28;
  V[1] := 0;
  W := F20;
  W[1] := 0;
  L := Sub_005103E0(V, W);
  if L < S then
  begin
    D := (1.0 - L / S) * D;
    F8.FPosition.Sub_00890C7C(W);
  end
  else
  begin
    D := 0;
    O := F8;
    O.FPosition.Sub_00890C7C(Sub_004A27A4(O.FPosition.Sub_00890C98, O.Sub_007CC45C, S));
  end;
end;

{ 0x7D0AD4 }
function TXTrackPoint.Sub_007D0AD4(S: Single; D: Double): Boolean;
var
  M, K: Single;
  V1, V2: TAffineVector;
begin
  Sub_004A2520(F20, F8.FPosition.Sub_00890D28, V1);
  V1[1] := 0;
  V2 := F8.Sub_007CC45C;
  V2[1] := 0;
  Sub_004A328C(V2);
  if Sub_0050FD4C(V1, NullVector) then
    V1 := V2;
  M := AngleDeg(V1, V2);
  K := Sub_00872CE4.GetCurrentIntervalFactor * (D * 1000.0) * F38 / F34;
  Result := K < M;
  if Result then
    Sub_007D0910(K * S)
  else
    Sub_007D0910(M * S);
end;

{ 0x7D0BE4 }
function TXTrackPoint.Sub_007D0BE4(P: TAffineVector; S: Single; D: Double): Boolean;
var
  Ang, Lim: Single;
  V: TAffineVector;
begin
  P[1] := 0;
  V := F8.Sub_007CC45C;
  V[1] := 0;
  Sub_004A328C(V);
  if Sub_0050FD4C(P, NullVector) then
    P := V;
  Ang := AngleDeg(P, V);
  Lim := Sub_00872CE4.GetCurrentIntervalFactor * (D * 1000.0) * F38 / F34;
  Result := Lim < Ang;
  if Result then
    Sub_007D0910(Lim * S)
  else
    Sub_007D0910(Ang * S);
end;

{ 0x7D0CE0 }
procedure TXTrackPoint.Sub_007D0CE0(var P1: Double);
var
  V0, S4, S8: Single;
  D10: Double;
  A18, A1C, A20, A24, A28, A2C, A30, A34, A38, A3C, A40, A44, A48: Single;
  R4C, R58, R64: TAffineVector;
  O: TXGameObject;
  Actor: TXBaseActor;
begin
  V0 := FF0;
  A34 := F104.FAccelStart;
  A38 := F104.FAccelStop;
  S8 := Sub_00872CE4.GetCurrentIntervalFactor * 1000.0 / F2C * P1;
  A40 := F10C;
  A1C := (A40 * A40 - FF0 * FF0) / (2.0 * A34);
  A24 := A40 * A40 / (2.0 * A38);
  if NotTrue(A1C + A24 >= FF4) then  { 7D0D81 }
  begin
    A18 := (A40 - FF0) / A34;
    A20 := A40 / A38;
    A2C := FF4 - A1C - A24;
    A28 := A2C / A40;
    A30 := A18 + A28 + A20;
  end
  else
  begin
    A40 := Sqrt((FF4 * 2.0 * A34 * A38 + A38 * FF0 * FF0) / (A34 + A38));
    A18 := (A40 - FF0) / A34;
    A20 := A40 / A38;
    A24 := A40 * A40 / (2.0 * A38);
    A28 := 0;
    A30 := A18 + A28 + A20;
  end;
  if A24 >= FF4 then                             { 7D0E6D, jb: not with NaN }
  begin
    FF0 := FF0 - A38 * S8;
    if FF0 < 0.0 then
    begin
      S8 := V0 / A38;
      FF0 := 0;
      FFE := 0;
    end;
    S4 := V0 * S8 - 0.5 * A38 * S8 * S8;
  end
  else if FF0 < F10C then
  begin
    FF0 := A34 * S8 + FF0;
    if FF0 > F10C then
    begin
      S8 := (F10C - V0) / A34;
      FF0 := F10C;
    end;
    S4 := V0 * S8 + 0.5 * A34 * S8 * S8;
  end
  else if FF0 > F10C then
  begin
    FF0 := FF0 - A34 * S8;
    if FF0 < F10C then
    begin
      S8 := (V0 - F10C) / A34;
      FF0 := F10C;
    end;
    S4 := V0 * S8 - 0.5 * A34 * S8 * S8;
  end
  else
  begin
    FF0 := F10C;
    S4 := FF0 * S8;
  end;
  D10 := S8 / (Sub_00872CE4.GetCurrentIntervalFactor * 1000.0 / F2C);
  P1 := P1 - D10;
  Sub_004A2504(F20, F8.FPosition.Sub_00890D28, R64);
  R64[1] := 0;
  A3C := Sub_004A3214(R64);
  R4C := R64;
  R58 := F8.Sub_007CC45C;
  R58[1] := 0;
  Sub_004A328C(R58);
  if Sub_0050FD4C(R4C, NullVector) then
    R4C := R58;
  if A3C > F104.FTurnRadius then
  begin
    if Sub_004A2A60(R4C, R58)[1] > 0.0 then
      Sub_007D0AD4(1.0, (F104.FTurnRadius / A3C + 1.0) * D10)
    else
      Sub_007D0AD4(-1.0, (F104.FTurnRadius / A3C + 1.0) * D10);
  end;
  O := F8;
  if NotTrue(A3C > S4) then
    O.FPosition.Sub_00890C7C(F20)
  else if O.FField0169 and ChangedBit4(O) and
    (TXCollisionInertia(O.FCollisionInertia).F10 + cXMathEpsilon > A3C) then
    O.FPosition.Sub_00890C7C(Sub_004A27A4(O.FPosition.Sub_00890C98, R64, S4 / A3C))
  else if FFF or (A3C < F104.FTurnRadius) then
    O.FPosition.Sub_00890C7C(Sub_004A27A4(O.FPosition.Sub_00890C98, R64, S4 / A3C))
  else
    O.FPosition.Sub_00890C7C(Sub_004A27A4(O.FPosition.Sub_00890C98, O.Sub_007CC45C, S4));
  if F104 <> nil then
  begin
    A44 := O.Sub_007C770C - O.Sub_007C76EC;
    Actor := TXBaseActor(O.Sub_007C76A8);
    A44 := Actor.OrignInterval * (A44 * 2.0) / 1000.0;
    if NotTrue(A44 > A30) then
      F108 := True;
    if F108 then
    begin
      A48 := O.Sub_007C770C - O.Sub_007C772C;
      if ((O.Sub_007C770C - O.Sub_007C76EC) div 2) >= A48 then
        A48 := (KeepExt(O.Sub_007C770C) + A48) - O.Sub_007C76EC;
      A48 := TXBaseActor(O.Sub_007C76A8).OrignInterval * A48 / 1000.0;
      A44 := O.Sub_007C770C - O.Sub_007C76EC;
      A44 := TXBaseActor(O.Sub_007C76A8).OrignInterval * (CExt1_6 * A44) / 1000.0;
      if NotTrue(A48 > A30) and (A44 >= A30) then   { 7D13EA, ja: also with NaN; 7D13F7, jb: not with NaN }
      begin
        O.FActor.FIntervalFactor := A48 / A30;
        F108 := False;
      end
      else
      begin
        A48 := FF0 / F104.FMoveStep;
        if NotTrue(A48 >= F104.FIntervalMin) then  { 7D1438 }
          A48 := F104.FIntervalMin
        else if A48 > F104.FIntervalMax then
          A48 := F104.FIntervalMax;
        O.FActor.FIntervalFactor := A48;
      end;
    end;
  end;
end;

{ 0x7D14A0 }
procedure TXTrackPoint.Sub_007D14A0(var D: Double);
var
  A, B: TAffineVector;
  R: Boolean;
begin
  Sub_004A2520(F20, F8.FPosition.Sub_00890D28, A);
  A[1] := 0;
  B := F8.Sub_007CC45C;
  B[1] := 0;
  Sub_004A328C(B);
  if Sub_0050FD4C(A, NullVector) then
    A := B;
  AngleDeg(A, B);                                { result unused in the original }
  if Sub_004A2A60(A, B)[1] > 0.0 then
    R := Sub_007D0BE4(A, 1.0, D)
  else
    R := Sub_007D0BE4(A, -1.0, D);
  F8.Sub_004CB948(F8.FDirection);
  D := 0;
  if not R then
  begin
    FF0 := 0;
    FFE := 0;
    F108 := True;
    F8.FActor.FIntervalFactor := 1.0;
    F8.Sub_007C80D8(1.0);
  end
  else
  begin
    F108 := False;
    F8.FActor.FIntervalFactor := 1.0;
  end;
end;

{ 0x7D1618 }
procedure TXTrackPoint.Sub_007D1618(var D: Double);
var
  A, S18, R1, R3, Dist, T2, Total: Single;
  Rate, Step: Double;
  V, N: TAffineVector;
  Actor: TXBaseActor;
begin
  Rate := Sub_00872CE4.GetCurrentIntervalFactor * 1000.0 / F2C * D;
  R1 := 0;
  R3 := 0;
  Dist := FF4;
  T2 := Dist / FEC.FStrafeMoveStep;
  Total := R1 + T2 + R3;
  FF0 := FEC.FStrafeMoveStep;
  A := FF0 * Rate;
  Step := Rate / (Sub_00872CE4.GetCurrentIntervalFactor * 1000.0 / F2C);
  D := D - Step;
  Sub_004A2504(F20, F8.FPosition.Sub_00890C98, V);
  V[1] := 0;
  if A > FF4 then
    A := FF4;
  if NotTrue(Sub_004A3214(V) > A) or Sub_0050FD4C(V, NullVector) then
  begin
    FFE := 0;
    F8.FPosition.Sub_00890C7C(F20);
  end
  else
  begin
    N := Sub_004A3308(V);
    V := N;
    F8.FPosition.Sub_00890C7C(Sub_004A27A4(F8.FPosition.Sub_00890C98, V, A));
  end;
  if F108 then
  begin
    S18 := F8.Sub_007C770C - F8.Sub_007C76EC;
    Actor := TXBaseActor(F8.Sub_007C76A8);
    S18 := Actor.OrignInterval * S18 / 1000.0;
    F8.FActor.FIntervalFactor := (Sub_004A698C(Total / (S18 * 1.5)) + 1) * (S18 / Total);
    F108 := False;
  end;
end;

{ 0x7D1824 }
function TXTrackPoint.Sub_007D1824: Boolean;
var
  S: Single;
  A, B: TAffineVector;
  G: TXGroup;
begin
  if F1C then
    Result := False
  else if F12C >= 0 then
  begin
    Sub_004A21B4(A, F8.FPosition.Sub_00890D28);
    A[1] := 0;
    B := F20;
    B[1] := 0;
    Result := NotTrue(Sub_004A3910(B, A) >= F3C);  { 7D1890 }
  end
  else if not (FC.Count > F44) then
    Result := True
  else if (Sub_007D1E2C = F44) and (F44 >= 0) then
  begin
    Sub_004A21B4(A, F8.FPosition.Sub_00890D28);
    A[1] := 0;
    B := TXTrackPointPointInfo(FC.Sub_0089DF30(F44)).FPosition;
    B[1] := 0;
    G := TXGroup(F8.FGroup);
    if (G <> nil) and G.RandomOffset then
      S := Sub_004A31C8(G.OffsetX, G.OffsetY)
    else
      S := 0;
    Result := F3C + S > Sub_004A3910(B, A);
  end
  else
    Result := False;
end;

{ 0x7D1968 }
function TXTrackPoint.Sub_007D1968: Boolean;
var
  A, B: TAffineVector;
begin
  if (F12C >= 0) or F1C then
    Result := False
  else if (Cardinal(F44 - 1) < FC.Count) and (TXTrackPointPointInfo(FC.Sub_0089DF30(F44 - 1)).F10 > 0) then
  begin
    Sub_004A21B4(A, F8.FPosition.Sub_00890D28);
    A[1] := 0;
    B := TXTrackPointPointInfo(FC.Sub_0089DF30(F44 - 1)).FPosition;
    B[1] := 0;
    Result := NotTrue(Sub_004A3910(B, A) >= F3C);  { 7D1A11 }
  end
  else
    Result := False;
end;

{ 0x7D1A24 }
function TXTrackPoint.Sub_007D1A24: Boolean;
var
  A, B: TAffineVector;
begin
  if Sub_007D1E28 = F44 then
  begin
    Sub_004A21B4(A, F8.FPosition.Sub_00890D28);
    A[1] := 0;
    B := TXTrackPointPointInfo(FC.Sub_0089DF30(F44)).FPosition;
    B[1] := 0;
    Result := NotTrue(Sub_004A3910(B, A) >= F3C);  { 7D1A8D }
  end
  else
    Result := False;
end;

{ 0x7D1AA0 }
procedure TXTrackPoint.Sub_007D1AA0(B: Byte);
var
  T: Single;
  K: Integer;
  V: TAffineVector;
  Cell: TXCastleWallCell;
begin
  if B = FMoveMode then
    Exit;
  F108 := True;
  F8.FActor.FIntervalFactor := 1.0;
  if F8.FGroup <> nil then
    TXGroup(F8.FGroup).Sub_007BFD38(F8, Boolean(B));
  FMoveMode := B;
  if F8.FGroup <> nil then
    G_008FA508.FRecordManager.Sub_00733230(F8);
  T := G_008FA508.FNewTime - F8.FField0418;
  if FMoveMode = 0 then
  begin
    Cell := TXCastleWallCell(F160);
    if Cell <> nil then
    begin
      V := F8.FPosition.Sub_00890D28;
      if CExt0_2 > Sub_005103E0(Cell.FPosition, V) then
      begin
        F15C := F160;
        TXCastleWallCell(F160).Sub_0074B78C(F8);
      end;
    end;
    F8.FAnimationController.Sub_0086EDE0(nil);
    if (FEC <> nil) and (FFD = 1) and (FFE = FFC) and (Byte(FFC - 1) < 5) then
      K := FEC.Sub_008728E4(F8)
    else
      K := -1;
    FF0 := 0;
    F104 := nil;
    F100 := nil;
    FFE := 0;
    FFC := 0;
    FFD := 0;
    F115 := False;
    Sub_007D2144(FEC);
    if F12C >= 0 then
      F50 := F150;
    if (F50 <> '') and (F7C = 0) then
      Sub_007D1F6C(F50);
    if K >= 0 then
      F8.FAnimationController.Sub_0086FD30(K);
  end
  else
  begin
    if F15C <> nil then
    begin
      TXCastleWallCell(F15C).Sub_0074B78C(nil);
      F15C := nil;
    end;
    Sub_007D223C;
    FF0 := 0;
    F104 := nil;
    F100 := nil;
    FFE := 0;
    FFC := 0;
    FFD := 0;
    F115 := False;
    FE4 := -T;
    Sub_007D2788(0);
    if F12C >= 0 then
      F4C := F14C;
    if F4C <> '' then
      Sub_007D1F6C(F4C);
    Sub_007D2144(FEC);
    Sub_007D5C00;
  end;
end;

{ 0x7D1CF8 }
function TXTrackPoint.MovementMode: Byte;
begin
  if F1C or (F12C >= 0) or (Cardinal(F44) < FC.Count) then
    Result := FMoveMode
  else
    Result := 0;
end;

function TXTrackPoint.Sub_007D1CF8: Boolean;
begin
  Result := MovementMode <> 0;
end;

{ 0x7D1D34 }
procedure TXTrackPoint.Sub_007D1D34(Index: Integer);
begin
  if Index = F44 then
    Exit;
  if Index > Sub_007D1E20 - 1 then
    F44 := Sub_007D1E20 - 1
  else if Index < 0 then
    F44 := 0
  else
    F44 := Index;
  if F58 <> '' then
    F8.Sub_007CA310(F58);
  if (F60 <> '') and (F44 = 0) then
    F8.Sub_007CA310(F60);
  if F168 then
    F16C := 1.0;
  Sub_007D223C;
end;

{ 0x7D1DAC }
procedure TXTrackPoint.Sub_007D1DAC(I: Integer);
var
  Old: Integer;
begin
  Old := F44;
  if I > Sub_007D1E20 - 1 then
    F44 := Sub_007D1E20 - 1
  else if I < 0 then
    F44 := 0
  else
    F44 := I;
  I := Sub_007D3060;
  F44 := I;
  if I <> Old then
  begin
    if F58 <> '' then
      F8.Sub_007CA310(F58);
    if (F60 <> '') and (F44 = 0) then
      F8.Sub_007CA310(F60);
    Sub_007D223C;
  end;
end;

function TXTrackPoint.Sub_007D1E20: Integer;
begin
  Result := FC.Count;
end;

function TXTrackPoint.Sub_007D1E28: Integer;
begin
  Result := 0;
end;

function TXTrackPoint.Sub_007D1E2C: Integer;
begin
  Result := FC.Count - 1;
end;

{ 0x7D1E34 }
procedure TXTrackPoint.Sub_007D1E34(Index: Integer; ARandom: Boolean);
var
  O: TXGameObject;
  Saved: Boolean;
begin
  if FEC = nil then
    F8.Sub_007C8090(Index, ARandom, True)
  else
  begin
    O := F8;
    Saved := O.FActor.FField0211;
    O.FActor.FField0211 := False;
    O.FActor.Sub_00569D28;
    O.Sub_007C8090(Index, ARandom, False);
    O.FActor.FField0211 := Saved;
  end;
end;

{ 0x7D1E94 }
procedure TXTrackPoint.Sub_007D1E94(const Name: AnsiString; ARandom: Boolean);
var
  O: TXGameObject;
  Saved: Boolean;
begin
  if FEC = nil then
    F8.FAnimationController.Sub_0086FC3C(Name, ARandom, True)
  else
  begin
    O := F8;
    Saved := O.FActor.FField0211;
    O.FActor.FField0211 := False;
    O.FActor.Sub_00569D28;
    O.FAnimationController.Sub_0086FC3C(Name, ARandom, False);
    O.FActor.FField0211 := Saved;
  end;
end;

{ 0x7D1F00 }
procedure TXTrackPoint.Sub_007D1F00(Index: Integer; ARandom: Boolean);
var
  O: TXGameObject;
  Saved: Boolean;
begin
  if FEC = nil then
    F8.FAnimationController.Sub_0086FC7C(Index, ARandom, True)
  else
  begin
    O := F8;
    Saved := O.FActor.FField0211;
    O.FActor.FField0211 := False;
    O.FActor.Sub_00569D28;
    O.FAnimationController.Sub_0086FC7C(Index, ARandom, False);
    O.FActor.FField0211 := Saved;
  end;
end;

{ 0x7D1F6C }
procedure TXTrackPoint.Sub_007D1F6C(const A: AnsiString);
var
  O: TXGameObject;
  Saved: Boolean;
  S4, S8, SC: Integer;
begin
  if e0 in F49 then
  begin
    if FEC = nil then
      F8.FAnimationController.Sub_0086F894(A, 0, 0, 0, 0)
    else
    begin
      O := F8;
      Saved := O.FActor.FField0211;
      O.FActor.FField0211 := False;
      O.FActor.Sub_00569D28;
      O.FActor.Sub_0056A49C(S4, S8, SC);
      O.FAnimationController.Sub_0086F894(A, 0, 0, 0, 0);
      O.FActor.Sub_0056A4EC(S4, S8, SC);
      O.FActor.FField0211 := Saved;
    end;
  end
  else
  begin
    if FEC = nil then
      F8.Sub_007C804C(A, False, True)
    else
    begin
      O := F8;
      Saved := O.FActor.FField0211;
      O.FActor.FField0211 := False;
      O.FActor.Sub_00569D28;
      O.Sub_007C804C(A, False, False);
      O.FActor.FField0211 := Saved;
    end;
  end;
end;

procedure TXTrackPoint.Sub_007D2070(const A: AnsiString);
begin
  F6C := -1;
  F5C := A;
end;

procedure TXTrackPoint.Sub_007D208C(const A: AnsiString);
begin
  F70 := -1;
  F74 := A;
end;

function TXTrackPoint.Sub_007D20A8: Integer;
begin
  if F6C < 0 then
    F6C := F8.FObjectData.StateMachineProperty.StateMachine.Sub_00863C3C(F5C);
  Result := F6C;
end;

function TXTrackPoint.Sub_007D20D0: Integer;
begin
  if F70 < 0 then
    F70 := F8.FObjectData.StateMachineProperty.StateMachine.Sub_00863C3C(F74);
  Result := F70;
end;

{ 0x7D20F8 }
procedure TXTrackPoint.Sub_007D20F8(V: TXTrackPointPreset);
begin
  if (V = FEC) or (F12C >= 0) then
    Exit;
  if V = nil then
    F11C := V
  else if (FEC = nil) or (MovementMode = 0) or (FFC = 0) then
    Sub_007D2144(V)
  else
    F11C := V;
end;

{ 0x7D2144 }
procedure TXTrackPoint.Sub_007D2144(V: TXTrackPointPreset);
var
  T: TXTrackPointMoveInfo;
begin
  F11C := nil;
  if F12C >= 0 then
    Exit;
  if (V <> FEC) and (V <> nil) and (FEC <> nil) then
  begin
    T := F104;
    if (T <> nil) and (V.Sub_00872228 > T.FIndex) then
      F104 := V.Sub_00872130(F104.FIndex)
    else
      F104 := V.Sub_00872130(0);
  end;
  FEC := V;
  if FEC <> nil then
  begin
    if NotTrue(F30 >= FEC.FMinMoveStep) then  { 7D21C4 }
      F30 := FEC.FMinMoveStep
    else if F30 > FEC.FMaxMoveStep then
      F30 := FEC.FMaxMoveStep;
    if F104 = nil then
      Sub_007D5AF0(F10C);
  end;
  if (FEC <> nil) and (FMoveMode <> 0) then
    F8.FAnimationController.Sub_0086EDE0(Sub_007D4730)
  else
    F8.FAnimationController.Sub_0086EDE0(nil);
end;

{ 0x7D223C }
procedure TXTrackPoint.Sub_007D223C;
var
  Peer: TXGameObject;
begin
  if F1C then
    F20 := F10
  else if (F12C >= 0) and (F8.FGroup <> nil) then
  begin
    Peer := TXGroup(F8.FGroup).Flagman;
    if (Peer <> nil) and (Peer <> F8) then
      F20 := TXTrackPoint(Peer.FField0495).Sub_007D5D78(F12C)
    else
      F20 := F8.FPosition.Sub_00890D28;
  end
  else if (F44 >= 0) and (F44 < Sub_007D1E20) then
    F20 := TXTrackPointPointInfo(FC.Sub_0089DF30(F44)).FPosition;
end;

{ 0x7D2310 }
procedure TXTrackPoint.Sub_007D2310(V: TAffineVector);
begin
  F20 := V;
  if F1C then
    F10 := V
  else if Cardinal(F44) < Sub_007D1E20 then
    TXTrackPointPointInfo(FC.Sub_0089DF30(F44)).FPosition := V
  else if Sub_007D1E20 > 0 then
    TXTrackPointPointInfo(FC.Sub_0089DF30(Sub_007D1E20 - 1)).FPosition := V;
end;

procedure TXTrackPoint.Sub_007D23CC(A: Boolean);
begin
  F1C := A;
  Sub_007D223C;
end;

procedure TXTrackPoint.Sub_007D23D8(V: TAffineVector);
begin
  F10 := V;
  Sub_007D223C;
end;

function TXTrackPoint.Sub_007D2404: TAffineVector;
begin
  if F78 <> nil then
    Result := F78.FPosition.Sub_00890D28
  else
    Result := F80;
end;

procedure TXTrackPoint.Sub_007D243C;
begin
  if F98 <> '' then
    F8.Sub_007CA310(F98);
end;

{ 0x7D2458 }
function TXTrackPoint.Sub_007D2458: Boolean;
var
  D: Single;
  P, Q: TAffineVector;
begin
  P := TargetDirection(F7C);
  Q := F8.Sub_007CC45C;
  if Sub_0050FD4C(P, NullVector) then
    P := Q;
  D := Sub_004A3528(P, Q);
  Result := D >= F40;                            { 7D255F, jae: False with NaN }
end;

{ 0x7D2570 }
function TXTrackPoint.Sub_007D2570(Mode: Byte): Single;
var
  P, Q: TAffineVector;
begin
  P := TargetDirection(Mode);
  Q := F8.Sub_007CC45C;
  if Sub_0050FD4C(P, NullVector) then
    P := Q;
  Result := Sub_004A3528(P, Q);
end;

{ 0x7D2678 }
function TXTrackPoint.Sub_007D2678(Mode: Byte): Boolean;
var
  V0, V1: TAffineVector;
begin
  V0 := TargetDirection(Mode);
  V1 := F8.Sub_007CC45C;
  if Sub_0050FD4C(V0, NullVector) then
    V0 := V1;
  Result := NotTrue(Sub_004A2A60(V0, V1)[1] >= 0.0);  { 7D2778 }
end;

{ 0x7D2788 }
procedure TXTrackPoint.Sub_007D2788(Value: Byte);
var
  A, B: TAffineVector;
begin
  if F7C = Value then
    Exit;
  F7C := Value;
  F108 := True;
  F8.FActor.FIntervalFactor := 1.0;
  if F128 < 1 then
    F128 := 1;
  if F7C = 0 then
  begin
    F128 := 1;
    if (F50 <> '') and (FMoveMode = 0) then
    begin
      if F118 = '' then
        Sub_007D1E34(F8.FActor.Member0060, False);
      Sub_007D1F6C(F50);
    end;
  end
  else
  begin
    Sub_007D1AA0(0);
    if F4C <> '' then
      Sub_007D1F6C(F4C);
    A := TargetDirection(F7C);
    B := F8.Sub_007CC45C;
    if Sub_0050FD4C(A, NullVector) then
      A := B;
    F124 := AngleDeg(A, B);
    if F4C <> '' then
    begin
      F108 := False;
      F8.FActor.FIntervalFactor := 1.0;
    end;
  end;
end;

procedure TXTrackPoint.Sub_007D297C;
begin
  if FE0 <> '' then
    F8.Sub_007CA310(FE0);
end;

{ 0x7D2998 }
procedure TXTrackPoint.Sub_007D2998;
var
  V: TAffineVector;
  D, D18: Single;
  Ok: Boolean;
  G: TXGroup;
  J: Integer;
  E: TXTrackPointPointInfo;
begin
  Ok := True;
  FF4 := 0;
  FF8 := 0;
  G := TXGroup(F8.FGroup);
  if not (Cardinal(F44) < FC.Count) or (FC.Count = 0) then
  begin
    if F1C then
    begin
      V := F8.FPosition.Sub_00890D28;
      D := Sub_005103E0(F10, V);
      FF4 := FF4 + D;
      if Ok then
        FF8 := FF8 + D;
    end;
  end
  else
  begin
    for J := F44 to FC.Count - 2 do
    begin
      E := TXTrackPointPointInfo(FC.Sub_0089DF30(J));
      if (E.F10 > 0) and (G <> nil) then
      begin
        if E.F10 >= G.AlignIndex then
          Ok := False;
        if E.F10 >= G.CollectingIndex then
        begin
          if G.CollectingIndex < E.F10 then
            FF4 := 0;
          Break;
        end;
      end;
      D := Sub_005103E0(TXTrackPointPointInfo(FC.Sub_0089DF30(J + 1)).FPosition, E.FPosition);
      FF4 := FF4 + D;
      if Ok then
        FF8 := FF8 + D;
    end;
    if F1C then
    begin
      V := F8.FPosition.Sub_00890D28;
      D18 := Sub_005103E0(F20, V);
      D := Sub_005103E0(F10, TXTrackPointPointInfo(FC.Sub_0089DF30(F44)).FPosition) + D18;
      FF4 := FF4 + D;
      FF8 := FF8 + D;
    end
    else
    begin
      V := F8.FPosition.Sub_00890D28;
      D := Sub_005103E0(F20, V);
      FF4 := FF4 + D;
      FF8 := FF8 + D;
    end;
  end;
end;

{ PORT: the turn target (F78) is a game object given by the scripts (SetGameObjectTargetObjectByHandle,
  SetGameObjectMyTargetObjectByHandle) and read while the object turns (TargetDirection, 0x7D2404: its position) and
  by the scripts (its names); the game does not forget it when it is destroyed, so a destroyed target was read from
  freed memory (the original's heap kept the old contents). The track points whose turn target is set are listed
  here and forget a destroyed scene object (OSWScene.PortAddSceneObjectDestroyedHook); a track point leaves the list
  when its target is forgotten or when it is destroyed, so the list stays as short as the set targets. }
var
  PortTurnTargetters: TList = nil;

procedure PortTurnTargetForget(Obj: TObject);
var
  I: Integer;
  TP: TXTrackPoint;
begin
  if PortTurnTargetters <> nil then
    for I := PortTurnTargetters.Count - 1 downto 0 do
    begin
      TP := TXTrackPoint(PortTurnTargetters[I]);
      if Pointer(TP.F78) = Pointer(Obj) then
        TP.F78 := nil;
      if TP.F78 = nil then
        PortTurnTargetters.Delete(I);
    end;
end;

procedure PortWatchTurnTarget(TP: TXTrackPoint);
begin
  if (TP = nil) or (TP.F78 = nil) then
    Exit;
  if PortTurnTargetters = nil then
  begin
    PortTurnTargetters := TList.Create;
    PortAddSceneObjectDestroyedHook(PortTurnTargetForget);
  end;
  if PortTurnTargetters.IndexOf(TP) < 0 then
    PortTurnTargetters.Add(TP);
end;

{ 0x7D2B88 }
constructor TXTrackPoint.Create(AOwner: TXGameObject);
begin
  inherited Create;
  F4 := False;
  F8 := AOwner;
  FC := TPersistentObjectList.Create;
  FC.OwnsItems := False;
  F2C := 100;
  F30 := 1.0;
  F34 := 100;
  F38 := 10.0;
  F3C := 1.0;
  PCardinal(@F40)^ := $3F7CED91;                 { 0.988 }
  F44 := 0;
  FMoveMode := 0;
  F49 := [e1];
  F4C := '';
  F50 := '';
  PCardinal(@F54)^ := 0;
  F58 := '';
  F5C := '';
  F60 := '';
  F64 := '';
  F74 := '';
  F68 := '';
  F78 := nil;
  F7C := 0;
  F80 := NullVector;
  F8C := NullVector;
  F98 := '';
  F9C := False;
  FA0 := NullVector;
  FAC := NullVector;
  FB8 := XVector;
  FC4 := 0;
  FC8 := 0;
  FCC := 0;
  FD0 := 0;
  FD4 := 0;
  FD8 := 0;
  FDC := True;
  FE0 := '';
  F1C := False;
  F10 := NullVector;
  FE8 := 0;
  F6C := -1;
  F70 := -1;
  F12C := -1;
  F168 := False;
  F16C := 1.0;
  F170 := 0;
  F174 := -1;
end;

{ 0x7D2DB4 }
destructor TXTrackPoint.Destroy;
begin
  if PortTurnTargetters <> nil then
    PortTurnTargetters.Remove(Self);
  if F15C <> nil then
  begin
    TXCastleWallCell(F15C).Sub_0074B78C(nil);
    F15C := nil;
  end;
  if (FMoveMode <> 0) and (F8.FGroup <> nil) then
  begin
    TXGroup(F8.FGroup).Sub_007BFD38(F8, False);
    FMoveMode := 0;
  end;
  Sub_007D5AC0;
  FC.Destroy;
  F130.Free;
  inherited Destroy;
end;

{ 0x7D2E38 }
procedure TXTrackPoint.Sub_007D2E38(A: TXTrackPoint);
begin
  if A = nil then
    Exit;
  F4 := A.F4;
  FC.Assign(A.FC);
  F2C := A.F2C;
  F30 := A.F30;
  F34 := A.F34;
  F38 := A.F38;
  F3C := A.F3C;
  F40 := A.F40;
  F44 := A.F44;
  FMoveMode := A.FMoveMode;
  F49 := A.F49;
  F4C := A.F4C;
  F50 := A.F50;
  F54 := A.F54;
  F58 := A.F58;
  F5C := A.F5C;
  F60 := A.F60;
  F64 := A.F64;
  F74 := A.F74;
  F68 := A.F68;
  F78 := A.F78;
  PortWatchTurnTarget(Self);
  F7C := A.F7C;
  F80 := A.F80;
  F8C := A.F8C;
  F98 := A.F98;
  F1C := A.F1C;
  F10 := A.F10;
  FE8 := A.FE8;
  F9C := A.F9C;
  FA0 := A.FA0;
  FAC := A.FAC;
  FB8 := A.FB8;
  FC4 := A.FC4;
  FC8 := A.FC8;
  FCC := A.FCC;
  FD0 := A.FD0;
  FD4 := A.FD4;
  FD8 := A.FD8;
  FE0 := A.FE0;
  F6C := A.F6C;
  F70 := A.F70;
  F12C := A.F12C;
end;

{ 0x7D3060 }
function TXTrackPoint.Sub_007D3060: Integer;
begin
  case MovementMode of
    0, 1:
      begin
        Result := F44 + 1;
        if Result > Sub_007D1E2C then
          Result := Sub_007D1E2C;
      end;
    2, 3:
      begin
        Result := F44 + 1;
        if Result > Sub_007D1E2C then
        begin
          Result := Result - Sub_007D1E2C - 1 + Sub_007D1E28;
          if Result > Sub_007D1E2C then
            Result := Sub_007D1E2C;
        end;
      end;
    4:
      begin
        Result := F44 - 1;
        if Result < Sub_007D1E28 then
        begin
          Result := Sub_007D1E2C - (Sub_007D1E28 - Result - 1);
          if Result < Sub_007D1E28 then
            Result := Sub_007D1E28;
        end;
      end;
  else
    Result := F44;
  end;
end;

{ 0x7D3118 }
function TXTrackPoint.Sub_007D3118(Identifier: Integer): Integer;
var
  I: Integer;
  S: Single;
begin
  for I := 0 to FC.Count - 1 do
    if TXTrackPointPointInfo(FC.Sub_0089DF30(I)).F10 > 0 then
    begin
      S := TXTrackPointPointInfo(FC.Sub_0089DF30(I)).F10;
      if Identifier = Sub_004A6A5C(S) then
      begin
        Result := I;
        Exit;
      end;
    end;
  Result := -1;
end;

{ 0x7D316C }
procedure TXTrackPoint.Sub_007D316C(DT: Double);
begin
  if (F12C >= 0) and (F8.FGroup <> nil) then
    Sub_007D5DDC(DT)
  else if (FEC = nil) or not FEC.Sub_00872230 then
    Sub_007D31F8(DT)
  else
    Sub_007D383C(DT);
end;

{ 0x7D31D0 }
procedure TXTrackPoint.Sub_007D31D0;
begin
  Sub_007D1AA0(0);
  if F5C = '' then
    Exit;
  F8.Sub_007CA4F8(Sub_007D20A8);
end;

{ 0x7D31F8 }
procedure TXTrackPoint.Sub_007D31F8(DT: Double);
var
  D4, D8: Single;
  Rem: Double;
  Cnt: Integer;
  Done, Moved: Boolean;
  L1C, L20, L24, L28, S: Single;
  V34, L40, L4C, L58, L64, L70, L7C, L88, L94, T: TAffineVector;
  O: TXGameObject;
begin
  Moved := False;
  Rem := DT + FE4;
  FE4 := 0;
  Done := False;
  while (FMoveMode <> 0) and (Rem > cXMathEpsilon) and not Done and
    ((Cardinal(F44) < FC.Count) or (Ord(F1C) = 1)) do
  begin
    Moved := True;
    Sub_004A21B4(V34, F8.FPosition.Sub_00890D28);
    V34[1] := 0;
    L40 := F20;
    L40[1] := 0;
    D8 := Sub_005103E0(L40, V34);
    L20 := (F30 / F2C) / (Sub_004A64E4(F38) / F34);
    L70 := F8.Sub_007CC45C;
    L70[1] := 0;
    L94 := Sub_004A3C30(L70, CHalfPi);
    T := Sub_004A3308(L94);                      { result overwritten below, as in the original }
    T := Sub_004A368C(L94, L20);
    L94 := T;
    L7C := Sub_004A2338(F8.FPosition.Sub_00890D28, L94);
    L7C[1] := 0;
    L24 := Sub_005103E0(F20, L7C) - F3C;
    L88 := Sub_004A2504(F8.FPosition.Sub_00890D28, L94);
    L88[1] := 0;
    L28 := Sub_005103E0(F20, L88) - F3C;
    Sub_004A2520(F20, F8.FPosition.Sub_00890D28, L58);
    L58[1] := 0;
    L64 := F8.Sub_007CC45C;
    L64[1] := 0;
    Sub_004A328C(L64);
    if Sub_0050FD4C(L58, NullVector) then
      L58 := L64;
    L1C := Sub_004A6E64(Sub_004A3528(L58, L64), -1, 1);
    if (L24 < L20) or (L28 < L20) then
    begin
      if Sub_004A2A60(L58, L64)[1] > 0.0 then
        Sub_007D0910(Sub_004A6520(Sub_004A67B8(L1C)))
      else
        Sub_007D0910(-Sub_004A6520(Sub_004A67B8(L1C)));
    end
    else if L1C < F40 then
    begin
      if Sub_004A2A60(L58, L64)[1] > 0.0 then
        Sub_007D0AD4(1.0, Rem)
      else
        Sub_007D0AD4(-1.0, Rem);
    end
    else
    begin
      if Sub_004A2A60(L58, L64)[1] > 0.0 then
        Sub_007D0910(Sub_004A6520(Sub_004A67B8(L1C)))
      else
        Sub_007D0910(-Sub_004A6520(Sub_004A67B8(L1C)));
    end;
    Sub_007D09E4(Rem);
    Sub_004A21B4(V34, F8.FPosition.Sub_00890D28);
    V34[1] := 0;
    L40 := F20;
    L40[1] := 0;
    D4 := Sub_005103E0(L40, V34);
    if FC.Count > 0 then
      L4C := TXTrackPointPointInfo(FC.Sub_0089DF30(Sub_007D1E2C)).FPosition
    else
      L4C := F20;
    L4C[1] := 0;
    if (D8 > F54) and NotTrue(D4 > F54) and not F1C and (F64 <> '') then
      if ((Sub_005103E0(L4C, V34) < F54) and (Sub_007D1E2C = F44)) or
         ((Sub_005103E0(L40, V34) < F54) and (TXTrackPointPointInfo(FC.Sub_0089DF30(F44)).F10 > 0)) then
        F8.Sub_007CA310(F64);
    D4 := Sub_005103E0(F20, V34);
    if NotTrue(D4 > F3C) then                    { 7D3664: also with a NaN target, that ends a detour (D7Compare) }
    begin
      if F1C then
      begin
        Sub_007D23CC(False);
        if F68 <> '' then
        begin
          F8.Sub_007CA310(F68);
          Done := True;
        end;
      end
      else if (D8 > F3C) or (FMoveMode <> 5) then
      begin
        if (TXTrackPointPointInfo(FC.Sub_0089DF30(F44)).F10 <> 0) and (F74 <> '') then
        begin
          F8.Sub_007CA4F8(Sub_007D20D0);
          Done := True;
        end;
        case FMoveMode of
          1: if Sub_007D1E2C = F44 then Sub_007D31D0;
          3: if Sub_007D1E2C = F44 then Sub_007D1AA0(4);
          4: if Sub_007D1E28 = F44 then Sub_007D1AA0(3);
        end;
        S := TXTrackPointPointInfo(FC.Sub_0089DF30(F44)).F10;
        Cnt := Sub_004A6A5C(S);
        Sub_007D1D34(Sub_007D3060);
        if F8.FGroup <> nil then
        begin
          if Cnt <> 0 then
            TXGroup(F8.FGroup).Sub_007BFDCC(F8, Cnt);
          G_008FA508.FRecordManager.Sub_00733230(F8);
        end;
      end
      else
      begin
        Rem := 0;
        Break;
      end;
    end;
    if F168 then
      Sub_007D6968(F174);
  end;
  if Moved or ChangedBit4(F8) then
  begin
    O := F8;
    if O.FField0169 then
      TXCollisionInertia(O.FCollisionInertia).Sub_0082BC70;
    O.Sub_004CB948(O.FPosition);
  end;
  FE4 := Rem;
end;

{ 0x7D383C }
procedure TXTrackPoint.Sub_007D383C(DT: Double);
var
  L4, L8: Single;
  L10: Double;
  V1C, V28: TAffineVector;
  B: Boolean;
  P: TXGroup;
  Flag: TXTrackPoint;
  O: TXGameObject;
begin
  if F108 then
    F8.FActor.FIntervalFactor := 1.0;
  B := False;
  L10 := DT + FE4;
  FE4 := 0;
  P := TXGroup(F8.FGroup);
  if FMoveMode <> 0 then
  begin
    if (FFE = 5) and (FFC = 5) and (F10C <> F30) then
    begin
      L4 := F8.Sub_007C770C - F8.Sub_007C772C;
      L4 := TXBaseActor(F8.Sub_007C76A8).Interval / 1000.0 * L4;
      if L4 < L10 then
      begin
        FE4 := L4 - L10;
        L10 := L4;
      end;
    end;
    while (FMoveMode <> 0) and (L10 > cXMathEpsilon) and ((Cardinal(F44) < FC.Count) or (Ord(F1C) = 1)) do
    begin
      B := True;
      Sub_004A21B4(V1C, F8.FPosition.Sub_00890D28);
      V1C[1] := 0;
      V28 := F20;
      V28[1] := 0;
      if (FFD = 1) and (FFE = FFC) then
        case FFC of
          1..4: Sub_007D1618(L10);
          5: Sub_007D0CE0(L10);
          6, 7: Sub_007D14A0(L10);
        else
          L10 := 0;
        end
      else
        L10 := 0;
      Sub_007D2998;
      Sub_004A21B4(V1C, F8.FPosition.Sub_00890D28);
      V1C[1] := 0;
      V28 := F20;
      V28[1] := 0;
      L4 := Sub_005103E0(V28, V1C);
      if F8.FField0169 and ChangedBit4(F8) then
        L8 := TXCollisionInertia(F8.FCollisionInertia).F10 + cXMathEpsilon
      else if (P = nil) or not (FC.Count > F44) or
        (TXTrackPointPointInfo(FC.Sub_0089DF30(F44)).F10 = P.CollectingIndex) or (Sub_007D1E2C = F44) then
        L8 := cXMathEpsilon
      else
        L8 := F3C;
      if NotTrue(L4 >= L8) then  { 7D3A71 }
      begin
        if not F1C and (P <> nil) then
        begin
          if not (Cardinal(F44) < FC.Count) then
            Continue;
          if TXTrackPointPointInfo(FC.Sub_0089DF30(F44)).F10 = P.CollectingIndex then
            Continue;
          if Sub_007D1E2C = F44 then
            Continue;
        end;
        if F1C or (P = nil) then
          Sub_007D3D98
        else if (Cardinal(F44) < FC.Count) and
          (TXTrackPointPointInfo(FC.Sub_0089DF30(F44)).F10 <> P.CollectingIndex) then
          Sub_007D3D98;
      end;
    end;
    if B then
    begin
      FE4 := L10;
      if FEC <> nil then
      begin
        if (P <> nil) and (P.Flagman = F8) then
        begin
          if (FEC.FSlowSpeedDist > cXMathEpsilon) and NotTrue(FF4 > FEC.FSlowSpeedDist) then
            Sub_007D5B88(FEC.Sub_00872130(0).FMoveStep)
          else
            Sub_007D5B88(F110);
        end
        else if (P <> nil) and (P.Flagman <> nil) then
        begin
          if F114 or P.EnabledAlignToFlagman then
          begin
            Flag := TXTrackPoint(P.Flagman.FField0495);
            if Flag.MovementMode = 0 then
            begin
              if FF8 > FEC.FSlowSpeedDist then
              begin
                F115 := True;
                Sub_007D5B88(FEC.FMaxMoveStep);
              end
              else
              begin
                F115 := False;
                Sub_007D5B88(F110);
              end;
            end
            else if (FF8 > P.MinY) and (Flag.FF8 > P.MinY) and (Flag.F10C > cXMathEpsilon) then
            begin
              F115 := True;
              Sub_007D5B88(FF8 * Flag.F10C / Flag.FF8);
            end;
          end
          else if F115 then
          begin
            Sub_007D5B88(F110);
            F115 := False;
          end;
        end;
      end;
    end;
  end;
  if B or ChangedBit4(F8) then
  begin
    O := F8;
    if O.FField0169 then
      TXCollisionInertia(O.FCollisionInertia).Sub_0082BC70;
    O.Sub_004CB948(O.FPosition);
  end;
  if P <> nil then
  begin
    if (P.UnitMinAlign = nil) or (TXTrackPoint(P.UnitMinAlign.FField0495).FF8 > FF8) then
      P.UnitMinAlign := F8;
    if (P.UnitMaxAlign = nil) or NotTrue(TXTrackPoint(P.UnitMaxAlign.FField0495).FF8 >= FF8) then  { 7D3D7F }
      P.UnitMaxAlign := F8;
  end;
end;

{ 0x7D3D98 }
procedure TXTrackPoint.Sub_007D3D98;
var
  N: Integer;
  G: TXGroup;
begin
  if F1C then
  begin
    Sub_007D23CC(False);
    if F68 <> '' then
      F8.Sub_007CA310(F68);
    Exit;
  end;
  case FMoveMode of
    1: if (Sub_007D1E2C = F44) or not (Cardinal(F44) < FC.Count) then Sub_007D31D0;
    3: if Sub_007D1E2C = F44 then Sub_007D1AA0(4);
    4: if Sub_007D1E28 = F44 then Sub_007D1AA0(3);
  end;
  if not (Cardinal(F44) < FC.Count) then
    Exit;
  N := TXTrackPointPointInfo(FC.Sub_0089DF30(F44)).F10;
  Sub_007D1D34(Sub_007D3060);
  if (N > 0) and (F8.FGroup <> nil) then
  begin
    G := TXGroup(F8.FGroup);
    if N = G.AlignIndex then
      G.Sub_007BFD90(F8, N);
    Sub_007D5B88(F110);
    Sub_007D2998;
    if N = G.CollectingIndex then
    begin
      if F74 <> '' then
        F8.Sub_007CA4F8(Sub_007D20D0);
      G.Sub_007BFDCC(F8, N);
    end;
    G_008FA508.FRecordManager.Sub_00733230(F8);
  end;
end;

{ 0x7D3F00 }
procedure TXTrackPoint.Sub_007D3F00;
var
  R: Single;
  V, U: TAffineVector;
begin
  Sub_007D2998;
  if NotTrue(FF4 > F3C) then
  begin
    Sub_007D3D98;
    if MovementMode = 0 then
      Exit;
    Sub_007D2998;
  end;
  { 7D3F74 }
  if (FFE = 0) and (FEC.FStrafeMoveStep > cXMathEpsilon) and (Sub_007D1E2C = F44) and
    NotTrue(FF4 >= FEC.FMaxStrafeDist) then
    case F8.Sub_007CC928(F20[0], F20[1], F20[2], 90) of
      1: FFE := 1;
      2: FFE := 3;
      3: FFE := 2;
    else
      FFE := 4;
    end;
  if (FFE = 0) and (FEC.FMaxTurnAngle > cXMathEpsilon) then
  begin
    Sub_004A2520(F20, F8.FPosition.Sub_00890D28, V);
    V[1] := 0;
    U := F8.Sub_007CC45C;
    U[1] := 0;
    Sub_004A328C(U);
    if Sub_0050FD4C(V, NullVector) then
      V := U;
    R := Sub_004A6E64(Sub_004A3528(V, U), -1, 1);
    if FEC.FMaxTurnAngle * cPIdiv180 < Sub_004A67B8(R) then
    begin
      F124 := R;
      if Sub_004A2A60(V, U)[1] > 0.0 then
        FFE := 6
      else
        FFE := 7;
    end;
  end;
  if FFE = 0 then
    FFE := 5;
end;

{ 0x7D40E8 }
procedure TXTrackPoint.Sub_007D40E8(var Done: Boolean);
var
  R: Single;
  V, U: TAffineVector;
  I: Integer;
  MI: TXTrackPointMoveInfo;
  ToIdle: Boolean;
begin
  Done := False;
  if FEC = nil then
    Exit;
  ToIdle := False;
  if FFC = 5 then
  begin
    if FFE = 5 then
    begin
      if F10C <> F30 then
      begin
        if F104 = nil then
          Sub_007D5AF0(F30)
        else if FF0 >= FEC.FMinMoveStep then     { 7D4155, jb: not with NaN }
        begin
          if F104.FMoveStep > F30 then
          begin
            MI := F104.Sub_00872268;
            if MI = F104 then
              F10C := F30
            else
              F10C := F104.FMoveStep;
            F104 := MI;
          end
          else if NotTrue(F104.FNextMoveStep > F30) then
          begin
            MI := F104.Sub_0087223C;
            if MI = F104 then
              F10C := F30
            else
              F10C := F104.FMoveStep;
            F104 := MI;
          end
          else
            F10C := F30;
        end;
      end;
      Done := True;
      FFD := 1;
      I := -1;
      if NotTrue(FF4 >= cXMathEpsilon) then  { 7D41ED }
      begin
        I := F104.Sub_00871FA8(F8);
        FFD := 2;
        FFE := 0;
      end
      else if F104.FMaxTurnAngle > cXMathEpsilon then
      begin
        Sub_004A2520(F20, F8.FPosition.Sub_00890D28, V);
        V[1] := 0;
        U := F8.Sub_007CC45C;
        U[1] := 0;
        Sub_004A328C(U);
        if Sub_0050FD4C(V, NullVector) then
          V := U;
        R := Sub_004A6E64(Sub_004A3528(V, U), -1, 1);
        if F104.FMaxTurnAngle * cPIdiv180 < Sub_004A67B8(R) then
        begin
          if NotTrue(Sub_004A2A60(V, U)[1] >= 0.0) then  { 7D42FA }
            I := F104.Sub_00871FD8(F8)
          else
            I := F104.Sub_00872008(F8);
        end;
      end;
      if I < 0 then
      begin
        if (F104 = F100) or (F100 = nil) then
          I := F104.Sub_00871EE8(F8)
        else if F100.FOwner <> F104.FOwner then
          I := F104.Sub_00871EE8(F8)
        else if F100.FMoveStep > F104.FMoveStep then
          I := F100.Sub_00871F18(F8)
        else
          I := F100.Sub_00871F48(F8);
      end;
      F100 := F104;
      if (I >= 0) and (I <> F8.FActor.Member0060) then
        Sub_007D1F00(I, FFF);
      Exit;
    end
    else
    begin
      F108 := True;
      if FFD = 1 then
      begin
        I := F104.Sub_00871FA8(F8);
        if I <> F8.FActor.Member0060 then
        begin
          Done := True;
          FFD := 2;
          FFE := 0;
          F100 := F104;
          if I >= 0 then
            Sub_007D1F00(I, FFF);
          Exit;
        end;
      end;
      FFD := 0;
      FFC := 0;
      ToIdle := True;
    end;
  end
  else if Byte(FFC - 6) < 2 then
  begin
    if Byte(FFE - 6) < 2 then
    begin
      Done := True;
      FFD := 1;
      FFC := FFE;
      if FFC = 6 then
        I := FEC.Sub_00872914(F8)
      else
        I := FEC.Sub_00872944(F8);
      F100 := F104;
      if (I >= 0) and (I <> F8.FActor.Member0060) then
        Sub_007D1F00(I, FFF);
      Exit;
    end;
    FFD := 0;
    FFC := 0;
    ToIdle := True;
  end
  else if Byte(FFC - 1) < 4 then
  begin
    Done := True;
    if Byte(FFE - 1) < 4 then
    begin
      if F10C <> F30 then
        Sub_007D5AF0(F30);
      Done := True;
      FFC := FFE;
      FFD := 1;
      if FF4 > F3C then
        case FFC of
          1: I := FEC.Sub_008729D4(F8);
          2: I := FEC.Sub_00872A04(F8);
          4: I := FEC.Sub_008729A4(F8);
        else
          I := FEC.Sub_00872974(F8);
        end
      else
        I := FEC.Sub_008728B4(F8);
      if (I >= 0) and (I <> F8.FActor.Member0060) then
        Sub_007D1F00(I, FFF);
      F100 := F104;
      Exit;
    end;
    FFD := 0;
    FFC := 0;
    ToIdle := True;
  end
  else
    ToIdle := True;
  if not ToIdle then
    Exit;
  { 0x7D45E5 }
  if FFC <> 0 then
    Exit;
  F108 := True;
  if FFE = 5 then
  begin
    Done := True;
    FFD := 0;
    FFC := 5;
    F115 := False;
    if FEC.FZeroStart then
      Sub_007D5AF0(FEC.Sub_00872130(0).FMoveStep)
    else
      Sub_007D5AF0(F30);
    I := F104.Sub_00871F78(F8);
    F100 := F104;
    if (I >= 0) and (I <> F8.FActor.Member0060) then
      Sub_007D1F00(I, FFF);
  end
  else if Byte(FFE - 6) < 2 then
  begin
    FFD := 0;
    FFC := FFE;
    Sub_007D40E8(Done);
  end
  else if Byte(FFE - 1) < 4 then
  begin
    FFD := 0;
    FFC := FFE;
    Sub_007D40E8(Done);
  end
  else if FFE = 0 then
  begin
    Sub_007D3F00;
    if FFE <> 0 then
      Sub_007D40E8(Done);
  end;
end;

{ 0x7D4714 }
procedure TXTrackPoint.Sub_007D4714;
var
  Done: Boolean;
begin
  Done := False;
  if FEC <> nil then
    Sub_007D4730(F8.FAnimationController, Done);
end;

{ 0x7D4730 }
procedure TXTrackPoint.Sub_007D4730(Sender: TObject; var Done: Boolean);
begin
  if F11C <> nil then
  begin
    F120 := '';
    if F118 <> '' then
      F8.Sub_007CA310(F118);
    Sub_007D2144(F11C);
  end;
  if F120 <> '' then
  begin
    Done := True;
    Sub_007D1E94(F120, FFF);
    F120 := '';
  end
  else
    Sub_007D40E8(Done);
end;

{ 0x7D47A8 }
procedure TXTrackPoint.Sub_007D47A8(DT: Double);
var
  V, W: TAffineVector;
  R: Boolean;
begin
  if F7C = 0 then
    Exit;
  V := TargetDirection(F7C);
  W := F8.Sub_007CC45C;
  if Sub_0050FD4C(V, NullVector) then
    V := W;
  AngleDeg(V, W);                                { result unused in the original }
  if Sub_004A2A60(V, W)[1] > 0.0 then
    R := Sub_007D0BE4(V, 1.0, DT)
  else
    R := Sub_007D0BE4(V, -1.0, DT);
  F8.Sub_004CB948(F8.FDirection);
  if not R or NotTrue(F38 >= cXMathEpsilon) then  { 7D492A }
  begin
    Sub_007D2788(0);
    Sub_007D243C;
  end
  else if F4C <> '' then
  begin
    F108 := False;
    F8.FActor.FIntervalFactor := 1.0;
  end;
end;

{ 0x7D496C }
procedure TXTrackPoint.Sub_007D496C(DT: Double);
var
  T: Extended;
  O: TXGameObject;
  C: TOSWCoordinates;
begin
  if not F9C then
    Exit;
  FD4 := Sub_00872CE4.GetCurrentIntervalFactor * DT * FCC + FD4;
  if NotTrue(FD4 > 0.0) then
    Exit;
  T := Cos(Sub_004A64E4(FC4)) * FC8;
  if NotTrue(Sub_005103E0(FA0, FAC) / T >= FD4) then  { 7D49F1 }
  begin
    F9C := False;
    T := Cos(Sub_004A64E4(FC4)) * FC8;
    FD4 := Sub_005103E0(FA0, FAC) / T;
    C := F8.FPosition;
    C.FCoords[0] := FAC[0];
    C.FCoords[2] := FAC[2];
    if e2 in F49 then
      C.FCoords[1] := FAC[1]
    else
    begin
      C := F8.FPosition;
      C.FCoords[1] := G_008FA508.Sub_007101F8.Sub_00810498(C.FCoords[0], -C.FCoords[2]);
    end;
    FB8[1] := (FB8[1] - Random) - CExt0_1;
    Sub_004A328C(FB8);
    F8.FDirection.Sub_00890C7C(FB8);
    F8.Sub_007C7F3C;
    O := F8;
    O.Sub_004CB948(O.FDirection);
    Sub_007D297C;
  end
  else
  begin
    F8.FPosition.FCoords[0] := Cos(Sub_004A64E4(FC4)) * (FC8 * FD4 * FB8[0]) + FA0[0];
    T := FC8 * FD4 * Sin(Sub_004A64E4(FC4));
    F8.FPosition.FCoords[1] := (T - FD4 * FD4 * G_008FA5EC / 2.0) + FA0[1];
    F8.FPosition.FCoords[2] := Cos(Sub_004A64E4(FC4)) * (FC8 * FD4 * FB8[2]) + FA0[2];
    if FDC then
    begin
      T := Sin(Sub_004A64E4(FC4)) * FC8 - FD4 * G_008FA5EC;
      FB8[1] := T / (Cos(Sub_004A64E4(FC4)) * FC8);
      F8.FDirection.FCoords[0] := FB8[0];
      F8.FDirection.FCoords[1] := FB8[1];
      F8.FDirection.FCoords[2] := FB8[2];
    end;
    F8.Sub_007C7F3C;
    O := F8;
    O.Sub_004CB948(O.FDirection);
  end;
end;

{ 0x7D4C44 }
function TXTrackPoint.Sub_007D4C44(I: Integer): TAffineVector;
var
  J: Integer;
begin
  if (I >= 0) and (I < FC.Count) then
  begin
    J := I;
    case MovementMode of
      0, 1:
        begin
          Inc(I);
          if I > Sub_007D1E2C then
          begin
            I := Sub_007D1E2C;
            J := Sub_007D1E2C - 1;
            if J < 0 then
              J := 0;
          end;
        end;
      2, 3:
        begin
          Inc(I);
          if I > Sub_007D1E2C then
          begin
            I := I - Sub_007D1E2C - 1 + Sub_007D1E28;
            if I > Sub_007D1E2C then
              I := Sub_007D1E2C;
          end;
        end;
      4:
        begin
          Dec(I);
          if I < Sub_007D1E28 then
          begin
            I := Sub_007D1E2C - (Sub_007D1E28 - I - 1);
            if I < Sub_007D1E28 then
              I := Sub_007D1E28;
          end;
        end;
    end;
    if J <> I then
    begin
      Sub_004A2504(TXTrackPointPointInfo(FC.Sub_0089DF30(I)).FPosition,
        TXTrackPointPointInfo(FC.Sub_0089DF30(J)).FPosition, Result);
      Result[1] := 0;
      Sub_004A328C(Result);
    end
    else
      Result := XVector;
  end
  else
    Result := XVector;
end;

{ 0x7D4D78 }
function TXTrackPoint.Sub_007D4D78: TAffineVector;
begin
  if F44 > 0 then
  begin
    Sub_004A2504(TXTrackPointPointInfo(FC.Sub_0089DF30(F44)).FPosition,
      TXTrackPointPointInfo(FC.Sub_0089DF30(F44 - 1)).FPosition, Result);
    Result[1] := 0;
    Sub_004A328C(Result);
  end
  else
    Result := XVector;
end;

{ 0x7D4DD4 save-game load }
procedure TXTrackPoint.Sub_007D4DD4(Stream: TStream);
var
  I, Count, Flag, Version: Integer;
  X, Y, Z: Single;
  V: TAffineVector;
  Name: AnsiString;
  Lib: TXTrackPointLibrary;
begin
  if Stream = nil then
    Exit;
  Sub_007D5AC0;
  Stream.Read(Count, 4);
  for I := 0 to Count - 1 do
  begin
    Stream.Read(X, 4);
    Stream.Read(Y, 4);
    Stream.Read(Z, 4);
    V := Sub_004A2144(X, Y, Z);
    Sub_007D5A40(V);
  end;
  Stream.Read(F2C, 4);
  Stream.Read(F30, 4);
  Stream.Read(F34, 4);
  Stream.Read(F38, 4);
  F4C := Sub_00846A44(Stream);
  F50 := Sub_00846A44(Stream);
  Stream.Read(F44, 4);
  Stream.Read(FMoveMode, 1);
  Stream.Read(F3C, 4);
  Stream.Read(F40, 4);
  Stream.Read(F49, 1);
  F58 := Sub_00846A44(Stream);
  F5C := Sub_00846A44(Stream);
  F60 := Sub_00846A44(Stream);
  F74 := Sub_00846A44(Stream);
  F64 := Sub_00846A44(Stream);
  Stream.Read(Count, 4);
  if Count <> 0 then
  begin
    F68 := Sub_00846A44(Stream);
    Stream.Read(F1C, 1);
    Stream.Read(F10, 12);
  end;
  Stream.Read(F54, 4);
  Stream.Read(F4, 1);
  Stream.Read(F7C, 1);
  Stream.Read(F80, 12);
  Stream.Read(F8C, 12);
  F98 := Sub_00846A44(Stream);
  Stream.Read(F9C, 1);
  Stream.Read(FA0, 12);
  Stream.Read(FAC, 12);
  Stream.Read(FB8, 12);
  Stream.Read(FC4, 4);
  Stream.Read(FC8, 4);
  Stream.Read(FCC, 4);
  Stream.Read(FD0, 4);
  Stream.Read(FD4, 4);
  Stream.Read(FD8, 4);
  FE0 := Sub_00846A44(Stream);
  Stream.Read(Flag, 4);
  if Flag = 1 then
  begin
    for I := 0 to FC.Count - 1 do
      Stream.Read(TXTrackPointPointInfo(FC.Sub_0089DF30(I)).F10, 4);
    Name := Sub_00846A44(Stream);
    Lib := G_008FA508.FResource.TrackPointLibrary;
    FEC := Lib.Sub_00872708(Name);
    Stream.Read(Flag, 4);
    if (Flag >= 0) and (FEC <> nil) then
      F100 := FEC.Sub_00872130(Flag)
    else
      F100 := nil;
    Stream.Read(Flag, 4);
    if (Flag >= 0) and (FEC <> nil) then
      F104 := FEC.Sub_00872130(Flag)
    else
      F104 := nil;
    Name := Sub_00846A44(Stream);
    F11C := G_008FA508.FResource.TrackPointLibrary.Sub_00872708(Name);
    Stream.Read(FF0, 4);
    Stream.Read(FF4, 4);
    Stream.Read(FF8, 4);
    Stream.Read(FFC, 1);
    Stream.Read(FFD, 1);
    Stream.Read(FFE, 1);
    Stream.Read(FFF, 1);
    Stream.Read(F108, 1);
    Stream.Read(F10C, 4);
    Stream.Read(F110, 4);
    Stream.Read(F114, 1);
    Stream.Read(F115, 1);
    F118 := Sub_00846A44(Stream);
    F120 := Sub_00846A44(Stream);
    Stream.Read(F124, 4);
    Stream.Read(F128, 4);
    if (FEC <> nil) and (FMoveMode <> 0) then
      F8.FAnimationController.Sub_0086EDE0(Sub_007D4730)
    else
      F8.FAnimationController.Sub_0086EDE0(nil);
  end;
  Stream.Read(FE4, 4);
  Stream.Read(FE8, 4);
  Stream.Read(Version, 4);
  if Version >= 1 then
  begin
    Stream.Read(F168, 1);
    Stream.Read(F16C, 4);
    Stream.Read(F170, 4);
    Stream.Read(F174, 4);
    Stream.Seek(Int64(4), soCurrent);
  end;
  if Version >= 2 then
    for I := 0 to FC.Count - 1 do
      Stream.Read(TXTrackPointPointInfo(FC.Sub_0089DF30(I)).F14, 1);
  Sub_007D223C;
end;

{ 0x7D5494 save-game write }
procedure TXTrackPoint.Sub_007D5494(Stream: TStream);
var
  I, N: Integer;
  V: TAffineVector;
begin
  if Stream = nil then
    Exit;
  N := FC.Count;
  Stream.Write(N, 4);
  for I := 0 to FC.Count - 1 do
  begin
    V := TXTrackPointPointInfo(FC.Sub_0089DF30(I)).FPosition;
    Stream.Write(V[0], 4);
    Stream.Write(V[1], 4);
    Stream.Write(V[2], 4);
  end;
  Stream.Write(F2C, 4);
  Stream.Write(F30, 4);
  Stream.Write(F34, 4);
  Stream.Write(F38, 4);
  Sub_00846A88(Stream, F4C);
  Sub_00846A88(Stream, F50);
  Stream.Write(F44, 4);
  Stream.Write(FMoveMode, 1);
  Stream.Write(F3C, 4);
  Stream.Write(F40, 4);
  Stream.Write(F49, 1);
  Sub_00846A88(Stream, F58);
  Sub_00846A88(Stream, F5C);
  Sub_00846A88(Stream, F60);
  Sub_00846A88(Stream, F74);
  Sub_00846A88(Stream, F64);
  N := 1;
  Stream.Write(N, 4);
  Sub_00846A88(Stream, F68);
  Stream.Write(F1C, 1);
  Stream.Write(F10, 12);
  Stream.Write(F54, 4);
  Stream.Write(F4, 1);
  Stream.Write(F7C, 1);
  Stream.Write(F80, 12);
  Stream.Write(F8C, 12);
  Sub_00846A88(Stream, F98);
  Stream.Write(F9C, 1);
  Stream.Write(FA0, 12);
  Stream.Write(FAC, 12);
  Stream.Write(FB8, 12);
  Stream.Write(FC4, 4);
  Stream.Write(FC8, 4);
  Stream.Write(FCC, 4);
  Stream.Write(FD0, 4);
  Stream.Write(FD4, 4);
  Stream.Write(FD8, 4);
  Sub_00846A88(Stream, FE0);
  N := 1;
  Stream.Write(N, 4);
  for I := 0 to FC.Count - 1 do
    Stream.Write(TXTrackPointPointInfo(FC.Sub_0089DF30(I)).F10, 4);
  if (FEC <> nil) and (FEC.FName <> '') then
  begin
    Sub_00846A88(Stream, FEC.FName);
    N := FEC.Sub_00872164(F100);
    Stream.Write(N, 4);
    N := FEC.Sub_00872164(F104);
    Stream.Write(N, 4);
  end
  else
  begin
    Sub_00846A88(Stream, '');
    N := -1;
    Stream.Write(N, 4);
    Stream.Write(N, 4);
  end;
  if F11C <> nil then
    Sub_00846A88(Stream, F11C.FName)
  else
    Sub_00846A88(Stream, '');
  Stream.Write(FF0, 4);
  Stream.Write(FF4, 4);
  Stream.Write(FF8, 4);
  Stream.Write(FFC, 1);
  Stream.Write(FFD, 1);
  Stream.Write(FFE, 1);
  Stream.Write(FFF, 1);
  Stream.Write(F108, 1);
  Stream.Write(F10C, 4);
  Stream.Write(F110, 4);
  Stream.Write(F114, 1);
  Stream.Write(F115, 1);
  Sub_00846A88(Stream, F118);
  Sub_00846A88(Stream, F120);
  Stream.Write(F124, 4);
  Stream.Write(F128, 4);
  Stream.Write(FE4, 4);
  Stream.Write(FE8, 4);
  N := 2;
  Stream.Write(N, 4);
  Stream.Write(F168, 1);
  Stream.Write(F16C, 4);
  Stream.Write(F170, 4);
  Stream.Write(F174, 4);
  Sub_004C31D4(Stream, 4);
  for I := 0 to FC.Count - 1 do
    Stream.Write(TXTrackPointPointInfo(FC.Sub_0089DF30(I)).F14, 1);
end;

function TXTrackPoint.Sub_007D5A2C(I: Integer): TXTrackPointPointInfo;
begin
  Result := TXTrackPointPointInfo(FC.Sub_0089DF30(I));
end;

function TXTrackPoint.Sub_007D5A40(const V: TAffineVector): TXTrackPointPointInfo;
begin
  Result := Sub_007D5A50(FC.Count, V);
end;

function TXTrackPoint.Sub_007D5A50(A: Integer; const V: TAffineVector): TXTrackPointPointInfo;
var
  L: TXTrackPointPointInfo;
begin
  L := Sub_007D08E0;
  FC.Sub_0089DF80(A, L);
  L.FPosition := V;
  Result := L;
end;

procedure TXTrackPoint.Sub_007D5A8C(A: Integer);
begin
  if (A < 0) or (A >= Sub_007D1E20) then
    Exit;
  Sub_007D08D0(TXTrackPointPointInfo(FC.Sub_0089DF30(A)));
  FC.Sub_0089DE54(A);
end;

procedure TXTrackPoint.Sub_007D5AC0;
var
  I: Integer;
begin
  for I := FC.Count - 1 downto 0 do
    Sub_007D08D0(TXTrackPointPointInfo(FC.Sub_0089DF30(I)));
  FC.Clear;
end;

{ PORT: SendWays (OC3SyncGuard). From here by the points Way (x, z of each) to the goal it has. Not when it walks along the
  points of a group or into a building. OnTheWay: it walks already; otherwise the planner has just made its way. }
function TXTrackPoint.PortTakeWay(const Way: array of Single; OnTheWay: Boolean): Boolean;
var
  I: Integer;
  V, Goal: TAffineVector;
begin
  Result := False;
  if (F8 = nil) or F1C or (F12C >= 0) or (FC.Count < 2) then Exit;
  for I := 0 to FC.Count - 1 do
    if TXTrackPointPointInfo(FC.List^[I]).F14 then Exit;
  Goal := TXTrackPointPointInfo(FC.List^[FC.Count - 1]).FPosition;
  Sub_007D5AC0;
  V := F8.FPosition.Sub_00890D28;
  V[1] := 0;
  Sub_007D5A40(V);
  for I := 0 to Length(Way) div 2 - 1 do
  begin
    V[0] := Way[I * 2];
    V[2] := Way[I * 2 + 1];
    Sub_007D5A40(V);
  end;
  Sub_007D5A40(Goal);
  if OnTheWay then
  begin
    F44 := 1;
    F16C := 1;                                             { as after a detour: nothing has been drawn tight yet }
    Sub_007D223C;
  end;
  Result := True;
end;

{ 0x7D5AF0 }
procedure TXTrackPoint.Sub_007D5AF0(Value: Single);
var
  I: Integer;
begin
  F10C := Value;
  if not F108 and (F104 <> nil) then
    Exit;
  if (FEC <> nil) and (FEC.Sub_00872228 > 0) then
  begin
    for I := FEC.Sub_00872228 - 1 downto 0 do
    begin
      F104 := FEC.Sub_00872130(I);
      if NotTrue(F104.FMoveStep > F10C) then
        Exit;
    end;
    F104 := FEC.Sub_00872130(0);
  end
  else
    F104 := nil;
end;

{ 0x7D5B88 }
procedure TXTrackPoint.Sub_007D5B88(Value: Single);
begin
  if FEC <> nil then
  begin
    if NotTrue(Value >= FEC.FMinMoveStep) then  { 7D5BA0 }
      Value := FEC.FMinMoveStep
    else if Value > FEC.FMaxMoveStep then
      Value := FEC.FMaxMoveStep;
  end;
  F30 := Value;
  if F104 <> nil then
    if NotTrue(F104.FMoveStep > F30) and (F104.FNextMoveStep > F30) then
      F10C := F30;
end;

{ 0x7D5C00 }
procedure TXTrackPoint.Sub_007D5C00;
begin
  if MovementMode = 0 then
    Exit;
  if FEC = nil then
    Exit;
  if F12C >= 0 then
    Exit;
  Sub_007D2998;
  F108 := True;
  if FFC <> 5 then
  begin
    F115 := False;
    if FEC.FZeroStart then
      Sub_007D5AF0(FEC.Sub_00872130(0).FMoveStep)
    else
      Sub_007D5AF0(F30);
    FFC := 0;
    FFE := 0;
    FFD := 0;
    Sub_007D4714;
  end
  else if FFD = 2 then
  begin
    F115 := False;
    if FEC.FZeroStart then
      Sub_007D5AF0(FEC.Sub_00872130(0).FMoveStep)
    else
      Sub_007D5AF0(F30);
    FFC := 0;
    FFE := 0;
    FFD := 0;
  end
  else
    Sub_007D5AF0(F30);
end;

procedure TXTrackPoint.Sub_007D5CF4(Value: Single);
begin
  F30 := Value;
  F110 := Value;
end;

function TXTrackPoint.Sub_007D5D0C: Byte;
begin
  Result := F8.Sub_007CC928(F20[0], F20[1], F20[2], 90);
end;

function TXTrackPoint.Sub_007D5D24: AnsiString;
begin
  Result := F8.Sub_004CAB0C;
end;

procedure TXTrackPoint.Sub_007D5D38(const V: TAffineVector);
var
  T: TAffineVector;
begin
  T := V;
  if F130 = nil then
    F130 := TAffineVectorList.Create;
  F130.Sub_004A9C10(T);
end;

function TXTrackPoint.Sub_007D5D78(I: Integer): TAffineVector;
var
  T: TAffineVector;
begin
  if (F130 <> nil) and (I < F130.Count) then
  begin
    T := F130.Sub_004A9D98(I);
    Result := F8.Sub_004CA538(T);
  end
  else
    Result := F8.Sub_004CA538(NullVector);
end;

procedure TXTrackPoint.Sub_007D5DC8;
begin
  if F130 <> nil then
    F130.Sub_004A96C4;
end;

{ 0x7D5DDC }
procedure TXTrackPoint.Sub_007D5DDC(DT: Double);
var
  L4, L18, L1C, L20, L24: Single;
  L10: Double;
  L11, B: Boolean;
  L28: TXGameObject;
  V34, V40, V4C, V58, V64, V70, V7C, V88, T: TAffineVector;
  O: TXGameObject;
begin
  Sub_007D223C;
  L11 := False;
  L10 := DT;
  B := False;
  L28 := TXGroup(F8.FGroup).Flagman;
  Sub_004A21B4(V34, F8.FPosition.Sub_00890D28);
  V34[1] := 0;
  V40 := F20;
  V40[1] := 0;
  L4 := Sub_005103E0(V40, V34);
  if (FMoveMode = 0) and F134 and (F3C * 2.0 < L4) and (F12C >= 0) and (F154 <> '') then
  begin
    F158 := True;
    F8.Sub_007CA310(F154);
  end;
  while (FMoveMode <> 0) and (L10 > cXMathEpsilon) and not B do
  begin
    F158 := False;
    Sub_007D5CF4(Sub_004A6E64(Sqr(L4 / F148), F138, F13C));
    F38 := Sub_004A6E64(Sqr(L4 / F148), F140, F144);
    L11 := True;
    Sub_004A21B4(V34, F8.FPosition.Sub_00890D28);
    V34[1] := 0;
    V40 := F20;
    V40[1] := 0;
    Sub_005103E0(V40, V34);                      { result unused in the original }
    L1C := (F30 / F2C) / (Sub_004A64E4(F38) / F34);
    V64 := F8.Sub_007CC45C;
    V64[1] := 0;
    V88 := Sub_004A3C30(V64, CHalfPi);
    T := Sub_004A3308(V88);                      { result overwritten below, as in the original }
    T := Sub_004A368C(V88, L1C);
    V88 := T;
    V70 := Sub_004A2338(F8.FPosition.Sub_00890D28, V88);
    V70[1] := 0;
    L20 := Sub_005103E0(F20, V70) - F3C;
    V7C := Sub_004A2504(F8.FPosition.Sub_00890D28, V88);
    V7C[1] := 0;
    L24 := Sub_005103E0(F20, V7C) - F3C;
    Sub_004A2520(F20, F8.FPosition.Sub_00890D28, V4C);
    V4C[1] := 0;
    V58 := F8.Sub_007CC45C;
    V58[1] := 0;
    Sub_004A328C(V58);
    if Sub_0050FD4C(V4C, NullVector) then
      V4C := V58;
    L18 := Sub_004A6E64(Sub_004A3528(V4C, V58), -1, 1);
    if (L20 < L1C) or (L24 < L1C) then
    begin
      if Sub_004A2A60(V4C, V58)[1] > 0.0 then
        Sub_007D0910(Sub_004A6520(Sub_004A67B8(L18)))
      else
        Sub_007D0910(-Sub_004A6520(Sub_004A67B8(L18)));
    end
    else if L18 < F40 then
    begin
      if Sub_004A2A60(V4C, V58)[1] > 0.0 then
        Sub_007D0AD4(1.0, L10)
      else
        Sub_007D0AD4(-1.0, L10);
    end
    else
    begin
      if Sub_004A2A60(V4C, V58)[1] > 0.0 then
        Sub_007D0910(Sub_004A6520(Sub_004A67B8(L18)))
      else
        Sub_007D0910(-Sub_004A6520(Sub_004A67B8(L18)));
    end;
    Sub_007D09E4(L10);
    Sub_004A21B4(V34, F8.FPosition.Sub_00890D28);
    V34[1] := 0;
    V40 := F20;
    V40[1] := 0;
    L4 := Sub_005103E0(V40, V34);
    if NotTrue(L4 > F3C) then                    { 7D628D, as 7D3664 }
    begin
      if F1C then
      begin
        Sub_007D23CC(False);
        if F68 <> '' then
          F8.Sub_007CA310(F68);
      end
      else
      begin
        if (L28 = nil) or (TXTrackPoint(L28.FField0495).MovementMode = 0) then
        begin
          Sub_007D1AA0(0);
          if F5C <> '' then
            F8.Sub_007CA310(F5C);
        end;
        B := True;
      end;
    end;
  end;
  if L11 or ChangedBit4(F8) then
  begin
    O := F8;
    if O.FField0169 then
      TXCollisionInertia(O.FCollisionInertia).Sub_0082BC70;
    O.Sub_004CB948(O.FPosition);
  end;
end;

{ 0x7D6348 }
procedure TXTrackPoint.Sub_007D6348(A, B, C, D: TAffineVector);
var
  T1, T2: TAffineVector;
begin
  if FMoveMode = 0 then
    Exit;
  if NotTrue(CExt0_34 >= Abs(Sub_004A29D0(D, YVector))) then  { 7D639A }
    Exit;
  Sub_004A2504(B, A, T1);
  T1[1] := 0;
  if NotTrue(Sub_004A3264(T1) >= cXMathEpsilon) then  { 7D63C5 }
    Exit;
  Sub_004A2504(F20, A, T2);
  T2[1] := 0;
  if Sub_004A29D0(T2, D) > 0.0 then
    Exit;
  Sub_004A2504(C, A, T2);
  T2[1] := 0;
  D[1] := 0;
  F20 := Sub_004A27A4(F20, D, Sub_004A31FC(T1) - Sub_004A31FC(T2));
end;

{ 0x7D6460 }
function TXTrackPoint.Sub_007D6460(Index: Integer; P2, P3: TAffineVector; A2: Integer): Boolean;
var
  World: TXWorld;
  Mask: TXCollisionInterface;
  Topo: TXTopology;
  B25, B26: Boolean;
  L1C, L20, S, K, I, J: Integer;
  L24: TXTopTrackPoints;
  LD, L15: TPoint;
  L54, L60, L6C, L78, L84, L90, L9C: TAffineVector;
begin
  L24 := nil;
  Result := False;
  if not (Sub_0050FBA0(A2, 0, Sub_007D1E20 - 1) and (Sub_005103E0(P2, P3) > 0.0)) then
    Exit;
  World := G_008FA508.FMap.FWorld;
  B25 := F44 = A2;
  Mask := World.FField0642;
  Result := not Mask.Sub_0084C63C(Index, P2, P3, True, L54, L60);
  if not Result then
  begin
    if B25 then
      F16C := 1.0;
    Exit;
  end;
  L84 := Sub_007D5A2C(A2).FPosition;
  if Sub_005103E0(P3, Sub_007D5A2C(A2).FPosition) > 0.0 then
    Mask.Sub_0084C63C(Index, P2, Sub_007D5A2C(A2).FPosition, True, L54, L60);
  B26 := True;
  while B26 do
  begin
    if Mask.Sub_0084A930(L60) then
      L1C := 1
    else
    begin
      L1C := 2;
      B26 := False;
      for I := A2 to Sub_007D1E20 - 2 do
      begin
        L6C := Sub_007D5A2C(I).FPosition;
        L9C := Sub_007D5A2C(I + 1).FPosition;
        Mask.Sub_0084C63C(Index, L6C, L9C, True, L90, L60);
        if Mask.Sub_0084A930(L60) then
          Break;
        Inc(L1C);
      end;
    end;
    World.Sub_007D9374(L54, LD);
    World.Sub_007D9374(L60, L15);
    if (Abs(LD.X - L15.X) - 1 > 0) or (Abs(LD.Y - L15.Y) - 1 > 0) then
    begin
      if not Mask.Sub_0084A930(L60) then
      begin
        if Sub_007D1E20 - 1 > A2 then
        begin
          Sub_007D5A2C(A2).FPosition := L90;
          for J := Sub_007D1E20 - 1 downto A2 + 1 do
            Sub_007D5A8C(J);
        end;
      end
      else
      begin
        SetLength(L24, L1C + 1);
        L24[0].X := P2[0];
        L24[0].Y := P2[2];
        L24[0].Enabled := True;
        for I := 0 to L1C - 1 do
        begin
          L24[I + 1].X := Sub_007D5A2C(A2 + I).FPosition[0];
          L24[I + 1].Y := Sub_007D5A2C(A2 + I).FPosition[2];
          L24[I + 1].Enabled := True;
        end;
        Topo := World.FTopology;
        if Topo <> nil then
        begin
          K := Topo.Sub_007DAFB8(LD.X, LD.Y);
          if K >= 0 then
            S := Topo.FZones[K].FComponent
          else
            S := -1;
          K := Topo.Sub_007DAFB8(L15.X, L15.Y);
          if K >= 0 then
            L20 := Topo.FZones[K].FComponent
          else
            L20 := -1;
          if not Topo.Sub_007DB9C8(L24, Index) then
          begin
            if (S >= 0) and (L20 >= 0) and (S <> L20) then
              Sub_007D31D0;
            Exit;
          end;
        end;
        for J := A2 + L1C - 2 downto A2 do
          Sub_007D5A8C(J);
        for I := 1 to High(L24) - 1 do
        begin
          L90 := Sub_004A2144(L24[I].X, 0, L24[I].Y);
          Sub_007D5A50(A2 + I - 1, L90);
        end;
      end;
      if B25 then
        F16C := 1.0;
    end
    else
    begin
      if B25 then
        F16C := 0;
      if (Abs(LD.X - L15.X) > 0) or (Abs(LD.Y - L15.Y) > 0) then
        Result := False;
    end;
    if B26 then
    begin
      L78 := L60;
      if Mask.Sub_0084C63C(Index, L78, L84, True, L54, L60) then
        B26 := False
      else
        B26 := (Sub_005103E0(L54, L84) > 0.0) or (Sub_005103E0(L60, L84) > 0.0);
    end;
  end;
end;

{ 0x7D6968 }
procedure TXTrackPoint.Sub_007D6968(Index: Integer);
var
  S0, S4, K: Integer;
  S8: TXCollisionTestPriorityOption;
  B19: Boolean;
  F1Cl, F20l: Single;
  World: TXWorld;
  Mask: TXCollisionInterface;
  Pt1, Pt2: TPoint;
  V28, V34, V40, V4C, V58, V64: TAffineVector;
begin
  if (F8 = nil) or (Index < 0) or (Index > High(G_008FA508.FMap.FWorld.FField0641)) then
    Exit;
  if Sub_007D5A2C(F44).F14 then
    Exit;
  V28 := F8.FPosition.Sub_00890D28;
  V40 := Sub_007D5A2C(F44).FPosition;
  B19 := True;
  World := G_008FA508.FMap.FWorld;
  Mask := World.FField0642;
  S4 := Mask.FPriority;
  S8 := Mask.FTestPriorityOption;
  Mask.FPriority := World.FField0641[Index].Priority;
  Mask.FTestPriorityOption := TXCollisionTestPriorityOption(World.FField0641[Index].Comparison);
  if Mask.Sub_0084A930(V28) then
  begin
    if (F16C = 0.0) or (FC.Count - 1 = F44) then
    begin
      V34 := V40;
      if not Sub_007D6460(Index, V28, V34, F44) and (G_008FA5E8 > 0.0) then
      begin
        F20l := 0;
        for K := F44 to Sub_007D1E20 - 2 do
        begin
          V58 := Sub_007D5A2C(K).FPosition;
          V64 := Sub_007D5A2C(K + 1).FPosition;
          F1Cl := Sub_005103E0(V58, V64);
          if F1Cl + F20l < G_008FA5E8 then
            Sub_007D6460(Index, V58, V64, K + 1)
          else
          begin
            Sub_004A2504(V64, V58, V4C);
            V4C[1] := 0;
            Sub_004A328C(V4C);
            F1Cl := G_008FA5E8 - F20l;
            V64 := Sub_004A27A4(V58, V4C, F1Cl);
            Sub_007D6460(Index, V58, V64, K + 1);
            Break;
          end;
          F20l := Sub_005103E0(V58, V64) + F20l;
        end;
      end;
    end
    else if F16C < 1.0 then
    begin
      Sub_004A2504(Sub_007D5A2C(F44 + 1).FPosition, Sub_007D5A2C(F44).FPosition, V4C);
      Sub_004A35D4(V4C, F16C);
      F20l := Sub_004A3214(V4C);
      if F20l > F170 then
      begin
        V34 := Sub_004A2338(Sub_007D5A2C(F44).FPosition, V4C);
        if Mask.Sub_0084D05C(Index, V28, V34) then
        begin
          Sub_007D5A2C(F44).FPosition := V34;
          F16C := 1.0;
        end
        else
          F16C := F16C / 2.0;
      end
      else
        F16C := 0;
    end
    else
    begin
      B19 := False;
      S0 := F44;
      for K := F44 + 1 to FC.Count - 1 do
      begin
        if Sub_007D5A2C(K).F14 then
          Break;
        V34 := Sub_007D5A2C(K).FPosition;
        World.Sub_007D9374(V34, Pt1);
        World.Sub_007D9374(V40, Pt2);
        if not Mask.Sub_0084D05C(Index, V28, V34) then
        begin
          if K = F44 + 1 then
            F16C := F16C / 2.0
          else
            Sub_007D1D34(S0);
          B19 := True;
          Break;
        end;
        S0 := K;
        V40 := V34;
      end;
      if not B19 then
      begin
        if S0 > F44 then
          Sub_007D1D34(S0)
        else
          F16C := 0;
      end;
    end;
    Mask.FPriority := S4;
    Mask.FTestPriorityOption := S8;
  end
  else if Sub_0050FBA0(F44 + 1, 0, FC.Count - 1) then
  begin
    V58 := Sub_007D5A2C(F44 + 1).FPosition;
    Sub_007D6460(Index, V40, V58, F44 + 1);
  end;
  if not B19 and (F16C < 1.0) then
    Sub_007D5A2C(F44).FPosition := V40;
  Sub_007D223C;
end;

{ 0x7D6E70 }
procedure TXTrackPoint.Sub_007D6E70(A: TObject);
begin
  if (F15C <> nil) and (A <> nil) then
  begin
    TXCastleWallCell(F15C).Sub_0074B78C(nil);
    F15C := nil;
  end;
  F160 := A;
end;

initialization
  G_009051F4 := TPersistentObjectList.Create;
  G_009051F4.OwnsItems := False;

finalization
  G_009051F4.Sub_0089E1B4;

end.
