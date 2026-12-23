{ ---- movement of the units: XTrackPoint (part of OC3Diff.lpr) ----
  The objects of the small world get a place, a direction, a way and the speeds of the game's units. Then many steps
  of different length run on both sides, through the call of the game object's own progress routine (0x7C4EEC), and
  after every step place, direction, the point of the way and the time carried over are compared bit for bit.
  Animations are only logged. No unit of the game has a movement preset: the animation files leave
  TrackPointPreset empty. }

const
  dgTrack = 128;      { the group of detours of the movement tests }
  cMoveFields = 'i44 b48 b1C f10 f14 f18 f20 f24 f28 f30 f38 b7C b9C fD4 fE4 b108 iF0 iF4 iF8 bFC bFD bFE f10C f16C';

type
  TT_FnPP = function(S, P: Pointer): Pointer;
  TT_PF = procedure(S: Pointer; A: Single);
  TT_PD = procedure(S: Pointer; D: Double);
  TT_PvD = procedure(S: Pointer; var D: Double);
  TT_BFD = function(S: Pointer; A: Single; D: Double): Boolean;
  TT_PB = procedure(S: Pointer; B: Byte);
  TT_FB = function(S: Pointer; B: Byte): Single;
  TT_BB = function(S: Pointer; B: Byte): Boolean;
  TT_IPtr = function(S, P: Pointer): Integer;
  TT_IP = function(S: Pointer; V: Integer): Integer;
  TT_PvI = procedure(S: Pointer; V: Integer; R: Pointer);
  TT_Prog = procedure(S, Times: Pointer; Flag: Boolean);

  PTrackSide = ^TTrackSide;
  TTrackSide = record
    Actor: array[0..cObjects - 1] of Pointer;
    Inertia: array[0..cObjects - 1] of Pointer;
    Master, Clock: Pointer;
    Ready: Boolean;
  end;

var
  Tracks: array[0..1] of TTrackSide;
  MoveUnit: Integer;          { the object that moves }
  MoveNow: Double;            { the game time }
  MoveScripts: Boolean;       { the states change the way, as the scripts of the game do }

function TS: PTrackSide; inline;
begin
  Result := @Tracks[NetSide];
end;

{ ---- hooks: animations and the record of the movement ---- }

procedure HkAnimName(Self, S: Pointer);
begin
  LogS('anim ');
  LogStr(S);
end;

procedure HkAnimIndex(Self: Pointer; Index: Integer; ARandom: Boolean);
begin
  LogS('anim ');
  LogI(Index);
  LogI(Ord(ARandom));
end;

{ a method pointer: Delphi puts it on the stack }
procedure HkFrameEventO(Self: Pointer; EDXv, ECXv: Integer; Data, Code: Pointer);
begin
  LogS('event ');
  LogI(Ord(Code <> nil));
end;

procedure HkFrameEventP(Self: Pointer; Value: TNotifyEvent);
begin
  LogS('event ');
  LogI(Ord(Assigned(Value)));
end;

procedure HkRecordMove(Self, G: Pointer);
begin
  LogS('record ');
  LogI(GoId(G));
end;

procedure HkFactor(Self: Pointer; V: Single);
begin
  LogS('factor ');
  LogFields(@V, 'f0');
end;

{ 0x872CE4, the clock of the game, read in every turn of the movement loop. The loop of the original does not end
  when the time is not used up: a unit that goes in a circle (movement modes 2 to 4) and stands on its only way
  point. Both sides are stopped here. }
var
  ClockReads: Integer;

function HkClock: Pointer;
begin
  Inc(ClockReads);
  if ClockReads > 20000 then
    RaiseException(cHangCode, 0, 0, nil);
  Result := TS^.Clock;
end;

{ ---- the units ---- }

function ActorFactor(A: Pointer): PSingle;
begin
  if NetSide = 0 then
    Result := PSingle(PByte(A) + $F8)
  else
    Result := @TXLODProxyActor(A).FIntervalFactor;
end;

procedure NeedMovement;
var
  K, J: Integer;
  G, A, M: Pointer;
