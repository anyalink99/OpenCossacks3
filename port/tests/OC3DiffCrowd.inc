{ ---- many units in contact: XSpacePartition, XCollisionInertia (part of OC3Diff.lpr) ----
  Real cells (made by the constructor of each side) hold units with the box, the radius and the collision values of
  refunit.prop. The units walk by the progress routines of the game, so every contact, push, count of blocked steps
  and way around another unit comes from the routines of the side that runs:
    in view      0x828264 walks the cells and steps every unit there (0x7C4BD4);
    out of view  0x7C4CC8 steps one unit for the whole time since its last step.
  R_Crowd compares both sides. The option -crowd measures on the code of the original how far two runs of the same
  crowd with the same orders come apart (CrowdMeasure). }

const
  dgCrowd = 256;      { the group of detours of the crowd tests }
  cCrowd = 1200;

type
  PCrowdSide = ^TCrowdSide;
  TCrowdSide = record
    SP, Props: Pointer;
    GO, TP, CI: array[0..cCrowd - 1] of Pointer;
    Made: Integer;
    Found: Pointer;
  end;
  TT_Dim = procedure(S: Pointer; W, H, SW, SH: Single);
  TT_Add = function(S, O: Pointer): Pointer;
  TT_NewPP = function(Cls: Pointer; Alloc: Integer; A: Pointer): Pointer;

var
  Crowds: array[0..1] of TCrowdSide;
  CrowdN: Integer;
  CrowdNow: Double;
  CrowdFrom: Integer = 0;       { the first scene }
  CrowdStuck: Integer = 7;      { checks without a way on before a unit goes around (CIMaxCollideCounter) }
  CrowdPace: Integer = 25;      { milliseconds for a step of 0.03 }

function CS: PCrowdSide; inline;
begin
  Result := @Crowds[NetSide];
end;

{ the box of the model; a unit has its own box in the cells, this is asked only while it is added }
procedure HkActorBox(Self: Pointer; AMin, AMax: PAffineVector);
begin
  SetV(AMin, -0.25, -0.1, -0.25);
  SetV(AMax, 0.25, 0.9, 0.25);
end;

