{ ---- the progress of the state of an object (part of OC3Diff.lpr) ----
  XGameObject 0x7C4BD4 (the scene), 0x7C4CC8 (the turn of the player's units) and 0x7C4DB0 (the children): which part
  of the interval of the state has passed, when the script of the state runs, the time of the last progress. The parts
  behind them (script, movement, matrix, actor) only write that they were called, in their order and with what. }

const
  dgTime = 512;
  dgSect = 1024;      { the sections of a player's progress }

var
  TimeObj: array[0..1] of Pointer;
  TimeSMP: array[0..1] of Pointer;

procedure TimeCall(const Name: string; Times: Pointer);
begin
  LogS(Name);
  if Times <> nil then
    LogFields(Times, 'i0 i4 i8 iC');
end;

procedure HkStateRun(Self, Times: Pointer);
begin
  TimeCall(' script', Times);
  LogFields(GoF(Self, $140), 'f0');
end;

procedure HkMoveRun(Self, Times: Pointer; Flag: Boolean);
begin
  TimeCall(' move' + IntToStr(Ord(Flag)), Times);
end;

procedure HkSceneRun(Self, Times: Pointer);
begin
  TimeCall(' scene', Times);
end;

procedure HkActorTime(Self, Times: Pointer);
begin
  TimeCall(' actor', Times);
end;

procedure NeedTimeObject;
var
  Props: Pointer;
begin
  NeedCrowd(1);
  if TimeObj[NetSide] <> nil then
    Exit;
  TimeObj[NetSide] := RawNew('TXGameObject', TXGameObject);
  Props := RawNew('TXProperties', TXProperties);
  TimeSMP[NetSide] := RawNew('TXStateMachineProperty', TXStateMachineProperty);
  PutP(Props, $28, TimeSMP[NetSide]);
  PPointer(GoF(TimeObj[NetSide], $C8))^ := Props;
  PPointer(GoF(TimeObj[NetSide], $A4))^ := RawNew('TXLODProxyActor', TXLODProxyActor);
end;

procedure R_StateTime(Side: Integer; var I: TInp; var O: TOut);
const
  cSpeed: array[0..5] of Single = (200, 100, 50, 150, 300, 400);
  cStep: array[0..5] of Double = (0.01, 0.025, 1 / 60, 1 / 32, 0.1, 0.2);
  cInterval: array[0..6] of Integer = (100, 150, 1000, 330, 1, 70, 10000);
var
  K: Integer;
  Times: TProgressTimes;
  G, F: Pointer;
  Mode: LongWord;
begin
  NetSide := Side;
  LogReset;
  NeedTimeObject;
  DetourSelect(dgLog or dgTrack or dgCrowd or dgTime);
  ClockReads := 0;
  PutF(TS^.Clock, $14, cSpeed[Rnd mod 6]);
  PutF(TS^.Clock, $18, cSpeed[Rnd mod 3]);
  G := TimeObj[Side];
  PutByte(TimeSMP[Side], $C, Ord(Rnd mod 8 <> 0));
  PutByte(TimeSMP[Side], $20, Rnd mod 5 mod 4);
  PutL(TimeSMP[Side], $24, cInterval[Rnd mod 7]);
  PByte(GoF(G, $A0))^ := Ord(Rnd mod 8 <> 0);
  PSingle(GoF(G, $140))^ := RndF(0, 1);
  Times.newTime := RndF(0, 1000);
  PDouble(GoF(G, $148))^ := Times.newTime;
  ActorStepLog := HkActorTime;
  for K := 1 to 30 do
  begin
    if Rnd and 1 = 0 then
      Times.deltaTime := cStep[Rnd mod 6]
    else
      Times.deltaTime := RndF(0, 0.3);
    if Rnd mod 8 <> 0 then                       { else: a second call in the same moment }
      Times.newTime := Times.newTime + Times.deltaTime;
    PByte(GoF(G, $15C))^ := Rnd and 1;
    Mode := Rnd mod 4;
    LogS(#10 + IntToStr(Mode) + ':');
    F := NM($7C4CC8, @TXGameObject.Sub_007C4CC8);
    if Mode = 0 then
      F := NM($7C4BD4, @TXGameObject.Sub_007C4BD4)
    else if Mode = 1 then
      F := NM($7C4DB0, @TXGameObject.Sub_007C4DB0);
    TN_PP(F)(G, @Times);
    LogFields(GoF(G, $140), 'f0');
    LogFields(GoF(G, $148), 'i0 i4');
    LogI(PByte(GoF(G, $15C))^);
  end;
  ActorStepLog := nil;
  DetourSelect(dgLog);
  O.Text := LogText;
end;

{ ---- the sections of the progress of a player ----
  XPlayer 0x78D830 .. 0x78E14C: every unit stands in the section of its interval; a section steps its units when the
  interval is over, at most a given number of them in one turn, the others in the turns after it. Which unit is stepped
  in which turn, and with what time, decides the order of everything that happens in a match. }

const
  cSectUnits = 14;

var
  SectObj: array[0..1, 0..cSectUnits - 1] of Pointer;

procedure HkUnitStep(Self, Times: Pointer);
begin
  LogS(' u');
  LogI(PLongInt(GoF(Self, $174))^);
  LogFields(Times, 'i0 i4 i8 iC');
end;

function HkSectClock(Self: Pointer): Pointer;
begin
  Result := TS^.Clock;
end;

procedure R_Sections(Side: Integer; var I: TInp; var O: TOut);
type
  TT_Int = function(Self: Pointer; A: Integer): Integer;
const
  cSpeed: array[0..5] of Single = (200, 100, 50, 150, 300, 400);
  cStep: array[0..5] of Double = (0.01, 0.025, 1 / 60, 1 / 32, 0.1, 0.2);
  cInterval: array[0..5] of Integer = (100, 150, 1000, 40, 0, 330);
var
  K, N, M, J: Integer;
  Part: array[0..1] of Pointer;
  G, P, S, L: Pointer;
  Times: TProgressTimes;

  procedure Draw(Obj: Pointer);
  var
    SMP: Pointer;
  begin
    SMP := GetP(PPointer(GoF(Obj, $C8))^, $28);
    PutByte(SMP, 8, Ord(Rnd mod 8 <> 0));
    PutByte(SMP, $C, Rnd and 1);
    PutByte(SMP, $20, Rnd mod 3);
    PutL(SMP, $24, cInterval[Rnd mod 6]);
  end;

begin
  NetSide := Side;
  LogReset;
  NeedWorld;
  NeedCrowd(1);
  DetourSelect(dgLog or dgTrack or dgCrowd or dgSect);
  PutF(TS^.Clock, $14, cSpeed[Rnd mod 6]);
  PutF(TS^.Clock, $18, cSpeed[Rnd mod 3]);
  for K := 0 to cSectUnits - 1 do
  begin
    if SectObj[Side, K] = nil then
    begin
      G := RawNew('TXGameObject', TXGameObject);
      SectObj[Side, K] := G;
      PLongInt(GoF(G, $174))^ := K + 1;
      PPointer(GoF(G, $C8))^ := RawNew('TXProperties', TXProperties);
      PutP(PPointer(GoF(G, $C8))^, $28, RawNew('TXStateMachineProperty', TXStateMachineProperty));
    end;
    G := SectObj[Side, K];
    PPointer(GoF(G, $A8))^ := nil;
    PPointer(GoF(G, $1A0))^ := nil;
    Draw(G);
  end;
  PByte(FA(W^.Players, $AC, kPLAIN))^ := Ord(Rnd mod 12 = 0);
  for M := 0 to 1 do
  begin
    if Side = 0 then
      Part[M] := TT_NewP(OA($78DF0C))(OVMT('TXProgressPartition'), 1, W^.Pl[M])
    else
      Part[M] := TXProgressPartition.Create(TXPlayer(W^.Pl[M]));
    PutP(W^.Pl[M], $18, Part[M]);
    PutL(Part[M], $20, 1 + Rnd mod 6);
    if Rnd and 1 = 0 then
      PutL(Part[M], $C, 200 + Rnd mod 800);
  end;
  Times.newTime := RndF(0, 1000);
  for K := 1 to 40 do
  begin
    M := Rnd and 1;
    P := Part[M];
    G := SectObj[Side, Rnd mod cSectUnits];
    N := Rnd mod 12;
    if K < 12 then
      N := 0;
    LogS(#10 + IntToStr(N) + ':');
    case N of
      0, 1:
        begin
          TN_PP(NM($78E054, @TXProgressPartition.Sub_0078E054))(P, G);
          PPointer(GoF(G, $A8))^ := W^.Pl[M];
        end;
      2:
        begin
          TN_PP(NM($78E0A8, @TXProgressPartition.Sub_0078E0A8))(P, G);
          PPointer(GoF(G, $A8))^ := W^.Pl[M];
        end;
      3: TN_PP(NM($78E14C, @TXProgressPartition.Sub_0078E14C))(P, G);
      4:
        begin      { another state: the unit changes its section in a later turn }
          Draw(G);
          PutByte(P, 8, 1);
        end;
      5: LogI(TT_Int(NM($78DD40, @TXProgressPartition.Sub_0078DD40))(P, cInterval[Rnd mod 6]));
    else
      if Rnd and 1 = 0 then
        Times.deltaTime := cStep[Rnd mod 6]
      else
        Times.deltaTime := RndF(0, 0.3);
      Times.newTime := Times.newTime + Times.deltaTime;
      TN_PP(NM($78DFD4, @TXProgressPartition.Sub_0078DFD4))(P, @Times);
    end;
    LogI(PByte(P)[8]);
    LogFields(P, 'f10');
    L := GetP(P, $14);
    LogS('a');
    for J := 0 to ListCount(L) - 1 do
      LogI(PLongInt(GoF(ListItem(L, J), $174))^);
    for N := 0 to ListCount(GetP(P, $18)) - 1 do
    begin
      S := ListItem(GetP(P, $18), N);
      LogS('s');
      LogFields(S, 'i4 f8 iC i18 i1C i20 i24');
      L := GetP(S, $10);
      for J := 0 to ListCount(L) - 1 do
        LogI(PLongInt(GoF(ListItem(L, J), $174))^);
    end;
  end;
  for M := 0 to 1 do
  begin
    TN_P0(NM($78DD60, @TXProgressPartition.Sub_0078DD60))(Part[M]);
    PutP(W^.Pl[M], $18, nil);
  end;
  DetourSelect(dgLog);
  O.Text := LogText;
end;

procedure RegisterTime;
begin
  CheckLayout(OSize('TXStateMachineProperty'), 'TXStateMachineProperty', [@TXStateMachineProperty(nil).FActive,
    @TXStateMachineProperty(nil).FProgressOption, @TXStateMachineProperty(nil).FInterval], [$C, $20, $24]);
  CheckDelta('TXGameObject', kGO, [@TXGameObject(nil).FField0801, @TXGameObject(nil).FField0379,
    @TXGameObject(nil).FActor], [$140, $15C, $A4]);
  Both(dgTime, $7C4F50, @TXGameObject.Sub_007C4F50, @HkStateRun);
  Both(dgTime, $7C4EEC, @TXGameObject.Sub_007C4EEC, @HkMoveRun);
  Both(dgTime, $4CBB74, @TOSWBaseSceneObject.Sub_004CBB74, @HkSceneRun);
  CheckLayout(OSize('TXProgressPartition'), 'TXProgressPartition', [@TXProgressPartition(nil).FReassigning,
    @TXProgressPartition(nil).FAccumulator, @TXProgressPartition(nil).FSections, @TXProgressPartition(nil).FSectionLimit],
    [8, $10, $18, $20]);
  CheckLayout(OSize('TXProgressSection'), 'TXProgressSection', [@TXProgressSection(nil).FInterval,
    @TXProgressSection(nil).FActors, @TXProgressSection(nil).FTimes], [4, $10, $18]);
  Both(dgSect, $7C4CC8, @TXGameObject.Sub_007C4CC8, @HkUnitStep);
  Both(dgSect, $78DF00, @TXProgressPartition.Sub_0078DF00, @HkSectClock);
  Add('XGameObject: progress of the state', $7C4CC8, 0, 0, 1, False, GenNone, R_StateTime);
  Tests[High(Tests)].Share := 2;
  Add('XPlayer: sections of the progress', $78DFD4, 0, 0, 1, False, GenNone, R_Sections);
  Tests[High(Tests)].Share := 4;
end;