begin
  NeedTracks;
  if TS^.Ready then
    Exit;
  TS^.Ready := True;
  TS^.Clock := RawNew('TXDateTimeManager', TXDateTimeManager);
  if NetSide = 0 then
    OrigPokeLong($9052C4, LongWord(TS^.Clock))
  else
    XDateTimeManager.G009052C4 := TXDateTimeManager(TS^.Clock);
  for K := 0 to cObjects - 1 do
  begin
    G := W^.GO[K];
    if G = nil then
      Continue;
    A := RawNew('TXLODProxyActor', TXLODProxyActor);
    TS^.Actor[K] := A;
    PPointer(GoF(G, $A4))^ := A;
    if K mod 3 <> 0 then
    begin
      if NetSide = 0 then
        TS^.Inertia[K] := TT_NewP(OA($82BA04))(OVMT('TXCollisionInertia'), 1, G)
      else
        TS^.Inertia[K] := TXCollisionInertia.Create(TXGameObject(G));
      PPointer(GoF(G, $198))^ := TS^.Inertia[K];
      PByte(GoF(G, $19C))^ := 1;
    end;
    PPointer(FA(G, $70, kSC))^ := NewCoords(1);
    M := System.GetMem(64);
    FillChar(M^, 64, 0);
    for J := 0 to 3 do
      PSingle(PByte(M) + J * 20)^ := 1;
    PPointer(FA(G, $38, kSC))^ := M;
  end;
end;

procedure ScPos(K: Integer; out P: PSingle);
begin
  P := CoordsF(PPointer(FA(W^.GO[K], $44, kSC))^);
end;

function MoveState: AnsiString;
begin
  if Rnd mod 3 = 0 then
    Result := ''
  else
    Result := 'State' + AnsiChar(48 + Rnd mod cStates);
end;

procedure AddWayPoint(K: Integer);
var
  V: array[0..2] of Single;
  P: PSingle;
  E: Pointer;
begin
  ScPos(K, P);
  case Rnd mod 8 of
    0: SetV(@V, P[0], P[1], P[2]);                                { where it stands }
    1: SetV(@V, P[0] + RndF(-0.3, 0.3), 0, P[2] + RndF(-0.3, 0.3));
    2: SetV(@V, Round(RndX * 2) / 2 + 0.25, 0, Round(RndY * 2) / 2 + 0.25);
    3: SetV(@V, RndX, RndF(-1, 3), RndY);
  else
    SetV(@V, P[0] + RndF(-6, 6), 0, P[2] + RndF(-6, 6));
  end;
  if NetSide = 0 then
    E := TT_FnPP(OA($7D5A40))(PS^.TP[K], @V)
  else
    E := TXTrackPoint(PS^.TP[K]).Sub_007D5A40(PAffineVector(@V)^);
  if Rnd mod 5 = 0 then
    PutL(E, $10, Rnd mod 4);
end;

procedure SetupUnit(K: Integer);
const
  Names: array[0..7] of Integer = ($58, $5C, $60, $64, $68, $74, $98, $E0);
  { move step, its interval, turn step, its interval: moveproperty and rotateproperty of the unit files, the
    intervals as the script changes them for faster units }
  Steps: array[0..3] of Single = (0.03, 0.01, 0.06, 0.0225);
  Intervals: array[0..5] of Integer = (25, 20, 17, 33, 12, 100);
  Turns: array[0..4] of Single = (10, 5, 1, 45, 0);
var
  G, T, C: Pointer;
  J: Integer;
  A: Double;
  P: PSingle;
