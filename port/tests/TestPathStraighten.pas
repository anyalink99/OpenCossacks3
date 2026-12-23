unit TestPathStraighten;
{ Path straightening of the grid path finder (XPath TXPath.Sub_0085BF50 / Sub_0085C398, native 0x85BF50 /
  0x85C398) on hand-made cell paths with a collision interface that lets every cell pass, and the free-point test
  of the topology (XTopology TXTopology.Sub_007DB1E4, native 0x7DB1E4) on a world whose collision interface blocks
  nothing. Expected cells worked out by hand from the native code. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, Types, Math, fpcunit, testregistry, XPath, XCollisionMask, XWorld, XTopology,
  OC3SyncGuard;

type
  TTestPathStraighten = class(TTestCase)
  private
    FPath: TXPath;
    FCollision: TXCollisionInterface;
    procedure SetCells(const C: array of Integer);
    procedure CheckCells(const C: array of Integer);
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestLStepSwap;
    procedure TestCornerCut;
    procedure TestStraightLineUnchanged;
    procedure TestTopologyFreePoint;
    procedure TestWalkInARing;
    procedure TestDetourTakesTheShortSide;
    procedure TestPositionInRegion;
  end;

implementation

procedure TTestPathStraighten.SetUp;
begin
  { FOptions = []: Sub_0084A958 answers True (free) for every cell }
  FCollision := TXCollisionInterface(TXCollisionInterface.NewInstance);
  FPath := TXPath(TXPath.NewInstance);
  FPath.FCollision := FCollision;
end;

procedure TTestPathStraighten.TearDown;
begin
  FPath.FCollision := nil;
  FPath.FreeInstance;
  FCollision.FreeInstance;
end;

procedure TTestPathStraighten.SetCells(const C: array of Integer);
var
  I: Integer;
begin
  SetLength(FPath.FCells, Length(C) div 2);
  for I := 0 to High(FPath.FCells) do
  begin
    FPath.FCells[I].X := C[2 * I];
    FPath.FCells[I].Y := C[2 * I + 1];
  end;
end;

procedure TTestPathStraighten.CheckCells(const C: array of Integer);
var
  I: Integer;
begin
  for I := 0 to Length(C) div 2 - 1 do
  begin
    AssertEquals('cell ' + IntToStr(I) + ' X', C[2 * I], FPath.FCells[I].X);
    AssertEquals('cell ' + IntToStr(I) + ' Y', C[2 * I + 1], FPath.FCells[I].Y);
  end;
end;

procedure TTestPathStraighten.TestLStepSwap;
var
  N: Integer;
begin
  { E, N, E, N, N, N: the first E/N pair is swapped to N/E (I = 0), then I = 1 runs into the end }
  SetCells([0, 0, 1, 0, 1, 1, 2, 1, 2, 2, 2, 3, 2, 4]);
  N := 7;
  AssertTrue(FPath.Sub_0085BF50(N));
  AssertEquals(7, N);
  CheckCells([0, 0, 0, 1, 1, 1, 2, 1, 2, 2, 2, 3, 2, 4]);
end;

procedure TTestPathStraighten.TestCornerCut;
var
  N: Integer;
begin
  { E, E, N, N, E, N: the corner at (2,0) becomes the diagonal (0,0)-(2,2), two cells are removed }
  SetCells([0, 0, 1, 0, 2, 0, 2, 1, 2, 2, 3, 2, 3, 3]);
  N := 7;
  AssertTrue(FPath.Sub_0085C398(N));
  AssertEquals(5, N);
  CheckCells([0, 0, 1, 1, 2, 2, 3, 2, 3, 3]);
end;

procedure TTestPathStraighten.TestStraightLineUnchanged;
var
  N: Integer;
begin
  SetCells([0, 0, 1, 0, 2, 0, 3, 0, 4, 0]);
  N := 5;
  AssertFalse(FPath.Sub_0085BF50(N));
  AssertFalse(FPath.Sub_0085C398(N));
  AssertEquals(5, N);
  CheckCells([0, 0, 1, 0, 2, 0, 3, 0, 4, 0]);
end;

procedure TTestPathStraighten.TestTopologyFreePoint;
var
  W: TXWorld;
  T: TXTopology;
  C: TXCollisionInterface;
begin
  { a collision interface that answers False for every cell (ctpoNever), so every cell counts as free }
  C := TXCollisionInterface(TXCollisionInterface.NewInstance);
  C.FOptions := [coTest];
  C.FTestTypeOption := cttoPriority;
  C.FTestPriorityOption := ctpoNever;
  W := TXWorld(TXWorld.NewInstance);
  W.FWidth := 10;
  W.FHeight := 10;
  W.FField0642 := C;
  C.FWorld := W;
  T := TXTopology(TXTopology.NewInstance);
  T.FWorld := W;
  try
    { 2 * 0.25 + 5 = 5.5: inside a cell }
    AssertTrue(T.Sub_007DB1E4(0.25, 0.25));
    { on a vertical or a horizontal cell edge: two cells tested }
    AssertTrue(T.Sub_007DB1E4(0.5, 0.25));
    AssertTrue(T.Sub_007DB1E4(0.25, 0.5));
    { on a cell corner: the native 2x2 loop starts from bl = 0 (its only caller) and answers False }
    AssertFalse(T.Sub_007DB1E4(0.5, 0.5));
  finally
    T.FWorld := nil;
    T.FreeInstance;
    W.FField0642 := nil;
    W.FreeInstance;
    C.FWorld := nil;
    C.FreeInstance;
  end;
end;

{ The walk around an obstacle (the nested routine 0x7DF3FC of 0x7DFE14) follows cells marked with rising numbers. A
  second chain with the same numbers leads it into a ring without the start: from the start (3) to 4 .. 11, from 11
  to 0 (the original looks for a 0 when there is no 12), then 1, 2, the 3 of the ring, 4 and so on. The original
  walks there for ever; the port must leave it, and must still find an end that lies on the ring. }
procedure TTestPathStraighten.TestWalkInARing;
const
  Ring: array[0..11, 0..1] of Integer = ((5, 3), (6, 3), (7, 3), (8, 3), (8, 4), (8, 5), (8, 6), (7, 6), (6, 6),
    (5, 6), (5, 5), (5, 4));
var
  W: TXWorld;
  T: TXTopology;
  P: TXTopTrackPoints;
  I, J: Integer;

  procedure Mark(X, Y, N: Integer);
  begin
    T.FCells[X, Y].ZoneIndex := 0;
    T.FCells[X, Y].PathIndex := N;
  end;

  { the middle of a cell of the map of 32 x 16 cells }
  function PX(X: Integer): Single;
  begin
    Result := (X - 16 + 0.5) / 2;
  end;

  function PY(Y: Integer): Single;
  begin
    Result := (Y - 8 + 0.5) / 2;
  end;

begin
  W := TXWorld.Create(16, 32);
  T := TXTopology.Create(W, 32, 16);
  try
    T.Sub_007DB0D0(90);
    W.CollisionInterface.FPriority := 90;
    W.Sub_007D77BC(4, 10, 101);                     { an obstacle beside the start, or there is no walk }
    for I := 0 to 31 do
      for J := 0 to 15 do
      begin
        T.FCells[I, J].ZoneIndex := -1;
        T.FCells[I, J].PathIndex := -1;
      end;
    for I := 0 to 11 do
      Mark(Ring[I, 0], Ring[I, 1], I);
    Mark(9, 4, 3);                                  { the start, beside the 4 of the ring }
    Mark(15, 2, 1);                                 { an end that no chain reaches }
    AssertFalse('no way', T.Sub_007DFE14(P, PX(9), PY(4), PX(15), PY(2)));
    AssertEquals('start and end only', 2, Length(P));
    AssertEquals(PX(9), P[0].X);
    AssertEquals(PX(15), P[1].X);
    { an end on the ring: 4, 5, 6, 7, 8, 9 }
    AssertTrue('way', T.Sub_007DFE14(P, PX(9), PY(4), PX(5), PY(6)));
    AssertEquals(PX(5), P[High(P)].X);
    AssertEquals(PY(6), P[High(P)].Y);
  finally
    T.Free;
    W.Free;
  end;
end;

{ A detour round a block of 3 x 3 cells, from every cell beside it to every other one. The ring has 16 cells, so no detour
  needs more than 8 steps. The original often misses the side on which its numbers begin again and walks round the long
  one (0x7DF71A); ShortDetour does not. }
procedure TTestPathStraighten.TestDetourTakesTheShortSide;
var
  W: TXWorld;
  T: TXTopology;
  I, J, Long, All: Integer;
  Ring: array[0..15] of TPoint;

  { the longest detour in cells, with the marks of nobody before }
  function Walk(A, B: TPoint): Single;
  var
    P: TXTopTrackPoints;
    X, Y, N: Integer;
  begin
    for X := 0 to 31 do
      for Y := 0 to 15 do
      begin
        T.FCells[X, Y].ZoneIndex := -1;
        T.FCells[X, Y].PathIndex := -1;
      end;
    Result := 0;
    if not T.Sub_007DFE14(P, (A.X - 16 + 0.5) / 2, (A.Y - 8 + 0.5) / 2, (B.X - 16 + 0.5) / 2, (B.Y - 8 + 0.5) / 2) then Exit;
    for N := 1 to High(P) do
      Result := Result + 2 * Max(Abs(P[N].X - P[N - 1].X), Abs(P[N].Y - P[N - 1].Y));
  end;

  procedure Count;
  var
    A, B: Integer;
    L: Single;
  begin
    Long := 0;
    All := 0;
    for A := 0 to 15 do
      for B := 0 to 15 do
        if A <> B then
        begin
          L := Walk(Ring[A], Ring[B]);
          if L > 0 then Inc(All);
          if L > 8.01 then Inc(Long);
        end;
  end;

begin
  W := TXWorld.Create(16, 32);
  T := TXTopology.Create(W, 32, 16);
  try
    T.Sub_007DB0D0(90);
    W.CollisionInterface.FPriority := 90;
    for I := 6 to 8 do
      for J := 10 to 12 do
        W.Sub_007D77BC(I, J, 101);
    for I := 0 to 3 do
    begin
      Ring[I] := Point(9 + I, 5);
      Ring[4 + I] := Point(13, 5 + I);
      Ring[8 + I] := Point(13 - I, 9);
      Ring[12 + I] := Point(9, 9 - I);
    end;
    Count;
    AssertEquals('a way from every cell to every other', 240, All);
    AssertTrue('the original walks round the long side', Long > 0);
    SyncGuardOn[sgShortDetour] := True;
    Count;
    AssertEquals('still a way everywhere', 240, All);
    AssertEquals('never the long side', 0, Long);
  finally
    SyncGuardOn[sgShortDetour] := False;
    SyncGuardReset;
    T.Free;
    W.Free;
  end;
end;

{ 0x7DC8E0: a wall of terrain cuts the map in two; from cell (10, 8) the other side is met first in the ring of radius
  7, in column 17, rows 2 to 14 (1 and 15 are blocked). The distance of this side is the unset local of the original
  (0x7DCAE2, 0x7DCAE5). A land unit leaves a heap address there: every later cell replaces the one before, the last
  row wins. A ship leaves -1: the first row stays. }
procedure TTestPathStraighten.TestPositionInRegion;
var
  W: TXWorld;
  T: TXTopology;
  X, Y, Left, Right: Integer;
  AX, AY: Single;
begin
  W := TXWorld.Create(16, 32);
  T := TXTopology.Create(W, 32, 16);
  try
    T.Sub_007DB0D0(90);
    T.Sub_007DB0F8(70);
    T.FMaskMode := 7;
    T.Sub_007DB120(8);
    T.Sub_007DB17C(3);
    for Y := 0 to 15 do
      W.Sub_007D77BC(Y, 16, 101);
    W.Sub_007D77BC(1, 17, 101);
    W.Sub_007D77BC(15, 17, 101);
    T.Sub_007DCBC0;
    Left := T.FZones[T.Sub_007DAFB8(10, 8)].FComponent;
    Right := T.FZones[T.Sub_007DAFB8(20, 8)].FComponent;
    AssertTrue('two regions', Left <> Right);
    PositionLeftover := T.PortLeftover(Right);
    AssertEquals('a land unit', MaxInt, PositionLeftover);
    AssertTrue(T.Sub_007DC8E0(Right, -1, (10 - 16 + 0.5) / 2, (8 - 8 + 0.5) / 2, AX, AY));
    AssertEquals((17 - 16 + 0.5) / 2, AX);
    AssertEquals('the last row', (14 - 8 + 0.5) / 2, AY);
    AssertTrue(T.Sub_007DC8E0(Left, -1, (10 - 16 + 0.5) / 2, (8 - 8 + 0.5) / 2, AX, AY));
    AssertEquals('already there', (10 - 16 + 0.5) / 2, AX);
    { the right side becomes water }
    for X := 17 to 31 do
      for Y := 0 to 15 do
        if (X > 17) or ((Y <> 1) and (Y <> 15)) then
          W.Sub_007D77BC(Y, X, 87);
    T.Sub_007DCBC0;
    Left := T.FZones[T.Sub_007DAFB8(10, 8)].FComponent;
    Right := T.FZones[T.Sub_007DAFB8(20, 8)].FComponent;
    AssertEquals('land', MaxInt, T.PortLeftover(Left));
    PositionLeftover := T.PortLeftover(Right);
    AssertEquals('a ship', -1, PositionLeftover);
    AssertTrue(T.Sub_007DC8E0(Right, -1, (10 - 16 + 0.5) / 2, (8 - 8 + 0.5) / 2, AX, AY));
    AssertEquals((17 - 16 + 0.5) / 2, AX);
    AssertEquals('the first row', (2 - 8 + 0.5) / 2, AY);
  finally
    PositionLeftover := MaxInt;
    T.Free;
    W.Free;
  end;
end;

initialization
  RegisterTest(TTestPathStraighten);
end.
