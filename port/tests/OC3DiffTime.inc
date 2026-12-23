{ ---- the progress of the state of an object (part of OC3Diff.lpr) ----
  XGameObject 0x7C4BD4 (the scene), 0x7C4CC8 (the turn of the player's units) and 0x7C4DB0 (the children): which part
  of the interval of the state has passed, when the script of the state runs, the time of the last progress. The parts
  behind them (script, movement, matrix, actor) only write that they were called, in their order and with what. }

const
  dgTime = 512;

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

procedure RegisterTime;
begin
  CheckLayout(OSize('TXStateMachineProperty'), 'TXStateMachineProperty', [@TXStateMachineProperty(nil).FActive,
    @TXStateMachineProperty(nil).FProgressOption, @TXStateMachineProperty(nil).FInterval], [$C, $20, $24]);
  CheckDelta('TXGameObject', kGO, [@TXGameObject(nil).FField0801, @TXGameObject(nil).FField0379,
    @TXGameObject(nil).FActor], [$140, $15C, $A4]);
  Both(dgTime, $7C4F50, @TXGameObject.Sub_007C4F50, @HkStateRun);
  Both(dgTime, $7C4EEC, @TXGameObject.Sub_007C4EEC, @HkMoveRun);
  Both(dgTime, $4CBB74, @TOSWBaseSceneObject.Sub_004CBB74, @HkSceneRun);
  Add('XGameObject: progress of the state', $7C4CC8, 0, 0, 1, False, GenNone, R_StateTime);
  Tests[High(Tests)].Share := 2;
end;
