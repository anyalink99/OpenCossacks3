{ ---- places in a formation: XGameObjectsGrid (part of OC3Diff.lpr) ----
  A group of up to 140 units gets its grid from the constructor of each side. Then orders run in any sequence:
  another formation or width, units that die or join, sorting by the place on the map, mirroring, closing gaps.
  After each one the unit of every cell is compared, and the cell every unit remembers (its Tag). }

const
  cGridUnits = 140;

type
  TT_Build = procedure(S: Pointer; Kind: Byte; Width: Integer);
  TT_Orient = procedure(S: Pointer; A, B, C, D: Single);
  TT_Near = function(S: Pointer; Row, Col: Integer; RowNearest, ColNearest: Boolean): Pointer;
  TT_At = function(S: Pointer; Row, Col: Integer): Pointer;

  PGridSide = ^TGridSide;
  TGridSide = record
    Units: array[0..cGridUnits - 1] of Pointer;
    Props: array[0..5] of Pointer;
    Group, Grid, List: Pointer;
  end;

var
  Grids: array[0..1] of TGridSide;

function GS: PGridSide; inline;
begin
  Result := @Grids[NetSide];
end;

procedure HkAbsPos(Self: Pointer; R: PVector);
begin
  R^ := PVector(CoordsF(PPointer(FA(Self, $44, kSC))^))^;
end;

procedure NeedGrid;
const
  Priorities: array[0..5] of Integer = (0, 10, 100, 500, 501, 0);
var
  K: Integer;
  G, M: Pointer;
begin
  NeedWorld;
  if GS^.Group <> nil then
    Exit;
  for K := 0 to 5 do
  begin
    GS^.Props[K] := RawNew('TXProperties', TXProperties);
    if K = 5 then
      Continue;               { a unit without the main property }
    M := RawNew('TXMainProperty', TXMainProperty);
    PutByte(M, 8, 1);
    PutL(M, $20, Priorities[K]);
    PutP(GS^.Props[K], 8, M);
  end;
  for K := 0 to cGridUnits - 1 do
  begin
    G := RawNew('TXGameObject', TXGameObject);
    GS^.Units[K] := G;
    PLongWord(GoF(G, $174))^ := K + 1;
    PPointer(FA(G, $44, kSC))^ := NewCoords(2);
  end;
  if NetSide = 0 then
    PutP(W^.Players, $34, W^.Prj)
  else
    TXPlayers(W^.Players).FProject := TComponent(W^.Prj);
  GS^.Group := W^.Gr[2, 2];        { the units of the world do not use it }
  GS^.List := PPointer(GrF(GS^.Group, $10))^;
end;

function UnitTag(G: Pointer): Integer;
begin
  if NetSide = 0 then
    Result := GetL(G, $C)
  else
    Result := TComponent(G).Tag;
end;

function GridL(Ofs: Integer): PInteger;
begin
  Result := FA(GS^.Grid, Ofs, kGrid);
end;

function CellAt(Row, Col: Integer): Pointer;
begin
  Result := PPointer(PByte(PPointer(PByte(GetP(GS^.Grid, 4)) + Row * 4)^) + Col * 4)^;
end;

procedure LogGrid;
var
  R, C, K: Integer;
