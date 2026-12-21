unit TestPathStraighten;
{ Path straightening of the grid path finder (XPath TXPath.Sub_0085BF50 / Sub_0085C398, native 0x85BF50 /
  0x85C398) on hand-made cell paths with a collision interface that lets every cell pass, and the free-point test
  of the topology (XTopology TXTopology.Sub_007DB1E4, native 0x7DB1E4) on a world whose collision interface blocks
  nothing. Expected cells worked out by hand from the native code. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, XPath, XCollisionMask, XWorld, XTopology;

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

initialization
  RegisterTest(TTestPathStraighten);
end.
