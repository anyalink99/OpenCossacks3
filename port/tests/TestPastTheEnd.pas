unit TestPastTheEnd;
{ Accesses past the end of arrays that the original makes and the port skips (see the PORT notes in XPath 0x85DDF0,
  XCollisionMask 0x84D648, XWorld 0x7D95B4, XGameObjectsGrid 0x7C16DC), and the array type name of DSTypeArray
  (0x517FF0), whose element type is read as an array only when it is one. Build with --checks (range checks) to prove
  that the accesses stay inside the arrays. }

{$I oc3.inc}
{$R+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestPastTheEnd = class(TTestCase)
  published
    procedure TestPathSearchToTheLastRowStaysInside;
    procedure TestStandingMaskAtTheEdgeStaysInside;
    procedure TestPathCellsOfAWorldThatIsNotSquare;
    procedure TestWedgeGridLastRow;
    procedure TestArrayNameOfASimpleElement;
    procedure TestArrayNameOfANestedArray;
  end;

implementation

uses
  dsBase, DSTypeArray, XWorld, XPath, XCollisionMask, XGameObject, XGameObjectsGrid;

procedure TTestPastTheEnd.TestPathSearchToTheLastRowStaysInside;
var
  W: TXWorld;
  CI: TXCollisionInterface;
  P: TXPath;
begin
  W := TXWorld.Create(40, 40);                   { 2 whole blocks per side; path cells 41 x 41 }
  CI := TXCollisionInterface.Create;
  P := TXPath.Create;
  try
    CI.SetWorld(W);
    CI.FOptions := [];                           { no test: every cell is free }
    P.FWorld := W;
    P.FCollision := CI;
    P.FStart.X := 39;
    P.FStart.Y := 39;
    P.FGoal.X := 0;
    P.FGoal.Y := 0;
    AssertTrue('a path over the open world', P.Sub_0085DDF0);
    AssertTrue('path cells', P.FCount > 0);
    AssertFalse('the blocks are reset after the search', W.FField0229[1][1].Changed);
  finally
    P.Free;
    CI.Free;
    W.Free;
  end;
end;

procedure TTestPastTheEnd.TestStandingMaskAtTheEdgeStaysInside;
var
  W: TXWorld;
  CI: TXCollisionInterface;
  M: TXCollisionMask;
  I, J: Integer;
begin
  W := TXWorld.Create(40, 40);
  CI := TXCollisionInterface.Create;
  M := TXCollisionMask.Create(1, 1);
  try
    M.Sub_0084A1C8(1, 1);
    M.Sub_0084A150(0, 0, True);
    CI.SetMask(M);
    CI.SetWorld(W);
    CI.FOptions := [coWrite];
    W.FField0229[1][1].Changed := False;
    CI.Sub_0084D648(31, 31);                     { the last cell of the whole blocks }
    AssertTrue('block of the cell changed', W.FField0229[1][1].Changed);
    AssertEquals('object in the cell', 1, W.FCells[31][31].Count);
    CI.Sub_0084D648(32, 32);                     { the first cell of the partial block: no block to mark }
    AssertEquals('object in the cell of the partial block', 1, W.FCells[32][32].Count);
    CI.Sub_0084D648(39, 39);                     { only cells of the partial block }
    AssertEquals('object in the last cell', 1, W.FCells[39][39].Count);
  finally
    for I := 30 to 39 do
      for J := 30 to 39 do
        W.FCells[I][J].Clear;
    CI.FIsStanding := False;
    CI.Free;
    W.Free;
    M.Free;
  end;
end;

procedure TTestPastTheEnd.TestPathCellsOfAWorldThatIsNotSquare;
var
  W: TXWorld;
begin
  W := TXWorld.Create(20, 40);                   { 20 rows, 40 columns }
  try
    W.FCells[3][4].FTag := 2;
    W.Sub_007D95B4(0, 39, 0, 39);                { rows up to 39: the original tests them against the width }
    AssertEquals('occupied cell', -2, W.FField0582[3][4].Cost);
    AssertEquals('free cell', $7FFF, W.FField0582[19][19].Cost);
    W.FField0582[5][30].Cost := 7;
    W.Sub_007D95B4(0, 39, 0, 39);
    AssertEquals('a column behind the height is left as in the original', 7, W.FField0582[5][30].Cost);
  finally
    W.Free;
  end;
end;

procedure TTestPastTheEnd.TestWedgeGridLastRow;
var
  G: TXGameObjectsGrid;
begin
  G := TXGameObjectsGrid.Create;
  try
    G.Formation := 1;
    G.Columns := 5;
    G.Height := 3;                               { Columns div 2 = 2 = the last row for the outer columns }
    SetLength(G.Cells, G.Height, G.Columns);
    AssertFalse('empty grid', G.Sub_007C16DC);
    G.Cells[1][2] := TXGameObject(Pointer(G));   { only compared with nil }
    AssertTrue('an object behind the empty point of the wedge', G.Sub_007C16DC);
    G.Cells := nil;
  finally
    G.Free;
  end;
end;

procedure TTestPastTheEnd.TestArrayNameOfASimpleElement;
var
  T: TDSTypeBase;
begin
  T := TDSTypeBase.Create('int', [], nil);
  try
    T.FKind := 1;
    AssertEquals('int_10_', Sub_00517FF0(0, 9, T, ''));
    AssertEquals('int_1dd3_', Sub_00517FF0(1, 3, T, ''));
    AssertEquals('int[10]', Sub_005181A0(0, 9, T, ''));
  finally
    T.Free;
  end;
end;

procedure TTestPastTheEnd.TestArrayNameOfANestedArray;
var
  T: TDSTypeBase;
  A: TDSTypeArray;
begin
  T := TDSTypeBase.Create('int', [], nil);
  A := TDSTypeArray.Create('', [], nil, 1, 3, T);
  try
    T.FKind := 1;
    AssertEquals('kind of an array type', 6, A.FKind);
    AssertEquals('int_2__1dd3_', Sub_00517FF0(0, 1, A, ''));
    AssertEquals('int[2][1..3]', Sub_005181A0(0, 1, A, ''));
  finally
    A.Free;
    T.Free;
  end;
end;

initialization
  RegisterTest(TTestPastTheEnd);
end.
