unit TestInstructionList;

{ The instruction list of the script compiler (X64_Command 0x52914C..0x529268): entries, their order and the free room
  behind them while the list grows. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, X64_Command;

type
  TTestInstructionList = class(TTestCase)
  published
    procedure TestManyEntriesKeepTheirPlace;
    procedure TestInsertAndAppendLists;
    procedure TestNumberOfSteps;
  end;

implementation

{ an entry with a number in it; Kind 6 needs no instruction of the library }
function Entry(N: Integer): TX64Instruction;
begin
  Sub_005290BC(Result);
  Result.Kind := 6;
  Result.Arg1.Symbol := Pointer(PtrUInt(N));
end;

function NumberOf(L: TX64_Commands; Index: Integer): Integer;
begin
  Result := Integer(PtrUInt(L.F4[Index].Arg1.Symbol));
end;

procedure Fill(L: TX64_Commands; First, Count: Integer);
var
  I: Integer;
begin
  for I := First to First + Count - 1 do
    if not L.Sub_00529208(Entry(I)) then
      raise Exception.Create('not added');
end;

procedure TTestInstructionList.TestManyEntriesKeepTheirPlace;
var
  L: TX64_Commands;
  I: Integer;
begin
  L := TX64_Commands.Create;
  try
    Fill(L, 1, 150000);
    AssertEquals('count', 150000, L.F8);
    AssertTrue('room for all', Length(L.F4) >= L.F8);
    for I := 0 to L.F8 - 1 do
      if (NumberOf(L, I) <> I + 1) or (L.F4[I].Kind <> 6) or (L.F4[I].Info <> nil) then
        Fail('entry ' + IntToStr(I));
    { the room behind the entries is empty, as after the original's SetLength }
    for I := L.F8 to High(L.F4) do
      if (L.F4[I].Kind <> 0) or (L.F4[I].Arg1.Symbol <> nil) or (L.F4[I].Info <> nil) then
        Fail('room ' + IntToStr(I));
    L.Sub_00529180;
    AssertEquals('cleared', 0, L.F8);
    Fill(L, 7, 1);
    AssertEquals('used again from the start', 7, NumberOf(L, 0));
  finally
    L.Free;
  end;
end;

procedure TTestInstructionList.TestInsertAndAppendLists;
var
  L, M: TX64_Commands;
  I, Want: Integer;
begin
  L := TX64_Commands.Create;
  M := TX64_Commands.Create;
  try
    Fill(L, 1, 1000);
    Fill(M, 5001, 3000);
    AssertTrue('insert', L.Sub_00529194(400, M));
    AssertTrue('append', L.Sub_00529188(M));
    AssertTrue('a list into itself', M.Sub_00529188(M));
    AssertFalse('behind the end', L.Sub_00529194(L.F8 + 1, M));
    AssertEquals('count', 7000, L.F8);
    for I := 0 to L.F8 - 1 do
    begin
      if I < 400 then
        Want := I + 1
      else if I < 3400 then
        Want := 5001 + I - 400
      else if I < 4000 then
        Want := I - 3000 + 1
      else
        Want := 5001 + I - 4000;
      if NumberOf(L, I) <> Want then
        Fail(Format('entry %d: %d, wanted %d', [I, NumberOf(L, I), Want]));
    end;
    AssertEquals('count of the other', 6000, M.F8);
    for I := 0 to 5999 do
      if NumberOf(M, I) <> 5001 + I mod 3000 then
        Fail('other list, entry ' + IntToStr(I));
  finally
    M.Free;
    L.Free;
  end;
end;

{ 150000 entries took 293 steps; the first step is the original's }
procedure TTestInstructionList.TestNumberOfSteps;
var
  L: TX64_Commands;
  I, Steps, Room: Integer;
begin
  L := TX64_Commands.Create;
  try
    Fill(L, 1, 1);
    AssertEquals('the first room', $201, Length(L.F4));
    Steps := 0;
    Room := Length(L.F4);
    for I := 2 to 150000 do
    begin
      Fill(L, I, 1);
      if Length(L.F4) <> Room then
      begin
        Inc(Steps);
        Room := Length(L.F4);
      end;
    end;
    AssertTrue('steps: ' + IntToStr(Steps), Steps < 25);
    AssertTrue('room not much larger than needed', Room < 150000 + 150000 div 3);
  finally
    L.Free;
  end;
end;

initialization
  RegisterTest(TTestInstructionList);
end.