begin
  G := W^.GO[K];
  T := PS^.TP[K];
  C := PPointer(FA(G, $44, kSC))^;
  P := CoordsF(C);
  SetV(P, RndX, 0, RndY);
  P[3] := 1;
  if Rnd mod 6 = 0 then
    P[1] := RndF(-1, 4);
  Move(P^, (PByte(PPointer(FA(G, $38, kSC))^) + 48)^, 16);
  A := RndF(-Pi, Pi);
  case Rnd mod 8 of
    0: A := 0;
    1: A := Pi / 2;
    2: A := (Integer(Rnd mod 9) - 4) * Pi / 4;
  end;
  { units lie: their direction points up, their up vector backwards }
  SetV(CoordsF(PPointer(FA(G, $48, kSC))^), 0, 1, 0);
  SetV(CoordsF(PPointer(FA(G, $4C, kSC))^), Cos(A), 0, Sin(A));
  SetV(CoordsF(PPointer(FA(G, $70, kSC))^), 0, 0, 0);
  SetV(GoF(G, $DC), 1, 0, 0);
  SetV(GoF(G, $F4), 0, -1, 0);
  if Rnd mod 10 = 0 then
  begin
    SetV(CoordsF(PPointer(FA(G, $48, kSC))^), Sin(A), 0, Cos(A));
    SetV(CoordsF(PPointer(FA(G, $4C, kSC))^), 0, 1, 0);
    SetV(GoF(G, $F4), 0, 0, 1);
  end;
  PByte(GoF(G, $10C))^ := 1;
  PByte(FA(G, $54, kSC))^ := 0;
  PByte(FA(G, $74, kSC))^ := 0;
  PDouble(GoF(G, $148))^ := MoveNow;
  ActorFactor(TS^.Actor[K])^ := 1;
  { the track point }
  TN_P0(NM($7D5AC0, @TXTrackPoint.Sub_007D5AC0))(T);
  PutL(T, $44, 0);
  PutByte(T, $48, 0);
  PutByte(T, $1C, 0);
  PutByte(T, $7C, 0);
  PutByte(T, $9C, 0);
  PutP(T, $78, nil);
  PutL(T, $E4, 0);
  PutL(T, $F0, 0);
  PutL(T, $F4, 0);
  PutL(T, $F8, 0);
  PutL(T, $FC, 0);
  PutByte(T, $108, 0);
  PutL(T, $12C, LongWord(-1));
  PutByte(T, $168, 0);
  PutF(T, $16C, 1);
  PutL(T, $6C, LongWord(-1));
  PutL(T, $70, LongWord(-1));
  if Rnd mod 5 = 0 then
  begin
    PutF(T, $30, RndF(0, 0.5));
    PutL(T, $2C, 1 + Rnd mod 200);
    PutF(T, $38, RndF(0, 90));
    PutL(T, $34, 1 + Rnd mod 200);
    PutF(T, $3C, RndF(0, 1));
    PutF(T, $40, RndF(-1, 1));
    PutF(T, $54, RndF(0, 2));
  end
  else
  begin
    PutF(T, $30, Steps[Rnd mod 4]);
    PutL(T, $2C, Intervals[Rnd mod 6]);
    PutF(T, $38, Turns[Rnd mod 5]);
    PutL(T, $34, Intervals[Rnd mod 6] * 2);
    PutF(T, $3C, 0.25);
    if Rnd and 1 = 0 then
      PutF(T, $40, 10)          { as in refunit.prop: a cosine is always below it, so the unit turns step by step }
    else
      PutF(T, $40, Cos(10 * Pi / 180));
    PutF(T, $54, Rnd mod 2);
  end;
  PutF(T, $110, PSingle(PByte(T) + $30)^);
  for J := 0 to High(Names) do
    SetStr(T, Names[J], MoveState);
  SetStr(T, $4C, 'walk');
  SetStr(T, $50, 'idle');
  for J := 1 to Rnd mod 7 do
    AddWayPoint(K);
end;

function MoveStep: Double;
begin
  case Rnd mod 12 of
    0: Result := 1;                          { a pause of a second }
    1: Result := RndF(0.2, 1);
    2: Result := 1 / 60;
    3: Result := 1 / 30;
    4: Result := 0.001;
    5: Result := 0;
    6: Result := 0.04;
  else
    Result := RndF(0.002, 0.08);
  end;
end;

{ what the scripts do to a unit; Free: also what they only do from outside of its movement step }
procedure MoveOrder(K: Integer; Free: Boolean);
var
  T: Pointer;
  V: array[0..2] of Single;
  P: PSingle;
  J: Integer;
