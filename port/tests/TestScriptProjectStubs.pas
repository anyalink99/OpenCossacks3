unit TestScriptProjectStubs;
{ The area labelling behind the script function AutoScanAIRegionEvadePortal (XDScriptProject 0x6A9744): its
  nested routines 0x6A946C (2x2 world cells free), 0x6A94E0 (clear), 0x6A951C (flood fill), 0x6A9644 (label all
  areas) and 0x6A96BC (largest label) on a small hand-made world. The world, its cells and the collision interface
  are made with NewInstance only (zeroed fields, no constructor): the collision test runs the priority test
  (equal to priority 0) against the cell tags, so a tag 5 blocks a cell and a tag 0 leaves it free. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, XWorld, XCollisionMask, XDScriptProject;

type
  TTestScriptProjectStubs = class(TTestCase)
  private
    FWorld: TXWorld;
    FMask: TXCollisionMask;
    FColl: TXCollisionInterface;
    FScan: TEvadePortalScan;
    procedure Block(X, Y: Integer);
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestClear;
    procedure TestCellFree;
    procedure TestFloodFill;
    procedure TestLabelAreas;
    procedure TestLargestLabel;
    procedure TestLargestLabelTie;
  end;

implementation

const
  WorldSize = 8;   { 8x8 world cells = 4x4 scan cells }

procedure TTestScriptProjectStubs.SetUp;
var
  X, Y: Integer;
begin
  FWorld := TXWorld(TXWorld.NewInstance);
  FWorld.FWidth := WorldSize;
  FWorld.FHeight := WorldSize;
  SetLength(FWorld.FCells, WorldSize, WorldSize);
  for Y := 0 to WorldSize - 1 do
    for X := 0 to WorldSize - 1 do
      FWorld.FCells[Y][X] := TXCell(TXCell.NewInstance);
  FMask := TXCollisionMask(TXCollisionMask.NewInstance);   { 0x0 mask: single cell test }
  FColl := TXCollisionInterface(TXCollisionInterface.NewInstance);
  FColl.FWorld := FWorld;
  FColl.FMask := FMask;
  FColl.FOptions := [coTest];
  FColl.FTestTypeOption := cttoPriority;
  FColl.FTestPriorityOption := ctpoEqual;
  FColl.FPriority := 0;
  FScan.Notify := 'OnPortal';
  FScan.Collision := FColl;
  FScan.Rows := FWorld.FWidth div 2;
  FScan.Cols := FWorld.FHeight div 2;
  SetLength(FScan.Cells, FScan.Rows, FScan.Cols);
end;

procedure TTestScriptProjectStubs.TearDown;
var
  X, Y: Integer;
begin
  FScan.Cells := nil;
  for Y := 0 to WorldSize - 1 do
    for X := 0 to WorldSize - 1 do
      FWorld.FCells[Y][X].FreeInstance;
  FColl.FreeInstance;
  FMask.FreeInstance;
  FWorld.FreeInstance;
end;

procedure TTestScriptProjectStubs.Block(X, Y: Integer);
begin
  FWorld.FCells[Y][X].FTag := 5;
end;

procedure TTestScriptProjectStubs.TestClear;
var
  I, J: Integer;
begin
  for I := 0 to FScan.Rows - 1 do
    for J := 0 to FScan.Cols - 1 do
      FScan.Cells[I][J] := I * 4 + J + 1;
  Sub_006A94E0(FScan);
  for I := 0 to FScan.Rows - 1 do
    for J := 0 to FScan.Cols - 1 do
      AssertEquals(Format('cell %d,%d', [I, J]), 0, FScan.Cells[I][J]);
end;

procedure TTestScriptProjectStubs.TestCellFree;
begin
  AssertTrue('all free', Sub_006A946C(FScan, 1, 1));
  Block(3, 2);   { world X 3, Y 2: scan cell row 1 (Y div 2), column 1 (X div 2) }
  AssertFalse('blocked 2x2 block', Sub_006A946C(FScan, 1, 1));
  AssertTrue('neighbour row', Sub_006A946C(FScan, 0, 1));
  AssertTrue('neighbour column', Sub_006A946C(FScan, 1, 0));
end;

procedure TTestScriptProjectStubs.TestFloodFill;
var
  I, J: Integer;
begin
  Block(2, 2);   { scan cell 1,1 blocked }
  Sub_006A951C(FScan, 0, 0, 7);
  for I := 0 to FScan.Rows - 1 do
    for J := 0 to FScan.Cols - 1 do
      if (I = 1) and (J = 1) then
        AssertEquals('blocked cell stays', 0, FScan.Cells[I][J])
      else
        AssertEquals(Format('cell %d,%d', [I, J]), 7, FScan.Cells[I][J]);
end;

procedure TTestScriptProjectStubs.TestLabelAreas;
var
  I, Y: Integer;
begin
  { a wall over world columns 2..3 (scan column 1) splits the map into column 0 and columns 2..3 }
  for Y := 0 to WorldSize - 1 do
  begin
    Block(2, Y);
    Block(3, Y);
  end;
  Sub_006A94E0(FScan);
  AssertEquals('areas', 2, Sub_006A9644(FScan));
  for I := 0 to FScan.Rows - 1 do
  begin
    AssertEquals('column 0', 1, FScan.Cells[I][0]);
    AssertEquals('wall', 0, FScan.Cells[I][1]);
    AssertEquals('column 2', 2, FScan.Cells[I][2]);
    AssertEquals('column 3', 2, FScan.Cells[I][3]);
  end;
  AssertEquals('largest area', 2, Sub_006A96BC(FScan, 2));
end;

procedure TTestScriptProjectStubs.TestLargestLabel;
begin
  Sub_006A94E0(FScan);
  AssertEquals('no label', 0, Sub_006A96BC(FScan, 0));
  AssertEquals('labels absent', 3, Sub_006A96BC(FScan, 3));   { all counts 0: the last label wins (>=) }
  FScan.Cells[0][0] := 1;
  FScan.Cells[0][1] := 2;
  FScan.Cells[0][2] := 2;
  FScan.Cells[3][3] := 3;
  AssertEquals('largest', 2, Sub_006A96BC(FScan, 3));
  AssertEquals('count limits the labels', 1, Sub_006A96BC(FScan, 1));
end;

procedure TTestScriptProjectStubs.TestLargestLabelTie;
begin
  Sub_006A94E0(FScan);
  FScan.Cells[0][0] := 1;
  FScan.Cells[1][0] := 1;
  FScan.Cells[2][2] := 2;
  FScan.Cells[3][3] := 2;
  AssertEquals('tie: the later label', 2, Sub_006A96BC(FScan, 2));
end;

initialization
  RegisterTest(TTestScriptProjectStubs);
end.
