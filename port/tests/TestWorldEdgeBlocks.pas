unit TestWorldEdgeBlocks;
{ The blocks of 16x16 cells of the world (TXWorld.FField0229) cover only whole blocks. When the size of the world is
  not a multiple of 16 the last cells lie in a block that does not exist; the original (0x7D7710, 0x7D77BC, 0x7D7C30,
  0x7D7CA8) read and wrote it past the end of its arrays, which in the port overwrote other memory. }

{$I oc3.inc}
{$R+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestWorldEdgeBlocks = class(TTestCase)
  published
    procedure TestUpdateOfTheLastPartialBlockStaysInside;
    procedure TestCellOfThePartialBlockAsksForTheCells;
    procedure TestWholeBlocksAsBefore;
  end;

implementation

uses
  XWorld;

procedure TTestWorldEdgeBlocks.TestUpdateOfTheLastPartialBlockStaysInside;
var
  W: TXWorld;
begin
  W := TXWorld.Create(40, 40);                   { 2 whole blocks and 8 cells of a third one per side }
  try
    AssertEquals('blocks', 2, Length(W.FField0229));
    W.Sub_007D7C30(0, 39, 0, 39);                { the clamped rectangle of an object at the edge }
    AssertFalse('outside block', W.PortBlockExists(2, 0));
    AssertTrue('last whole block', W.PortBlockExists(1, 1));
  finally
    W.Free;
  end;
end;

procedure TTestWorldEdgeBlocks.TestCellOfThePartialBlockAsksForTheCells;
var
  W: TXWorld;
begin
  W := TXWorld.Create(40, 40);
  try
    AssertTrue('a cell behind the last block: check the cells', W.Sub_007D7CA8(39, 39));
    W.Sub_007D77BC(39, 39, 2);                   { a tag in the partial block: no block to mark }
    AssertEquals('tag of the cell', 2, W.FCells[39][39].FTag);
  finally
    W.Free;
  end;
end;

procedure TTestWorldEdgeBlocks.TestWholeBlocksAsBefore;
var
  W: TXWorld;
begin
  W := TXWorld.Create(32, 32);
  try
    AssertFalse('empty block', W.Sub_007D7CA8(20, 20));
    W.Sub_007D77BC(20, 20, 2);
    AssertTrue('a tag above 1 blocks its block', W.Sub_007D7CA8(20, 20));
    W.Sub_007D77BC(20, 20, 0);
    W.Sub_007D7C30(16, 31, 16, 31);
    AssertFalse('free again', W.Sub_007D7CA8(20, 20));
  finally
    W.Free;
  end;
end;

initialization
  RegisterTest(TTestWorldEdgeBlocks);
end.