begin
  T := PS^.TP[K];
  ScPos(K, P);
  case Rnd mod 12 of
    0: TT_PB(NM($7D1AA0, @TXTrackPoint.Sub_007D1AA0))(T, 0);
    1: AddWayPoint(K);
    2:
      begin      { a new way }
        TN_P0(NM($7D5AC0, @TXTrackPoint.Sub_007D5AC0))(T);
        for J := 0 to Rnd mod 4 do
          AddWayPoint(K);
        TN_PI(NM($7D1D34, @TXTrackPoint.Sub_007D1D34))(T, 0);
        TT_PB(NM($7D1AA0, @TXTrackPoint.Sub_007D1AA0))(T, 1);
      end;
    3:
      begin      { a detour, as the collision sets it }
        SetV(@V, P[0] + RndF(-1, 1), 0, P[2] + RndF(-1, 1));
        TN_PP(NM($7D23D8, @TXTrackPoint.Sub_007D23D8))(T, @V);
        TT_PB(NM($7D23CC, @TXTrackPoint.Sub_007D23CC))(T, 1);
      end;
    4: TT_PB(NM($7D23CC, @TXTrackPoint.Sub_007D23CC))(T, 0);
    5:
      if Free then
      begin      { pushed by another unit }
        P[0] := P[0] + RndF(-0.05, 0.05);
        P[2] := P[2] + RndF(-0.05, 0.05);
        PByte(FA(W^.GO[K], $54, kSC))^ := PByte(FA(W^.GO[K], $54, kSC))^ or $10;
      end;
    6:
      begin      { turn to a point, a direction, an object }
        SetV(PByte(T) + $8C, P[0] + RndF(-3, 3), 0, P[2] + RndF(-3, 3));
        SetV(PByte(T) + $80, RndF(-1, 1), 0, RndF(-1, 1));
        J := 1 + Rnd mod LongWord(cObjects - 1);
        PutP(T, $78, W^.GO[J]);
        TT_PB(NM($7D2788, @TXTrackPoint.Sub_007D2788))(T, Rnd mod 4);
      end;
    7: TT_PF(NM($7D5CF4, @TXTrackPoint.Sub_007D5CF4))(T, RndF(0.005, 0.08));
    8: TN_PI(NM($7D1D34, @TXTrackPoint.Sub_007D1D34))(T, Integer(Rnd mod 8) - 1);
    9: TT_PB(NM($7D1AA0, @TXTrackPoint.Sub_007D1AA0))(T, 1 + Rnd mod 5);
    10:
      begin
        SetV(@V, P[0] + RndF(-1, 1), 0, P[2] + RndF(-1, 1));
        TN_PP(NM($7D2310, @TXTrackPoint.Sub_007D2310))(T, @V);
      end;
  end;
end;

procedure MoveExec(State: Pointer);
begin
  LogS('state ');
  LogI(GetL(State, $1C));
  if MoveScripts and (Rnd mod 4 = 0) then
    MoveOrder(MoveUnit, False);
end;

procedure LogUnit(K: Integer);
var
  G: Pointer;