begin
  LogF(GS^.Grid, kGrid, 'b8 b9 iC i10 i14 i18 b1C b1D i30 i34 b38 b39 b3A i3C i40 i44 i48 i4C i50 i54 i58 b60');
  LogI(ListCount(PPointer(GridL($5C))^));
  LogI(DynLen(GetP(GS^.Grid, 4)));
  if GetP(GS^.Grid, 4) <> nil then
    for R := 0 to DynLen(GetP(GS^.Grid, 4)) - 1 do
    begin
      LogS(#10'row ');
      for C := 0 to DynLen(PPointer(PByte(GetP(GS^.Grid, 4)) + R * 4)^) - 1 do
        LogI(GoId(CellAt(R, C)));
    end;
  LogS(#10'tags ');
  for K := 0 to ListCount(GS^.List) - 1 do
    LogX(UnitTag(ListItem(GS^.List, K)));
end;

{ the routines that push the units of a wedge or of a chessboard together write in front of or behind the cells when
  there are more units in a line than every other cell holds, in the original as well: such a state is left out }
function GridTooFull: Boolean;
var
  R, C, N, Parity, A, H, LastRow, LastCol, Mid: Integer;
begin
  Result := False;
  if GetByte(GS^.Grid, $1D) <> 3 then
    Exit;
  H := GridL($18)^;
  LastRow := GridL($44)^;
  LastCol := GridL($40)^;
  Parity := 0;
  for C := 0 to LastCol do
  begin
    N := 0;
    for R := 0 to LastRow do
      Inc(N, Ord(CellAt(R, C) <> nil));
    if N = (H + 1) div 2 then
    begin
      Parity := C mod 2;
      Break;
    end;
  end;
  for C := 0 to LastCol do
  begin
    N := 0;
    for R := 0 to LastRow do
      Inc(N, Ord(CellAt(R, C) <> nil));
    if C mod 2 = 0 then
      A := Parity
    else
      A := 1 - Parity;
    if (N > 0) and ((N - 1) * 2 + A >= H) then
      Exit(True);
  end;
  Mid := LastCol div 2;
  for R := 0 to LastRow do
  begin
    N := 0;
    for C := 0 to Mid do
      Inc(N, Ord(CellAt(R, C) <> nil));
    A := Mid;
    if (A mod 2 + R) mod 2 <> 0 then
      Dec(A);
    if (N > 0) and (A - (N - 1) * 2 < 0) then
      Exit(True);
    { the middle column can get a unit of the left half before the right half is counted }
    for C := Mid + 1 to LastCol do
      Inc(N, Ord(CellAt(R, C) <> nil));
    A := Mid;
    if (A mod 2 + R) mod 2 <> 0 then
      Inc(A);
    if (N > 0) and (A + (N - 1) * 2 > LastCol) then
      Exit(True);
  end;
end;

{ 0x7C16DC reads the row behind the last one for a wedge whose border cell in the last row is empty }
function GridWedgeEdge: Boolean;
var
  C, R: Integer;
begin
  Result := False;
  if GetByte(GS^.Grid, $1D) = 1 then
    for C := 0 to GridL($14)^ - 1 do
    begin
      R := Abs(GridL($14)^ div 2 - C);
      if (R = GridL($18)^ - 1) and (CellAt(R, C) = nil) then
        Exit(True);
    end;
end;

{ 0x7C1290 looks one cell too far when the rest of the row or column is empty }
function GridNearEdge(R, C: Integer): Boolean;
var
  K: Integer;
  Col, Row: Boolean;
begin
  R := EnsureRange(R, 0, GridL($18)^ - 1);
  C := EnsureRange(C, 0, GridL($14)^ - 1);
  Col := True;
  Row := True;
  for K := R to GridL($18)^ - 1 do
    if CellAt(K, C) <> nil then
      Col := False;
  for K := C to GridL($14)^ - 1 do
    if CellAt(R, K) <> nil then
      Row := False;
  Result := Col or Row;
end;

procedure R_Grid(Side: Integer; var I: TInp; var O: TOut);
const
  Defrag: array[0..5] of Byte = (1, 2, 4, 8, 5, 10);
var
  K, J, N, Turn, Op: Integer;
  G, S: Pointer;
  Used: array[0..cGridUnits - 1] of Boolean;
  X, Y, X1, Y1: Single;
  ByRow, ByCol: Boolean;

  function Total: Integer;
  begin
    Result := ListCount(GS^.List);
  end;

  procedure Join;
  var
    M: Integer;
  begin
    M := Rnd mod cGridUnits;
    while Used[M] do
      M := (M + 1) mod cGridUnits;
    Used[M] := True;
    ListAdd(GS^.List, GS^.Units[M]);
  end;

  procedure Leave;
  var
    M: Integer;
    U: Pointer;
  begin
    M := Rnd mod LongWord(Total);
    U := ListItem(GS^.List, M);
    LogI(GoId(U));
    Used[GoId(U) - 1] := False;
    TN_PP(NM($7C1608, @TXGameObjectsGrid.Sub_007C1608))(G, U);
    TN_PI(NM($89DE54, @TPersistentObjectList.Sub_0089DE54))(GS^.List, M);
  end;

begin
  NetSide := Side;
  LogReset;
  StrPoolReset;
  DetourSelect(dgLog or dgGrid);
  NeedGrid;
  { no replay, no match: else 0x732D8C may leave the grid to the host (the tests of the record manager set it) }
  PutByte(W^.Rec, $F1, 0);
  FillChar(Used, SizeOf(Used), 0);
  case Rnd mod 4 of
    0: N := 1 + Rnd mod 8;
    1: N := 36;
    2: N := 1 + Rnd mod 120;
  else
    N := 1 + Rnd mod 40;
  end;
  TN_P0(NM($89DE2C, @TPersistentObjectList.Sub_0089DE2C))(GS^.List);
  for K := 0 to cGridUnits - 1 do
  begin
    PPointer(GoF(GS^.Units[K], $C8))^ := GS^.Props[0];
    if Rnd mod 8 = 0 then
      PPointer(GoF(GS^.Units[K], $C8))^ := GS^.Props[Rnd mod 6];
    X := RndF(-8, 8);
    Y := RndF(-8, 8);
    if Rnd mod 3 = 0 then
    begin      { in rows: units at the same distance }
      X := (K mod 12) * 0.6;
      Y := (K div 12) * 0.6;
    end;
    SetV(CoordsF(PPointer(FA(GS^.Units[K], $44, kSC))^), X, 0, Y);
    if NetSide = 0 then
      PutL(GS^.Units[K], $C, 0)
    else
      TComponent(GS^.Units[K]).Tag := 0;
  end;
  for K := 1 to N do
    Join;
  if NetSide = 0 then
    G := OCreate('TXGameObjectsGrid', $7C0448)
  else
    G := TXGameObjectsGrid.Create;
  GS^.Grid := G;
  PutP(G, $20, GS^.Group);
  PPointer(GrF(GS^.Group, $14))^ := G;
  PutByte(G, $1C, Rnd mod 4);
  PutL(G, $10, 1 + Rnd mod LongWord(Max(1, Min(N + 2, 2 + Rnd mod 24))));
  TN_P0(NM($7C0540, @TXGameObjectsGrid.Sub_007C0540))(G);
  if GetP(G, 4) = nil then
  begin
    WriteLn('XGameObjectsGrid: the grid was not built, nothing is compared');
    Halt(2);
  end;
  LogGrid;
  for Turn := 1 to 1 + Rnd mod 14 do
  begin
    Op := Rnd mod 24;
    LogS(#10'op ');
    LogI(Op);
    if (GridL($18)^ <= 0) or (GridL($14)^ <= 0) then
      Op := 1;
    case Op of
      0: TN_P0(NM($7C0540, @TXGameObjectsGrid.Sub_007C0540))(G);
      1: TT_Build(NM($7C0850, @TXGameObjectsGrid.Sub_007C0850))(G, Rnd mod 4, 1 + Rnd mod 30);
      2, 3:
        begin
          X := RndF(-1, 1);
          Y := RndF(-1, 1);
          case Rnd mod 5 of
            0: X := 0;
            1: Y := 0;
            2: if Rnd mod 4 = 0 then
               begin
                 X := 0;
                 Y := 0;
               end;
          end;
          X1 := RndF(-10, 10);
          Y1 := RndF(-10, 10);
          TT_Orient(NM($7C0FF8, @TXGameObjectsGrid.Sub_007C0FF8))(G, X1, Y1, X, Y);
          { as the group does after it (0x7C0FF8 leaves these): the borders of the new cells }
          GridL($3C)^ := 0;
          GridL($48)^ := 0;
          GridL($40)^ := GridL($14)^ - 1;
          GridL($44)^ := GridL($18)^ - 1;
        end;
      4, 5, 6:
        if Total > 1 then
        begin
          for K := 0 to Rnd mod 4 do
            if Total > 1 then
              Leave;
          if Rnd mod 3 = 0 then
            TN_P0(NM($7C0540, @TXGameObjectsGrid.Sub_007C0540))(G);
        end;
      7:
        if Total < cGridUnits - 8 then
        begin
          for K := 0 to Rnd mod 4 do
            Join;
          TN_P0(NM($7C0540, @TXGameObjectsGrid.Sub_007C0540))(G);
        end;
      8:
        if not GridWedgeEdge then
          LogI(Ord(TN_B0(NM($7C16DC, @TXGameObjectsGrid.Sub_007C16DC))(G)));
      9:
        LogI(Ord(TN_B0(NM($7C17B4, @TXGameObjectsGrid.Sub_007C17B4))(G)));
      10:
        if not GridTooFull then
          TN_P0(NM($7C1998, @TXGameObjectsGrid.Sub_007C1998))(G);
      11:
        if not GridTooFull then
          TN_P0(NM($7C1BD8, @TXGameObjectsGrid.Sub_007C1BD8))(G);
      12: TN_P0(NM($7C1EDC, @TXGameObjectsGrid.Sub_007C1EDC))(G);
      13:
        if GetByte(G, $1D) <> 3 then
          TN_P0(NM($7C1F90, @TXGameObjectsGrid.Sub_007C1F90))(G);
      14:
        begin
          LogI(TN_I0(NM($7C2DBC, @TXGameObjectsGrid.Sub_007C2DBC))(G));
          LogI(TN_I0(NM($7C2EBC, @TXGameObjectsGrid.Sub_007C2EBC))(G));
        end;
      15:
        begin
          LogI(TN_I0(NM($7C2FBC, @TXGameObjectsGrid.Sub_007C2FBC))(G));
          LogI(TN_I0(NM($7C2FE0, @TXGameObjectsGrid.Sub_007C2FE0))(G));
        end;
      16, 17:
        begin      { gaps are closed at the next update }
          PByte(GridL($3A))^ := Defrag[Rnd mod 6];
          TN_P0(NM($7C0540, @TXGameObjectsGrid.Sub_007C0540))(G);
        end;
      18:
        for K := 0 to Total - 1 do
        begin
          S := ListItem(GS^.List, K);
          J := Rnd mod 12;
          LogI(Ord(TN_BPI(NM($7C2050, @TXGameObjectsGrid.Sub_007C2050))(G, S, J)));
          LogI(Ord(TN_BPI(NM($7C20F0, @TXGameObjectsGrid.Sub_007C20F0))(G, S, J)));
          if NetSide = 0 then
            LogX(LongWord(TT_IPtr(OA($7C2190))(G, S)))
          else
            LogX(LongWord(TXGameObjectsGrid(G).Sub_007C2190(TXGameObject(S))));
        end;
      19:
        for K := 1 to 10 do
        begin
          J := Integer(Rnd mod 14) - 2;
          N := Integer(Rnd mod 14) - 2;
          LogI(GoId(TT_At(NM($7C126C, @TXGameObjectsGrid.Sub_007C126C))(G, J, N)));
          if not GridNearEdge(J, N) then
          begin
            { the candidates of the row and of the column are locals that the original does not set when it was not
              asked for them or found none (the port has nil there): nil here }
            S := NM($7C1290, @TXGameObjectsGrid.Sub_007C1290);
            ByRow := Rnd and 1 = 0;
            ByCol := Rnd and 1 = 0;
            StackFill(0);
            S := TT_Near(S)(G, J, N, ByRow, ByCol);
            LogI(GoId(S));
          end;
        end;
      20:
        begin      { another formation and width by the properties }
          TN_PI(NM($7C2544, @TXGameObjectsGrid.Sub_007C2544))(G, Integer(Rnd mod 30) - 1);
          TT_PB(NM($7C255C, @TXGameObjectsGrid.Sub_007C255C))(G, Rnd mod 4);
          TT_PB(NM($7C2834, @TXGameObjectsGrid.Sub_007C2834))(G, Rnd and 1);
          LogI(Ord(TN_B0(NM($7C256C, @TXGameObjectsGrid.Sub_007C256C))(G)));
          TN_P0(NM($7C0540, @TXGameObjectsGrid.Sub_007C0540))(G);
        end;
      21: LogI(TT_IP(NM($7C2238, @TXGameObjectsGrid.Sub_007C2238))(G, Rnd mod 30));
      22:
        begin
          S := NetStream;
          TN_PP(NM($7C2708, @TXGameObjectsGrid.Sub_007C2708))(G, S);
        end;
      23:
        begin      { a new empty grid, filled by the next update }
          TT_PII(NM($7C1578, @TXGameObjectsGrid.Sub_007C1578))(G, 1 + Rnd mod 8, 1 + Rnd mod 20);
          LogGrid;
          TT_Build(NM($7C0850, @TXGameObjectsGrid.Sub_007C0850))(G, Rnd mod 4, 1 + Rnd mod 30);
        end;
    end;
    LogGrid;
  end;
  TT_Free(NM($7C04BC, @TXGameObjectsGrid.Destroy))(G, 1);
  O.Text := LogText;
end;

{ ---- the option -places: how much the places of a move order depend on where the units stand ----
  As WriteMove of the scripts does it for a selection: the grid of the group is sorted by the place of the units
  (0x7C0FF8), then every cell is a place on the map. Two copies that would each do this for themselves are compared.
  The distance between two places is 4 times the radius of a unit, 0.75 for infantry. }
procedure GridMeasure(Side, Runs: Integer);
const
  cGap = 0.75;
  cCases = 8;
  cMoved: array[0..cCases - 1] of Double = (0, 0, 0.00001, 0.01, 0.05, 0.1, 0.25, 0.5);
  cSizes: array[0..2] of Integer = (16, 36, 120);
  cStands: array[0..2] of string = ('in rows, 0.05 off', 'in rows, exactly, order along the rows', 'a loose crowd');
var
  Pos: array[0..cGridUnits - 1, 0..1] of Single;
  First, Second: array[0..cGridUnits - 1, 0..1] of Integer;
  N, Z, Stand, Run, K, C, Cols, Rows, Lx, Ly, Other, Total: Integer;
  Angle, A, D, Sum, Big, X, Y: Double;
  Far1, Far2, Far4: Integer;
  G: Pointer;
  Mix: array[0..cGridUnits - 1] of Integer;

  procedure Places(Moved: Double; Mixed: Boolean; Res: PLongInt);
  var
    I, J, R, U: Integer;
  begin
    TN_P0(NM($89DE2C, @TPersistentObjectList.Sub_0089DE2C))(GS^.List);
    for I := 0 to N - 1 do
    begin
      U := I;
      if Mixed then
        U := Mix[I];
      ListAdd(GS^.List, GS^.Units[U]);
      A := RndF(-Pi, Pi);
      SetV(CoordsF(PPointer(FA(GS^.Units[I], $44, kSC))^), Pos[I, 0] + Moved * Cos(A), 0, Pos[I, 1] + Moved * Sin(A));
    end;
    if NetSide = 0 then
      G := OCreate('TXGameObjectsGrid', $7C0448)
    else
      G := TXGameObjectsGrid.Create;
    GS^.Grid := G;
    PutP(G, $20, GS^.Group);
    PPointer(GrF(GS^.Group, $14))^ := G;
    TN_PI(NM($7C2544, @TXGameObjectsGrid.Sub_007C2544))(G, Cols);
    TT_Orient(NM($7C0FF8, @TXGameObjectsGrid.Sub_007C0FF8))(G, 0, 0, 0, 0);
    TT_Orient(NM($7C0FF8, @TXGameObjectsGrid.Sub_007C0FF8))(G, 15 * Cos(Angle), 15 * Sin(Angle), Cos(Angle), Sin(Angle));
    Rows := GridL($18)^;
    for R := 0 to Rows - 1 do
      for J := 0 to GridL($14)^ - 1 do
        if CellAt(R, J) <> nil then
        begin
          U := GoId(CellAt(R, J)) - 1;
          Res[2 * U] := R;
          Res[2 * U + 1] := J;
        end;
    TT_Free(NM($7C04BC, @TXGameObjectsGrid.Destroy))(G, 1);
  end;

begin
  NetSide := Side;
  StrPoolReset;
  DetourSelect(dgLog or dgGrid);
  NeedGrid;
  PutByte(W^.Rec, $F1, 0);
  Seed := 4711;
  for K := 0 to cGridUnits - 1 do
    PPointer(GoF(GS^.Units[K], $C8))^ := GS^.Props[0];
  WriteLn('side ', Side, ', ', Runs, ' orders; distance of the places of the same unit in world units');
  for Z := 0 to 2 do
    for Stand := 0 to 2 do
    begin
      N := cSizes[Z];
      WriteLn(N, ' units, ', cStands[Stand]);
      { _group_CalcColsRows of the scripts for these numbers }
      case N of
        16: begin Lx := 2; Ly := 8; end;
        36: begin Lx := 3; Ly := 12; end;
      else
        begin Lx := 7; Ly := 22; while Lx * Ly - Ly >= N do Dec(Lx); while Lx * Ly - Lx >= N do Dec(Ly); end;
      end;
      Cols := Ly;
      for C := 0 to cCases - 1 do
      begin
        Seed := 4711;
        Other := 0; Far1 := 0; Far2 := 0; Far4 := 0; Sum := 0; Big := 0;
        Total := Runs * N;
        for Run := 1 to Runs do
        begin
          Angle := RndF(-Pi, Pi);
          if Stand = 1 then
            Angle := (Rnd and 3) * Pi / 2;      { along the rows: units at the same distance }
          for K := 0 to N - 1 do
          begin
            Mix[K] := K;
            if Stand = 2 then
            begin
              Pos[K, 0] := RndF(-0.4, 0.4) * Sqrt(N);
              Pos[K, 1] := RndF(-0.4, 0.4) * Sqrt(N);
            end
            else
            begin
              Pos[K, 0] := (K mod Cols) * cGap + RndF(-0.05, 0.05) * Ord(Stand = 0);
              Pos[K, 1] := (K div Cols) * cGap + RndF(-0.05, 0.05) * Ord(Stand = 0);
            end;
          end;
          for K := N - 1 downto 1 do
          begin
            Lx := Rnd mod LongWord(K + 1);
            Ly := Mix[K];
            Mix[K] := Mix[Lx];
            Mix[Lx] := Ly;
          end;
          Places(0, False, @First);
          Places(cMoved[C], C = 1, @Second);
          for K := 0 to N - 1 do
          begin
            X := First[K, 0] - Second[K, 0];
            Y := First[K, 1] - Second[K, 1];
            D := Sqrt(X * X + Y * Y) * cGap;
            Inc(Other, Ord(D > 0));
            Inc(Far1, Ord(D > 1));
            Inc(Far2, Ord(D > 2));
            Inc(Far4, Ord(D > 4));
            Sum := Sum + D;
            Big := Math.Max(Big, D);
          end;
        end;
        if C = 1 then
          Write('  other order of the list ')
        else
          Write(Format('  moved by %7.5f        ', [cMoved[C]]));
        WriteLn(Format('other place %5.1f%%  mean %5.2f  >1 %5.1f%%  >2 %5.1f%%  >4 %5.2f%%  max %5.2f',
          [Other * 100 / Total, Sum / Total, Far1 * 100 / Total, Far2 * 100 / Total, Far4 * 100 / Total, Big]));
      end;
    end;
end;

procedure RegisterGrid;
begin
  CheckDelta('TXGameObjectsGrid', kGrid, [@TXGameObjectsGrid(nil).Formation, @TXGameObjectsGrid(nil).MinX,
    @TXGameObjectsGrid(nil).MinY, @TXGameObjectsGrid(nil).Member1159, @TXGameObjectsGrid(nil).FHasLocked],
    [$1D, $3C, $48, $5C, $60]);
  CheckLayout(OSize('TXMainProperty'), 'TXMainProperty', [@TXMainProperty(nil).FEnabled], [8]);
  Both(dgGrid, $4CA428, @TOSWBaseSceneObject.Sub_004CA428, @HkAbsPos);
  Add('XGameObjectsGrid: places of a group', $7C0850, 0, 0, 1, False, GenNone, R_Grid);
  Tests[High(Tests)].Share := 2;
end;