var
  ActorStepLog: procedure(Self, Times: Pointer);      { set by the test of the state's progress }

procedure HkActorStep(Self, Times: Pointer);
begin
  if Assigned(ActorStepLog) then
    ActorStepLog(Self, Times);
end;

function SpF(Ofs: Integer): Pointer;
begin
  if NetSide = 0 then
    Exit(PByte(CS^.SP) + Ofs);
  with TXSpacePartition(CS^.SP) do
    case Ofs of
      $A4: Result := @FCountX;
      $A8: Result := @FCountY;
      $BC: Result := @FSectors;
      $C0: Result := @FSpaceChildren;
      $C8: Result := @FVisibleLeft;
      $CC: Result := @FVisibleTop;
      $D0: Result := @FVisibleRight;
      $D4: Result := @FVisibleBottom;
      $1BC: Result := @FContactStamp;
    else
      Result := nil;
    end;
end;

{ a field of a cell: behind its list, which is longer in the port }
function SecF(S: Pointer; Ofs: Integer): Pointer;
begin
  Result := PByte(S) + Ofs;
  if NetSide = 1 then
    Inc(PByte(Result), TPersistentObjectList.InstanceSize - $1C);
end;

function SectorOf(X, Y: Integer): Pointer;
begin
  Result := PPointer(PByte(PPointer(PByte(PPointer(SpF($BC))^) + X * 4)^) + Y * 4)^;
end;

procedure NeedCrowd(N: Integer);
var
  K, J: Integer;
  G, C, P, A: Pointer;
begin
  NeedMovement;
  if CS^.SP = nil then
  begin
    if NetSide = 0 then
      CS^.SP := TT_NewPP(OA($822910))(OVMT('TXSpacePartition'), 1, nil)
    else
      CS^.SP := TXSpacePartition.Create(nil);
    CS^.Props := RawNew('TXProperties', TXProperties);
    PutP(CS^.Props, $28, RawNew('TXStateMachineProperty', TXStateMachineProperty));
    P := RawNew('TXCollisionMeshProperty', TXCollisionMeshProperty);
    PutByte(P, 8, 1);
    PutP(CS^.Props, $1C, P);
  end;
  while CS^.Made < N do
  begin
    K := CS^.Made;
    Inc(CS^.Made);
    G := RawNew('TXGameObject', TXGameObject);
    CS^.GO[K] := G;
    PLongWord(GoF(G, $174))^ := K + 1;
    PByte(GoF(G, $A0))^ := 1;
    PPointer(FA(G, $44, kSC))^ := NewCoords(2);
    for J := 0 to 2 do     { direction, up, scale }
      PPointer(FA(G, $48 + J * 4, kSC))^ := NewCoords(3);
    SetV(CoordsF(PPointer(FA(G, $50, kSC))^), 1, 1, 1);
    PPointer(FA(G, $70, kSC))^ := NewCoords(1);
    P := System.GetMem(64);
    FillChar(P^, 64, 0);
    PPointer(FA(G, $38, kSC))^ := P;
    PPointer(GoF(G, $C8))^ := CS^.Props;
    A := RawNew('TXLODProxyActor', TXLODProxyActor);
    PPointer(GoF(G, $A4))^ := A;
    if NetSide = 0 then
    begin
      CS^.TP[K] := TT_NewP(OA($7D2B88))(OVMT('TXTrackPoint'), 1, G);
      C := TT_NewP(OA($82BA04))(OVMT('TXCollisionInertia'), 1, G);
    end
    else
    begin
      CS^.TP[K] := TXTrackPoint.Create(TXGameObject(G));
      C := TXCollisionInertia.Create(TXGameObject(G));
    end;
    CS^.CI[K] := C;
    PPointer(GoF(G, $CC))^ := CS^.TP[K];
    if NetSide = 1 then      { the object for "none"; nil in the mapped original }
      TXGameObject(G).FCollisionData := G_008FA5DC;
    PPointer(GoF(G, $198))^ := C;
    PByte(GoF(G, $19C))^ := 1;
  end;
end;

procedure CrowdPos(K: Integer; out P: PSingle);
begin
  P := CoordsF(PPointer(FA(CS^.GO[K], $44, kSC))^);
end;

{ a unit as it is made in the game, standing at X, Z }
procedure CrowdUnit(K: Integer; X, Z, Angle: Single);
var
  G, T, C: Pointer;
  P: PSingle;
begin
  G := CS^.GO[K];
  T := CS^.TP[K];
  C := CS^.CI[K];
  CrowdPos(K, P);
  SetV(P, X, 0, Z);
  P[3] := 1;
  SetV(CoordsF(PPointer(FA(G, $48, kSC))^), 0, 1, 0);
  SetV(CoordsF(PPointer(FA(G, $4C, kSC))^), Cos(Angle), 0, Sin(Angle));
  SetV(CoordsF(PPointer(FA(G, $70, kSC))^), 0, 0, 0);
  SetV(GoF(G, $DC), 1, 0, 0);
  SetV(GoF(G, $F4), 0, -1, 0);
  PByte(GoF(G, $10C))^ := 1;
  PByte(FA(G, $54, kSC))^ := 7;          { the matrices have to be made }
  PByte(FA(G, $74, kSC))^ := 0;
  PDouble(GoF(G, $148))^ := CrowdNow;
  ActorFactor(PPointer(GoF(G, $A4))^)^ := 1;
  { moveproperty and rotateproperty of refunit.prop }
  TN_P0(NM($7D5AC0, @TXTrackPoint.Sub_007D5AC0))(T);
  PutL(T, $44, 0);
  PutByte(T, $48, 0);
  PutByte(T, $1C, 0);
  PutL(T, $E4, 0);
  PutByte(T, $7C, 0);
  SetV(PByte(T) + $10, 0, 0, 0);
  SetV(PByte(T) + $20, 0, 0, 0);
  PutF(T, $30, 0.03);
  PutL(T, $2C, CrowdPace);
  PutF(T, $38, 10);
  PutL(T, $34, 50);
  PutF(T, $3C, 0.25);
  PutF(T, $40, 10);
  { collisionmeshproperty of refunit.prop }
  PutByte(C, 8, 1);
  PutF(C, $C, 1);
  PutF(C, $10, 0.16);
  PutF(C, $14, 2);
  PutF(C, $18, 0.005);
  PutF(C, $1C, 5);
  PutF(C, $20, 5);
  PutF(C, $24, 4);
  PutF(C, $28, 0.001);
  PutF(C, $2C, 0.02);
  PutF(C, $30, 0.005);
  PutF(C, $34, 60);
  PutL(C, $38, CrowdStuck);
  PutL(C, $40, 4);
  FillChar(PByte(C)[$44], $B1 - $44, 0);
  PutByte(C, $3C, 1);
end;

{ the units come into the cells in the order of Order }
procedure CrowdPlace(const Order: array of Integer; N: Integer; Size, Cell: Single);
type
  TT_Box = procedure(S, Box: Pointer);
var
  K, X, Y: Integer;
  Child: Pointer;
  Box: array[0..5] of Single;
begin
  TN_P0(NM($8223C4, @TXSpacePartition.FreeSpaceChildren))(CS^.SP);
  TT_Dim(NM($82167C, @TXSpacePartition.SetDimensions))(CS^.SP, Size, Size, Cell, Cell);
  PInteger(SpF($D0))^ := PInteger(SpF($A4))^ - 1;
  PInteger(SpF($D4))^ := PInteger(SpF($A8))^ - 1;
  for X := 0 to PInteger(SpF($A4))^ - 1 do
    for Y := 0 to PInteger(SpF($A8))^ - 1 do
      PByte(SecF(SectorOf(X, Y), $29))^ := 1;       { visible }
  Box[0] := -0.25; Box[1] := -0.1; Box[2] := -0.25;
  Box[3] := 0.25; Box[4] := 0.9; Box[5] := 0.25;
  for K := 0 to N - 1 do
  begin
    Child := TT_Add(NM($822398, @TXSpacePartition.AddSpaceChild))(CS^.SP, CS^.GO[Order[K]]);
    { as 0x7C5F54 and following: own box, contact margin, collision }
    PutByte(Child, $31, 1);
    TT_Box(NM($81FEE4, @TXSpaceChild.SetBox))(Child, @Box);
    PutF(Child, $50, 0.05);
    TT_PB(NM($81FF94, @TXSpaceChild.SetCustomBoxAndRefresh))(Child, 1);
    PutP(Child, $70, CS^.CI[Order[K]]);
    TT_PB(NM($81FDCC, @TXSpaceChild.SetEnabled))(Child, 1);
  end;
  CrowdN := N;
end;

procedure CrowdOrder(K: Integer; X, Z: Single);
var
  T: Pointer;
  V: array[0..2] of Single;
begin
  T := CS^.TP[K];
  TN_P0(NM($7D5AC0, @TXTrackPoint.Sub_007D5AC0))(T);
  SetV(@V, X, 0, Z);
  if NetSide = 0 then
    TT_FnPP(OA($7D5A40))(T, @V)
  else
    TXTrackPoint(T).Sub_007D5A40(PAffineVector(@V)^);
  PutL(T, $44, 0);
  TN_P0(NM($7D223C, @TXTrackPoint.Sub_007D223C))(T);
  TT_PB(NM($7D1AA0, @TXTrackPoint.Sub_007D1AA0))(T, 1);
end;

procedure CrowdClock(Step: Double);
begin
  CrowdNow := CrowdNow + Step;
  PDouble(FA(W^.Prj, $E0, kPRJ))^ := CrowdNow;
  ClockReads := 0;
end;

procedure CrowdInView(Step: Double);
var
  Times: TProgressTimes;
begin
  CrowdClock(Step);
  Times.deltaTime := Step;
  Times.newTime := CrowdNow;
  TN_PP(NM($828264, @TXSpacePartition.Sub_00890850))(CS^.SP, @Times);
end;

procedure CrowdUnitStep(K: Integer);
var
  Times: TProgressTimes;
begin
  Times.deltaTime := CrowdNow - PDouble(GoF(CS^.GO[K], $148))^;
  Times.newTime := CrowdNow;
  TN_PP(NM($7C4CC8, @TXGameObject.Sub_007C4CC8))(CS^.GO[K], @Times);
end;

procedure CrowdBegin(Side: Integer);
begin
  NetSide := Side;
  LogReset;
  StrPoolReset;
  DetourSelect(dgLog or dgTrack or dgCrowd);
  CrowdNow := 100;
  ClockReads := 0;
  NeedCrowd(1);
  PutF(TS^.Clock, $14, 200);
  PutF(TS^.Clock, $18, 200);
  PDouble(FA(W^.Prj, $E0, kPRJ))^ := CrowdNow;
  LogReset;
end;

procedure LogCrowd(Cells: Boolean);
var
  K, J, X, Y: Integer;
  L, S, C: Pointer;
  P: PSingle;
begin
  for K := 0 to CrowdN - 1 do
  begin
    CrowdPos(K, P);
    LogS(#10'u ');
    LogFields(P, 'f0 f8');
    LogFields(CoordsF(PPointer(FA(CS^.GO[K], $4C, kSC))^), 'f0 f8');
    LogFields(CS^.TP[K], 'i44 b48 b1C f10 f18 f20 f28 fE4');
    C := CS^.CI[K];
    LogFields(C, 'i44 f48 f50 f54 f5C f60 f68 f6C f74 f78 f80 i84 f88 b8C b8D iA0 bA4 bA5 bB0');
    for J := 0 to 3 do
      LogI(GoId(GetP(C, $90 + J * 4)));
    LogI(GoId(GetP(C, $A8)));
    LogI(GoId(GetP(C, $AC)));
    LogFields(FA(CS^.GO[K], $54, kSC), 'b0');
    LogFields(GoF(CS^.GO[K], $154), 'i0 i4');
  end;
  if Cells then
  begin
    L := PPointer(SpF($C0))^;
    for K := 0 to ListCount(L) - 1 do
    begin      { the contacts of every unit in their order }
      C := ListItem(L, K);
      LogS(#10'c ');
      LogFields(C, 'i18 i1C i20 i24 b28 i74');
      S := GetP(C, $2C);
      for J := 0 to ListCount(S) - 1 do
        LogI(GoId(GetP(ListItem(S, J), $C)));
    end;
    for Y := 0 to PInteger(SpF($A8))^ - 1 do
      for X := 0 to PInteger(SpF($A4))^ - 1 do
      begin    { the units of every cell in their order }
        S := SectorOf(X, Y);
        if ListCount(S) = 0 then
          Continue;
        LogS(#10's ');
        LogI(X);
        LogI(Y);
        LogI(PInteger(SecF(S, $2C))^);
        for J := 0 to ListCount(S) - 1 do
          LogI(GoId(GetP(ListItem(S, J), $C)));
      end;
  end;
end;

type
  TT_Actors = procedure(S, L: Pointer; EnabledOnly: Boolean; X, Y, R: Single; VisibleOnly: Boolean; Owner: Pointer;
    Race: Integer; Relation: Pointer; Enemy, Friendly, Neutral, NoEnemy, NoFriend, NoNeutral: Boolean);
  TT_Objects = procedure(S, L: Pointer; EnabledOnly: Boolean; X, Y, R: Single; GameObjects: Boolean; Owner: Pointer);
  TT_Rect = procedure(S, L: Pointer; X1, Y1, X2, Y2: Single);
  TT_Circle = procedure(S, L: Pointer; X, Y, R: Single);

{ every player has a friend (itself), an enemy, and one that is neither }
procedure NeedSides;
var
  K: Integer;
begin
  if CS^.Found <> nil then
    Exit;
  CS^.Found := NewList;
  for K := 0 to cPlayers - 1 do
  begin
    PutP(W^.Pl[K], $10, NewList);
    PutP(W^.Pl[K], $14, NewList);
    ListAdd(GetP(W^.Pl[K], $10), W^.Pl[K]);
    ListAdd(GetP(W^.Pl[K], $14), W^.Pl[(K + 1) mod cPlayers]);
  end;
end;

{ the engine's answer to "which objects are here", in the order a script gets it }
procedure CrowdQuery(X, Y, R: Single);
var
  K: Integer;
  B: array[0..7] of Boolean;
  Owner, Relation: Pointer;
begin
  TN_P0(NM($89DE2C, @TPersistentObjectList.Sub_0089DE2C))(CS^.Found);
  for K := 0 to 7 do
    B[K] := Rnd mod 3 = 0;
  Owner := nil;
  if Rnd mod 4 = 0 then
    Owner := W^.Pl[Rnd mod cPlayers];
  Relation := nil;
  if Rnd mod 2 = 0 then
    Relation := W^.Pl[Rnd mod cPlayers];
  K := Rnd mod 6;
  LogS(#10'k ');
  LogI(K);
  LogI(Ord(Relation <> nil));
  LogI(Ord(Owner <> nil));
  case K of
    0: TT_Objects(NM($823A60, @TXSpacePartition.QueryObjects))(CS^.SP, CS^.Found, B[0], X, Y, R, B[1], Owner);
    1: TT_Circle(NM($8231C0, @TXSpacePartition.QueryDecalsCircle))(CS^.SP, CS^.Found, X, Y, R);
    2:
      begin      { not the cells at the border, they ask the terrain for its border }
        X := EnsureRange(X, -5.5, 5.5);
        Y := EnsureRange(Y, -5.5, 5.5);
        TT_Rect(NM($822F50, @TXSpacePartition.QueryDecalsRect))(CS^.SP, CS^.Found, X, Y, EnsureRange(X - R, -5.5, 5.5),
          EnsureRange(Y + R, -5.5, 5.5));
      end;
  else
    TT_Actors(NM($823584, @TXSpacePartition.QueryActors))(CS^.SP, CS^.Found, B[0], X, Y, R, B[1], Owner, -1, Relation,
      B[2], B[3], B[4], B[5], B[6], B[7]);
  end;
  LogS(#10'q ');
  for K := 0 to ListCount(CS^.Found) - 1 do
    LogI(GoId(ListItem(CS^.Found, K)));
end;

procedure R_Crowd(Side: Integer; var I: TInp; var O: TOut);
var
  N, K, J, Steps, Kind, Every: Integer;
  Even: Double;
  Gap: Single;
  Wood, Row: Boolean;
  Order: array[0..cCrowd - 1] of Integer;
  R, Cell: Single;
  P: PSingle;

  function NextStep: Double;
  begin
    if Even > 0 then
      Result := Even
    else
      Result := MoveStep;
  end;

begin
  CrowdBegin(Side);
  N := 2 + Rnd mod 24;
  NeedCrowd(N);
  R := Sqrt(N) * RndF(0.1, 0.6);
  Wood := Rnd mod 3 = 0;           { many things that cannot be pushed: the ways around them }
  Row := Wood and (Rnd and 1 = 0);    { they stand in a row that is in the way }
  Gap := RndF(0.2, 0.5);
  for K := 0 to N - 1 do
  begin
    case Rnd mod 6 of
      0: CrowdUnit(K, Round(RndF(-R, R) * 4) / 4, Round(RndF(-R, R) * 4) / 4, (Rnd mod 8) * Pi / 4);
      1: if K > 0 then     { at the place of another one }
         begin
           CrowdPos(Rnd mod LongWord(K), P);
           CrowdUnit(K, P[0], P[2], 0);
         end
         else
           CrowdUnit(K, 0, 0, 0);
    else
      CrowdUnit(K, RndF(-R, R), RndF(-R, R), RndF(-Pi, Pi));
    end;
    if Row then
      if K mod 3 = 0 then
        CrowdUnit(K, (K div 3 - N / 6) * Gap, 0, 0)
      else
        CrowdUnit(K, RndF(-R, R) / 2, RndF(0.3, 1.5), 0);
    if Rnd mod 8 = 0 then
      PutF(CS^.CI[K], $C, 1 + Rnd mod 8);             { heavier }
    if (Rnd mod 12 = 0) or (Wood and (K mod 3 = 0)) then
      PutByte(CS^.CI[K], 8, 0);                       { cannot be pushed }
    if Rnd mod 12 = 0 then
      PutF(CS^.CI[K], $10, 0.16 * (1 + Rnd mod 6));
    if Rnd mod 12 = 0 then
      PutByte(CS^.CI[K], $3C, 0);
    Order[K] := K;
  end;
  for K := N - 1 downto 1 do
  begin
    J := Rnd mod LongWord(K + 1);
    Steps := Order[K];
    Order[K] := Order[J];
    Order[J] := Steps;
  end;
  Cell := 1 + Rnd and 1;
  CrowdPlace(Order, N, 16, Cell);
  LogCrowd(True);
  for K := 0 to N - 1 do
    if Row and (K mod 3 <> 0) then
    begin
      CrowdPos(K, P);
      CrowdOrder(K, P[0], -2);
    end
    else if (Rnd mod 4 <> 0) and not (Wood and (K mod 3 = 0)) then
      CrowdOrder(K, RndF(-R - 2, R + 2), RndF(-R - 2, R + 2));
  Kind := Rnd mod 3;
  Steps := 4 + Rnd mod 60;
  Every := 1;
  Even := 0;
  if Rnd and 1 = 0 then
  begin                            { a longer time with the frames of a game }
    Steps := Steps * 5;
    Every := 4;
    Even := 0.016 * (1 + Rnd and 1);
  end;
  for J := 1 to Steps do
  begin
    if (Kind = 0) or ((Kind = 1) and (Rnd and 1 = 0)) then
      CrowdInView(NextStep)
    else
    begin
      CrowdClock(NextStep);
      for K := N - 1 downto 0 do
        if Rnd mod 4 = 0 then
          CrowdUnitStep(Order[K]);
    end;
    if Rnd mod LongWord(6 * Every) = 0 then
      CrowdOrder(Rnd mod LongWord(N), RndF(-R - 2, R + 2), RndF(-R - 2, R + 2));
    if J mod Every = 0 then
      LogCrowd(J mod 8 = 0);
  end;
  LogCrowd(True);
  NeedSides;
  for K := 0 to N - 1 do
  begin
    PPointer(GoF(CS^.GO[K], $A8))^ := W^.Pl[K mod cPlayers];
    PByte(FA(CS^.GO[K], $64, kSC))^ := Ord(Rnd mod 8 <> 0);       { visible }
  end;
  for K := 1 to 12 do
    CrowdQuery(RndF(-R - 1, R + 1), RndF(-R - 1, R + 1), RndF(0, 1.5) * R);
  for K := 0 to N - 1 do
  begin
    PPointer(GoF(CS^.GO[K], $A8))^ := nil;
    PByte(FA(CS^.GO[K], $64, kSC))^ := 0;
  end;
  O.Text := LogText;
end;

{ a unit whose way around another one became NaN: the original takes the NaN as its new position (0x7D0A76, the unit is
  lost), the port steps on in its direction }
function CrowdKnown(const I: TInp; const O0, O1: TOut): Boolean;
var
  K: Integer;
begin
  K := 1;
  while (K <= Length(O0.Text)) and (K <= Length(O1.Text)) and (O0.Text[K] = O1.Text[K]) do
    Inc(K);
  Result := Copy(O0.Text, K, 3) = 'NaN';
end;

{ ---- the option -crowd: how far two runs of the same crowd come apart, on one side alone ---- }

const
  cMarks = 4;
  cMarkAt: array[0..cMarks - 1] of Double = (5, 10, 30, 90);

type
  TCrowdPlaces = array[0..cMarks - 1, 0..cCrowd - 1, 0..1] of Single;
  TCrowdMove = record
    At: Double;
    Who: Integer;
    X, Z: Single;
  end;

var
  Moves: array of TCrowdMove;
  MoveCount: Integer;

procedure NoteMove(At: Double; Who: Integer; X, Z: Single);
begin
  if MoveCount = Length(Moves) then
    SetLength(Moves, 2 * MoveCount + 1024);
  Moves[MoveCount].At := At;
  Moves[MoveCount].Who := Who;
  Moves[MoveCount].X := X;
  Moves[MoveCount].Z := Z;
  Inc(MoveCount);
end;

{ Scene 0: one block of units marches 20 away. 1: two blocks change places, head on. 2: two blocks march to the same
  places. 3: all gather in the middle. 4: two lines fight: every second a unit without an enemy near goes to the
  nearest one; the orders are found in the first run and given at the same time to the same unit in the others.
  In a fight one unit of 50 falls every second and comes back at its first place.
  5: the same fight, but every run finds its orders itself.
  6: as 1, with trees between the blocks (radius 0.2, cannot be pushed). 7: as 4, with the trees.
  Way: 0 all in view; 1 every unit once in OutStep seconds. Late: the orders found come so much later. Lose: one order
  of so many is lost. }
procedure CrowdRun(Scene, Units, Way, Mix: Integer; Step, OutStep, Shift: Double; ASeed: LongWord; Find: Boolean;
  Late: Double; Lose: Integer;
  out Places: TCrowdPlaces);
var
  Order: array[0..cCrowd - 1] of Integer;
  Goal, Start: array[0..cCrowd - 1, 0..1] of Single;
  N, Half, Side, K, J, T, Mark, Next, Turn, Best, Dead: Integer;
  X, Z, D, Dist: Single;
  Now, Due, LastFind: Double;
  P, Q: PSingle;
begin
  NeedCrowd(Units);
  Seed := ASeed;
  N := Units;
  Half := N div 2;
  Side := Ceil(Sqrt(Half));
  for K := 0 to N - 1 do
  begin
    J := K mod Half;
    X := (J mod Side - Side / 2) * 0.5 + RndF(-0.05, 0.05);
    Z := (J div Side) * 0.5 + 3 + RndF(-0.05, 0.05);
    if K >= Half then
      Z := -Z;
    Goal[K, 0] := X;
    case Scene of
      0: Goal[K, 1] := Z + 20;
      1, 6: Goal[K, 1] := -Z;
      2: Goal[K, 1] := Abs(Z) - 3 - Side / 4;
    else
      begin
        Goal[K, 0] := X / 2;
        Goal[K, 1] := Z / 4;
      end;
    end;
    if (Scene = 0) and (K >= Half) then
      Goal[K, 1] := Z - 20;
    Start[K, 0] := X;
    Start[K, 1] := Z;
    if K = 0 then
      X := X + Shift;
    { a unit goes along the direction opposite to its up vector: it looks at its goal }
    CrowdUnit(K, X, Z, ArcTan2(Z - Goal[K, 1], X - Goal[K, 0]));
    Order[K] := K;
  end;
  if Scene in [6, 7] then
  begin      { every tenth object is a tree }
    NeedCrowd(N + N div 10);
    for K := N to N + N div 10 - 1 do
    begin
      CrowdUnit(K, RndF(-Side / 4, Side / 4), RndF(-2.4, 2.4), 0);
      PutByte(CS^.CI[K], 8, 0);
      PutF(CS^.CI[K], $10, 0.2);
      Order[K] := K;
    end;
    N := N + N div 10;
  end;
  if Mix <> 0 then
  begin
    Seed := LongWord(Mix) * 2654435761 or 1;
    for K := N - 1 downto 1 do
    begin
      J := Rnd mod LongWord(K + 1);
      T := Order[K];
      Order[K] := Order[J];
      Order[J] := T;
    end;
  end;
  CrowdPlace(Order, N, 128, 2);
  if Find then
    MoveCount := 0;
  if not (Scene in [4, 5, 7]) then
    for K := 0 to Units - 1 do
      CrowdOrder(K, Goal[K, 0], Goal[K, 1]);
  Now := 0;
  LastFind := -1;
  Dead := 0;
  Mark := 0;
  Next := 0;
  Turn := N - 1;
  Due := 0;
  while Mark < cMarks do
  begin
    if Scene in [4, 5, 7] then
    begin
      while Dead < Trunc(Now * Units / 50) do
      begin      { every second one unit of 50 falls and a new one comes at its first place, in all runs the same }
        K := LongWord(Dead) * 2654435761 mod LongWord(Units);
        Inc(Dead);
        CrowdPos(K, P);
        P[0] := Start[K, 0];
        P[2] := Start[K, 1];
        CrowdOrder(K, P[0], P[2]);
        PutByte(CS^.TP[K], $1C, 0);
        FillChar(PByte(CS^.CI[K])[$44], $B1 - $44, 0);
        PByte(FA(CS^.GO[K], $54, kSC))^ := $17;      { as moved by another unit: told to the cells in its next step }
      end;
      if Find then
      begin
        for K := 0 to Units - 1 do
          { every unit once in a second, not all together }
          if Trunc(Now + K / Units) <> Trunc(LastFind + K / Units) then
          begin
            CrowdPos(K, P);
            Best := -1;
            Dist := 1E10;
            for J := 0 to Units - 1 do
              if (J < Half) <> (K < Half) then
              begin
                CrowdPos(J, Q);
                D := Sqr(P[0] - Q[0]) + Sqr(P[2] - Q[2]);
                if D < Dist then
                begin
                  Dist := D;
                  Best := J;
                end;
              end;
            Dist := Sqrt(Dist);
            if Dist > 0.8 then
            begin
              CrowdPos(Best, Q);
              D := (Dist - 0.6) / Dist;
              NoteMove(Now, K, P[0] + (Q[0] - P[0]) * D, P[2] + (Q[2] - P[2]) * D);
            end;
          end;
        LastFind := Now;
      end;
      while (Next < MoveCount) and (Moves[Next].At + Late <= Now + 1E-9) do
      begin
        if (Lose = 0) or (LongWord(Next) * 2654435761 mod LongWord(Lose) <> 0) then
          CrowdOrder(Moves[Next].Who, Moves[Next].X, Moves[Next].Z);
        Inc(Next);
      end;
    end;
    if Way = 0 then
      CrowdInView(Step)
    else
    begin
      CrowdClock(Step);
      Due := Due + N * Step / OutStep;
      while Due >= 1 do
      begin
        CrowdUnitStep(Order[Turn]);
        Dec(Turn);
        if Turn < 0 then
          Turn := N - 1;
        Due := Due - 1;
      end;
    end;
    LogReset;
    Now := Now + Step;
    while (Mark < cMarks) and (Now >= cMarkAt[Mark] - 1E-9) do
    begin
      for K := 0 to N - 1 do
      begin
        CrowdPos(K, P);
        Places[Mark, K, 0] := P[0];
        Places[Mark, K, 1] := P[2];
      end;
      Inc(Mark);
    end;
  end;
end;

procedure CrowdMeasure(Side, Units, Seeds: Integer);
const
  cScenes: array[0..7] of string = ('march, 2 blocks apart', 'head on, change places', 'both to the same places',
    'all to the middle', 'fight, orders of the first run', 'fight, own orders', 'head on, trees between',
    'fight around trees, orders of the first run');
  cRuns = 10;
  cNames: array[0..cRuns - 1] of string = ('the same again', 'one unit moved by 0.00001', 'other order of the list',
    'steps of 31 ms', 'steps of 62 ms', 'out of view, 0.2 s', 'out of view, 0.4 s', 'out of view, 0.6 s', 'orders 0.3 s late', 'one order of 50 lost');
var
  Base, Other: TCrowdPlaces;
  Scene, R, M, K, S, C1, C2, C4, I, J, Runs: Integer;
  T, Big: Double;
  Sum: array[0..cRuns - 1, 0..cMarks - 1] of array of Double;

  procedure Sort(var A: array of Double; L, H: Integer);
  var
    X, Y: Integer;
    V: Double;
  begin
    X := L;
    Y := H;
    V := A[(L + H) div 2];
    repeat
      while A[X] < V do Inc(X);
      while A[Y] > V do Dec(Y);
      if X <= Y then
      begin
        T := A[X];
        A[X] := A[Y];
        A[Y] := T;
        Inc(X);
        Dec(Y);
      end;
    until X > Y;
    if L < Y then Sort(A, L, Y);
    if X < H then Sort(A, X, H);
  end;

begin
  CrowdBegin(Side);
  WriteLn('side ', Side, ', ', Units, ' units, ', Seeds, ' crowds, ', 30 / CrowdPace:0:2, ' units a second; distances of the same unit in world units');
  for Scene := CrowdFrom to 7 do
  begin
    Runs := cRuns;
    if not (Scene in [4, 7]) then
      Runs := 8;
    for R := 0 to Runs - 1 do
      for M := 0 to cMarks - 1 do
        Sum[R, M] := nil;
    for S := 1 to Seeds do
    begin
      CrowdRun(Scene, Units, 0, 0, 0.016, 0, 0, S * 7919, True, 0, 0, Base);
      for R := 0 to Runs - 1 do
      begin
        case R of
          0: CrowdRun(Scene, Units, 0, 0, 0.016, 0, 0, S * 7919, Scene = 5, 0, 0, Other);
          1: CrowdRun(Scene, Units, 0, 0, 0.016, 0, 0.00001, S * 7919, Scene = 5, 0, 0, Other);
          2: CrowdRun(Scene, Units, 0, S, 0.016, 0, 0, S * 7919, Scene = 5, 0, 0, Other);
          3: CrowdRun(Scene, Units, 0, 0, 0.031, 0, 0, S * 7919, Scene = 5, 0, 0, Other);
          4: CrowdRun(Scene, Units, 0, 0, 0.062, 0, 0, S * 7919, Scene = 5, 0, 0, Other);
          8: CrowdRun(Scene, Units, 0, 0, 0.016, 0, 0, S * 7919, False, 0.3, 0, Other);
          9: CrowdRun(Scene, Units, 0, 0, 0.016, 0, 0, S * 7919, False, 0, 50, Other);
        else
          CrowdRun(Scene, Units, 1, 0, 0.016, 0.2 * (R - 4), 0, S * 7919, Scene = 5, 0, 0, Other);
        end;
        for M := 0 to cMarks - 1 do
        begin
          I := Length(Sum[R, M]);
          SetLength(Sum[R, M], I + Units);
          for K := 0 to Units - 1 do
          begin
            T := Sqrt(Sqr(Base[M, K, 0] - Other[M, K, 0]) + Sqr(Base[M, K, 1] - Other[M, K, 1]));
            if IsNan(T) then
              T := 1000;      { counted below as lost }
            Sum[R, M][I + K] := T;
          end;
        end;
      end;
    end;
    WriteLn(cScenes[Scene]);
    for R := 0 to Runs - 1 do
      for M := 0 to cMarks - 1 do
      begin
        C1 := 0; C2 := 0; C4 := 0; J := 0;
        Big := 0;
        for K := 0 to High(Sum[R, M]) do
          if Sum[R, M][K] >= 1000 then
            Inc(J)
          else
          begin
            if Sum[R, M][K] > 1 then Inc(C1);
            if Sum[R, M][K] > 2 then Inc(C2);
            if Sum[R, M][K] > 4 then Inc(C4);
            if Sum[R, M][K] > Big then Big := Sum[R, M][K];
          end;
        I := Length(Sum[R, M]);
        Sort(Sum[R, M], 0, I - 1);
        WriteLn(Format('  %-26s %3.0f s  median %6.3f  90%% %6.3f  >1 %5.1f%%  >2 %5.1f%%  >4 %5.2f%%  max %5.2f  NaN %d',
          [cNames[R], cMarkAt[M], Sum[R, M][I div 2], Sum[R, M][I * 9 div 10], C1 * 100 / I, C2 * 100 / I,
          C4 * 100 / I, Big, J]));
      end;
    Flush(Output);
  end;
end;

{ do two units touch: the sixteen tests of the tables 0x8FA6B4 .. 0x8FA6F3 }
procedure R_Contacts(Side: Integer; var I: TInp; var O: TOut);
type
  TT_Begin = function(A, B: Pointer): Boolean;
  TT_Keep = function(A, B: Pointer; Margin: Single): Boolean;
const
  cOrder: array[0..1] of Integer = (0, 1);
var
  K, N: Integer;
  Child: array[0..1] of Pointer;
  B: array[0..5] of Single;
  P: PSingle;
  F: Pointer;
  Axis: PByte;
  Exact: Boolean;

  function Draw(Size: Single): Single;
  begin
    if Exact then
      Result := (Integer(Rnd mod 17) - 8) * 0.125 * Size      { touching shapes, sums without rounding }
    else
      Result := RndF(-Size, Size);
    if not CalmPos and (Rnd mod 60 = 0) then
      Result := BitsS($7FC00000);
  end;

begin
  CrowdBegin(Side);
  NeedCrowd(2);
  if Side = 0 then
    Axis := PByte(CS^.SP) + $14D
  else
    Axis := @TXSpacePartition(CS^.SP).FColumnAxis;
  Axis[0] := 0;
  Axis[1] := 2;
  for K := 0 to 1 do
    CrowdUnit(K, 1 + K, 1, 0);
  CrowdPlace(cOrder, 2, 16, 4);
  Exact := Rnd and 1 = 0;
  for K := 0 to 1 do
  begin
    Child[K] := ListItem(PPointer(SpF($C0))^, K);
    CrowdPos(K, P);
    SetV(P, Draw(1.5), Draw(1.5), Draw(1.5));
    PByte(FA(CS^.GO[K], $54, kSC))^ := 7;
    for N := 0 to 2 do
    begin
      B[N] := Draw(1);
      B[N + 3] := B[N] + Abs(Draw(1));
    end;
    Move(B, (PByte(Child[K]) + $34)^, SizeOf(B));
    PutF(Child[K], $4C, Abs(Draw(1)));
  end;
  Axis[0] := Rnd mod 3;
  Axis[1] := Rnd mod 3;
  B[0] := Draw(0.5);
  for K := 0 to 15 do
  begin
    if Side = 0 then
      F := PPointer(PByte(OA($8FA6B4)) + K * 4)^
    else
      F := SpaceContactTest(K div 4, K div 2 mod 2, K mod 2);
    if K < 8 then
      LogI(Ord(TT_Begin(F)(Child[0], Child[1])))
    else
      LogI(Ord(TT_Keep(F)(Child[0], Child[1], B[0])));
  end;
  Axis[0] := 0;
  Axis[1] := 2;
  O.Text := LogText;
end;

procedure RegisterCrowd;
begin
  CheckLayout(OSize('TXSpaceChild'), 'TXSpaceChild', [@TXSpaceChild(nil).FSceneObject, @TXSpaceChild(nil).FContacts,
    @TXSpaceChild(nil).FBoundingData, @TXSpaceChild(nil).FField0167, @TXSpaceChild(nil).FField0168,
    @TXSpaceChild(nil).FField0170, @TXSpaceChild(nil).FFlags], [$C, $2C, $31, $50, $70, $74, $7C]);
  CheckLayout(OSize('TXCollisionMeshProperty'), 'TXCollisionMeshProperty', [@TXCollisionMeshProperty(nil).FEnabled],
    [8]);
  CheckDelta('TXGameObject', kGO, [@TXGameObject(nil).FField0378, @TXGameObject(nil).FOwnerPlayer], [$154, $A8]);
  CheckDelta('TOSWBaseSceneObject', kSC, [@TOSWBaseSceneObject(nil).FTagObject], [$98]);
  Both(dgCrowd, $569BAC, @TXLODProxyActor.Sub_00569BAC, @HkActorBox);
  Both(dgCrowd, $568FE4, @TXLODProxyActor.Sub_00890850, @HkActorStep);
  Both(dgCrowd, $568FF8, @TXLODProxyActor.Sub_00568FF8, @HkActorStep);
  Add('Units in contact', $82C86C, 0, 0, 1, False, GenNone, R_Crowd);
  Tests[High(Tests)].Share := 8;
  Tests[High(Tests)].Known := CrowdKnown;
  Add('XSpacePartition: do two units touch', $81EF34, 0, 0, 1, False, GenNone, R_Contacts);
end;