begin
  G := W^.GO[K];
  LogS(#10'at ');
  LogFields(CoordsF(PPointer(FA(G, $44, kSC))^), 'f0 f4 f8');
  LogFields(CoordsF(PPointer(FA(G, $4C, kSC))^), 'f0 f4 f8 fC');
  LogFields(CoordsF(PPointer(FA(G, $48, kSC))^), 'f0 f4 f8');
  LogFields(CoordsF(PPointer(FA(G, $70, kSC))^), 'f8');
  LogFields(PS^.TP[K], cMoveFields);
  LogFields(FA(G, $54, kSC), 'b0');
  LogFields(ActorFactor(TS^.Actor[K]), 'f0');
  if TS^.Inertia[K] <> nil then
    LogFields(TS^.Inertia[K], 'f48 f4C f50');
end;

procedure MoveBegin(Side: Integer);
var
  K: Integer;
begin
  PathBegin(Side);
  DetourSelect(dgLog or dgPath or dgTrack);
  MoveNow := Rnd mod 1000;
  NeedMovement;
  for K := 0 to cStates - 1 do      { the string pool was emptied }
    SetStr(ListItem(GetP(W^.GoSM, $14), K), 8, 'State' + AnsiChar(48 + K));
  PDouble(FA(W^.Prj, $E0, kPRJ))^ := MoveNow;
  case Rnd mod 4 of
    0: PutF(TS^.Clock, $14, 100);
    1: PutF(TS^.Clock, $14, 300);
  else
    PutF(TS^.Clock, $14, 200);
  end;
  PutF(TS^.Clock, $18, 200);
  OrigPokeLong($8F2008, 1);
  OC3Random.RandSeed := 1;
  WorldExec := MoveExec;
  MoveScripts := False;
  ClockReads := 0;
end;

procedure MoveEnd(var O: TOut);
begin
  WorldExec := nil;
  O.Text := LogText;
  DropPath;
end;

procedure SetLookAhead(V: Single);
begin
  if NetSide = 0 then
    OrigPokeLong($8FA5E8, PLongWord(@V)^)
  else
    G_008FA5E8 := V;
end;

{ 0x7C4EEC: many steps of one unit; OnMap: with the look at the map in front of it (0x7D6968), which the game
  switches on for every unit }
procedure MoveRun(Side: Integer; var O: TOut; OnMap: Boolean);
const
  Fills: array[0..2] of LongWord = (0, LongWord(-1), 1);
var
  K, N, J, X, Y: Integer;
  Times: TProgressTimes;
  P: PSingle;
  Q, G: Pointer;
  Stop: Boolean;
begin
  if Side = 0 then
    UndefinedWay := False;
  MoveBegin(Side);
  if OnMap then
    TN_P0(NM($7DCBC0, @TXTopology.Sub_007DCBC0))(PS^.Topo);
  repeat
    K := 1 + Rnd mod LongWord(cObjects - 1);
  until W^.GO[K] <> nil;
  MoveUnit := K;
  SetupUnit(K);
  SetLookAhead(0);
  if OnMap then
  begin
    if Rnd mod 4 <> 0 then
      SetLookAhead(4);
    PutByte(PS^.TP[K], $168, 1);
    PutF(PS^.TP[K], $170, 0.1);
    PutL(PS^.TP[K], $174, Ord(Rnd mod 5 <> 0));
  end;
  { 0x7D6968 reads the point of the way without looking whether there is one: a unit on a detour without a way
    reads the free place behind the list, in both programs }
  if OnMap and (ListCount(GetP(PS^.TP[K], $C)) = 0) then
    AddWayPoint(K);
  LogTrack(PS^.TP[K]);
  MoveScripts := Rnd mod 3 <> 0;
  TT_PB(NM($7D1AA0, @TXTrackPoint.Sub_007D1AA0))(PS^.TP[K], 1 + Ord(Rnd mod 4 = 0) * Rnd mod 5);
  N := 1 + Rnd mod 60;
  for J := 1 to N do
  begin
    if MoveScripts and (Rnd mod 10 = 0) then
      MoveOrder(K, True);
    if OnMap and (Rnd mod 30 = 0) then
    begin      { something is built or falls }
      X := Rnd mod LongWord(PathW);
      Y := Rnd mod LongWord(PathH);
      DrawRect(X, Y, X + 3, Y + 3, Ord(Rnd mod 3 <> 0) * RndTag);
      TT_PIIII(NM($7DE2C0, @TXTopology.Sub_007DE2C0))(PS^.Topo, X - 1, Y - 1, X + 4, Y + 4);
    end;
    Times.deltaTime := MoveStep;
    MoveNow := MoveNow + Times.deltaTime;
    Times.newTime := MoveNow;
    PDouble(FA(W^.Prj, $E0, kPRJ))^ := MoveNow;
    Q := NM($7C4EEC, @TXGameObject.Sub_007C4EEC);
    G := W^.GO[K];
    Stop := Rnd and 1 = 0;
    StackFill(Fills[Rnd mod 3]);
    TT_Prog(Q)(G, @Times, Stop);
    PDouble(GoF(G, $148))^ := MoveNow;
    LogUnit(K);
    if Rnd and 1 = 0 then
    begin      { the matrix is made anew when the frame is drawn }
      ScPos(K, P);
      Move(P^, (PByte(PPointer(FA(G, $38, kSC))^) + 48)^, 12);
      PByte(FA(G, $54, kSC))^ := 0;
    end;
  end;
  LogTrack(PS^.TP[K]);
  MoveEnd(O);
end;

procedure R_Move(Side: Integer; var I: TInp; var O: TOut);
begin
  MoveRun(Side, O, False);
end;

procedure R_MoveMap(Side: Integer; var I: TInp; var O: TOut);
begin
  MoveRun(Side, O, True);
end;

{ the routines one by one, with a unit in any state }
procedure R_MoveAsk(Side: Integer; var I: TInp; var O: TOut);
var
  K, J: Integer;
  T: Pointer;
  D: Double;
  V: array[0..2] of Single;
  F: Single;

  procedure LogV;
  begin
    LogFields(@V, 'f0 f4 f8');
  end;

  procedure LogD;
  begin
    LogHex(@D, 8);
  end;

  procedure RndTurn;
  var
    P: PSingle;
  begin
    ScPos(K, P);
    SetV(PByte(T) + $8C, P[0] + RndF(-3, 3), 0, P[2] + RndF(-3, 3));
    SetV(PByte(T) + $80, RndF(-1, 1), 0, RndF(-1, 1));
    J := 1 + Rnd mod LongWord(cObjects - 1);
    PutP(T, $78, W^.GO[J]);
    PutByte(T, $7C, Rnd mod 4);
  end;

begin
  MoveBegin(Side);
  repeat
    K := 1 + Rnd mod LongWord(cObjects - 1);
  until W^.GO[K] <> nil;
  MoveUnit := K;
  SetupUnit(K);
  T := PS^.TP[K];
  PutByte(T, $48, Rnd mod 6);
  PutL(T, $44, Rnd mod LongWord(ListCount(GetP(T, $C)) + 1));
  if ListCount(GetP(T, $C)) = 0 then
    AddWayPoint(K);
  if GetL(T, $44) >= LongWord(ListCount(GetP(T, $C))) then
    PutL(T, $44, 0);
  if Rnd mod 4 = 0 then
  begin
    SetV(PByte(T) + $10, RndX, 0, RndY);
    PutByte(T, $1C, 1);
  end;
  TN_P0(NM($7D223C, @TXTrackPoint.Sub_007D223C))(T);
  RndTurn;
  D := MoveStep;
  F := RndF(-200, 200);
  J := Rnd mod 22;
  LogI(J);
  case J of
    0: TT_PF(NM($7D0910, @TXTrackPoint.Sub_007D0910))(T, F);
    1: TT_PvD(NM($7D09E4, @TXTrackPoint.Sub_007D09E4))(T, D);
    2: LogI(Ord(TT_BFD(NM($7D0AD4, @TXTrackPoint.Sub_007D0AD4))(T, 1, D)));
    3: LogI(Ord(TT_BFD(NM($7D0AD4, @TXTrackPoint.Sub_007D0AD4))(T, -1, D)));
    4: LogI(Ord(TN_B0(NM($7D1824, @TXTrackPoint.Sub_007D1824))(T)));
    5: LogI(Ord(TN_B0(NM($7D1968, @TXTrackPoint.Sub_007D1968))(T)));
    6: LogI(Ord(TN_B0(NM($7D1A24, @TXTrackPoint.Sub_007D1A24))(T)));
    7: LogI(Byte(TN_I0(NM($7D1CF8, @TXTrackPoint.MovementMode))(T)));
    8: LogI(Ord(TN_B0(NM($7D2458, @TXTrackPoint.Sub_007D2458))(T)));
    9:
      begin
        F := TT_FB(NM($7D2570, @TXTrackPoint.Sub_007D2570))(T, Rnd mod 4);
        LogFields(@F, 'f0');
      end;
    10: LogI(Ord(TT_BB(NM($7D2678, @TXTrackPoint.Sub_007D2678))(T, Rnd mod 4)));
    11: TN_P0(NM($7D2998, @TXTrackPoint.Sub_007D2998))(T);
    12: LogI(TN_I0(NM($7D3060, @TXTrackPoint.Sub_007D3060))(T));
    13: LogI(TT_IP(NM($7D3118, @TXTrackPoint.Sub_007D3118))(T, Rnd mod 5));
    14: TT_PD(NM($7D47A8, @TXTrackPoint.Sub_007D47A8))(T, D);
    15: TN_P0(NM($7D3D98, @TXTrackPoint.Sub_007D3D98))(T);
    16: TN_PI(NM($7D1DAC, @TXTrackPoint.Sub_007D1DAC))(T, Integer(Rnd mod 8) - 1);
    17: if NetSide = 0 then
          TT_PvI(OA($7D4C44))(T, Integer(Rnd mod 8) - 1, @V)
        else
          PAffineVector(@V)^ := TXTrackPoint(T).Sub_007D4C44(Integer(Rnd mod 8) - 1);
    18: if NetSide = 0 then
          TN_PP(OA($7D4D78))(T, @V)
        else
          PAffineVector(@V)^ := TXTrackPoint(T).Sub_007D4D78;
    19: if NetSide = 0 then
          TN_PP(OA($7D2404))(T, @V)
        else
          PAffineVector(@V)^ := TXTrackPoint(T).Sub_007D2404;
    20: TN_PI(NM($7D5A8C, @TXTrackPoint.Sub_007D5A8C))(T, Integer(Rnd mod 8) - 1);
    21: TT_PF(NM($7D5B88, @TXTrackPoint.Sub_007D5B88))(T, F);
  end;
  LogD;
  if J in [17..19] then
    LogV;
  LogUnit(K);
  LogTrack(T);
  MoveEnd(O);
end;

procedure RegisterTrack;
begin
  CheckLayout(OSize('TXCollisionInertia'), 'TXCollisionInertia', [@TXCollisionInertia(nil).F48,
    @TXCollisionInertia(nil).F98, @TXCollisionInertia(nil).FB0], [$48, $98, $B0]);
  CheckLayout(OSize('TXDateTimeManager'), 'TXDateTimeManager', [@TXDateTimeManager(nil).FSpeedFactor,
    @TXDateTimeManager(nil).FNormalSpeedFactor], [$14, $18]);
  CheckDelta('TOSWBaseSceneObject', kSC, [@TOSWBaseSceneObject(nil).FLocalMatrix, @TOSWBaseSceneObject(nil).FChanges,
    @TOSWBaseSceneObject(nil).FRotation, @TOSWBaseSceneObject(nil).FIsCalculating], [$38, $54, $70, $74]);
  CheckDelta('TXGameObject', kGO, [@TXGameObject(nil).FActor, @TXGameObject(nil).FField0433,
    @TXGameObject(nil).FField0432, @TXGameObject(nil).FField0169], [$A4, $DC, $F4, $19C]);
  Both(dgTrack, $872CE4, @XDateTimeManager.Sub_00872CE4, @HkClock);
  Both(dgTrack, $7D1F6C, @TXTrackPoint.Sub_007D1F6C, @HkAnimName);
  Both(dgTrack, $7D1E34, @TXTrackPoint.Sub_007D1E34, @HkAnimIndex);
  Both(dgTrack, $7D1F00, @TXTrackPoint.Sub_007D1F00, @HkAnimIndex);
  Detour(dgTrack, OA($86EDE0), @HkFrameEventO);
  Detour(dgTrack, @TXAnimationController.Sub_0086EDE0, @HkFrameEventP);
  Both(dgTrack, $733230, @TXRecordManager.Sub_00733230, @HkRecordMove);
  Both(dgTrack, $7C80D8, @TXGameObject.Sub_007C80D8, @HkFactor);
  Add('XTrackPoint: steps of a unit', $7D316C, 0, 0, 1, False, GenNone, R_Move);
  Tests[High(Tests)].Share := 4;
  Add('XTrackPoint: steps on a map', $7D6968, 0, 0, 1, False, GenNone, R_MoveMap);
  Tests[High(Tests)].Share := 10;
  Tests[High(Tests)].Known := KnownUndefinedWay;
  Add('XTrackPoint: single routines', $7D0910, 0, 0, 1, False, GenNone, R_MoveAsk);
end;
