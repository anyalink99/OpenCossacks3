unit TestScriptMem;
{ The memory of the scripts (port/compat/OC3ScriptMem.pas): a freed block keeps its contents until the memory is used
  again, as with the memory manager of the original (FastMM4: the free of a small block, 0x409D48, writes only the
  header in front of it). }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestScriptMem = class(TTestCase)
  published
    procedure TestFreedBlockKeepsItsContents;
    procedure TestLastFreedIsUsedFirst;
    procedure TestSizeZeroGivesNil;
    procedure TestReallocKeepsContents;
    procedure TestReallocLeavesTheOldBlock;
    procedure TestReallocNilAndZero;
    procedure TestBlockOfTheHeapIsFreedAsBefore;
    procedure TestDoubleFreeIsHarmless;
    procedure TestAlignment;
    procedure TestNoMemoryIsLost;
    procedure TestScriptReadsTheCountOfADeletedList;
  end;

implementation

uses
  OC3ScriptMem, dsBase, dsUnit, DSProgram, DSManager, XDScriptStateMachine;

type
  TInts = array[0..255] of Integer;
  PInts = ^TInts;

procedure TTestScriptMem.TestFreedBlockKeepsItsContents;
const
  Sizes: array[0..7] of Integer = (8, 28, 200, 500, 512, 1020, 2600, 6000);
var
  I, J, N: Integer;
  P, Q, Hold: PInts;
  CP, CQ: TInts;
begin
  for I := 0 to High(Sizes) do
  begin
    N := Sizes[I] div 4;
    if N > 256 then N := 256;
    P := ScriptGetMem(Sizes[I]);
    Q := ScriptGetMem(Sizes[I]);
    Hold := ScriptGetMem(Sizes[I]);
    for J := 0 to N - 1 do
    begin
      P^[J] := 1000 + J;
      Q^[J] := 2000 + J;
    end;
    { two free blocks: the heap links them }
    ScriptFreeMem(Q);
    ScriptFreeMem(P);
    Move(P^, CP, N * 4);                  { before the texts below use the memory again }
    Move(Q^, CQ, N * 4);
    for J := 0 to N - 1 do
    begin
      AssertEquals('size ' + IntToStr(Sizes[I]) + ', last freed, number ' + IntToStr(J), 1000 + J, CP[J]);
      AssertEquals('size ' + IntToStr(Sizes[I]) + ', freed before, number ' + IntToStr(J), 2000 + J, CQ[J]);
    end;
    ScriptFreeMem(Hold);
  end;
end;

procedure TTestScriptMem.TestLastFreedIsUsedFirst;
var
  A, B: Pointer;
begin
  A := ScriptGetMem(200);
  B := ScriptGetMem(200);
  PInts(B)^[0] := 77;
  ScriptFreeMem(A);
  ScriptFreeMem(B);                       { no text is made before the memory is used again }
  AssertTrue('the last one', ScriptGetMem(200) = B);
  AssertEquals('with its old contents, as in the original', 77, PInts(B)^[0]);
  AssertTrue('the one before', ScriptGetMem(200) = A);
  ScriptFreeMem(A);
  ScriptFreeMem(B);
end;

procedure TTestScriptMem.TestSizeZeroGivesNil;
begin
  AssertTrue('0', ScriptGetMem(0) = nil);
  AssertTrue('-5', ScriptGetMem(-5) = nil);
end;

procedure TTestScriptMem.TestReallocKeepsContents;
var
  P: Pointer;
  I: Integer;
begin
  P := ScriptGetMem(64);
  for I := 0 to 15 do
    PInts(P)^[I] := I;
  ScriptReallocMem(P, 1000);
  AssertTrue('a block of the scripts', ScriptMemOwned(P));
  for I := 0 to 15 do
    AssertEquals('larger', I, PInts(P)^[I]);
  ScriptReallocMem(P, 32);
  for I := 0 to 7 do
    AssertEquals('smaller', I, PInts(P)^[I]);
  ScriptFreeMem(P);
end;

procedure TTestScriptMem.TestReallocLeavesTheOldBlock;
var
  P, Old: Pointer;
  I: Integer;
begin
  { a small block that grows moves; what it held stays readable at the old place }
  P := ScriptGetMem(64);
  for I := 0 to 15 do
    PInts(P)^[I] := 500 + I;
  Old := P;
  ScriptReallocMem(P, 1000);
  AssertTrue('moved', P <> Old);
  AssertFalse('the old one is free', ScriptMemOwned(Old));
  for I := 0 to 15 do
    AssertEquals('the old block', 500 + I, PInts(Old)^[I]);
  ScriptFreeMem(P);
end;

procedure TTestScriptMem.TestReallocNilAndZero;
var
  P: Pointer;
begin
  P := nil;
  ScriptReallocMem(P, 40);
  AssertTrue('from nil', ScriptMemOwned(P));
  ScriptReallocMem(P, 0);
  AssertTrue('to nil', P = nil);
  ScriptReallocMem(P, 0);
  AssertTrue('nil stays', P = nil);
end;

procedure TTestScriptMem.TestBlockOfTheHeapIsFreedAsBefore;
var
  P: Pointer;
  Before: PtrUInt;
begin
  { some functions of the engine give scripts a block of the heap itself, and a script may free it }
  Before := GetFPCHeapStatus.CurrHeapUsed;
  GetMem(P, 100);
  FillChar(P^, 100, 0);
  AssertFalse('not marked', ScriptMemOwned(P));
  ScriptReallocMem(P, 300);
  AssertFalse('still not', ScriptMemOwned(P));
  ScriptFreeMem(P);
  AssertEquals('given back', Int64(Before), Int64(GetFPCHeapStatus.CurrHeapUsed));
end;

procedure TTestScriptMem.TestDoubleFreeIsHarmless;
var
  P, A, B: Pointer;
begin
  P := ScriptGetMem(200);
  ScriptFreeMem(P);
  ScriptFreeMem(P);
  A := ScriptGetMem(200);
  B := ScriptGetMem(200);
  AssertTrue('not given out twice', A <> B);
  ScriptFreeMem(A);
  ScriptFreeMem(B);
end;

procedure TTestScriptMem.TestAlignment;
var
  I: Integer;
  P: Pointer;
begin
  for I := 1 to 200 do
  begin
    P := ScriptGetMem(I * 7);
    AssertEquals('8 bytes, as the original', 0, PtrInt(P) and 7);
    ScriptFreeMem(P);
  end;
end;

procedure TTestScriptMem.TestNoMemoryIsLost;
var
  Before: PtrUInt;
  L: array[0..99] of Pointer;
  I, K: Integer;
begin
  Before := 0;
  for K := 0 to 20 do
  begin
    if K = 1 then                         { the first round brings the heap to its shape }
      Before := GetFPCHeapStatus.CurrHeapUsed;
    for I := 0 to High(L) do
      L[I] := ScriptGetMem(1 + I * 37);
    for I := 0 to High(L) do
      if Odd(I) then
        ScriptReallocMem(L[I], 5000 - I * 11);
    for I := High(L) downto 0 do
      ScriptFreeMem(L[I]);
  end;
  AssertEquals('all given back', Int64(Before), Int64(GetFPCHeapStatus.CurrHeapUsed));
end;

type
  { takes the script functions of a unit with their addresses }
  TTakingUnit = class(TDSUnit)
  public
    Names: TStringList;
    function Sub_0051A78C(const Decl: AnsiString; Proc: Pointer): TDSFunction; override;
  end;

var
  Answers: array[0..3] of Integer;

function TTakingUnit.Sub_0051A78C(const Decl: AnsiString; Proc: Pointer): TDSFunction;
begin
  Names.AddObject(Trim(Decl), TObject(Proc));
  Result := nil;
end;

procedure TakeAnswer(Index, Value: Integer); stdcall;
begin
  Answers[Index] := Value;
end;

procedure TTestScriptMem.TestScriptReadsTheCountOfADeletedList;
const
  { as _ai_ArmyJoin of the game: two armies are deleted, then their squad lists are asked for their count }
  Code = 'type TArmy = class'#13#10 +
    '  fCount : Integer;'#13#10 +
    '  fCapacity : Integer;'#13#10 +
    '  fRest : array [0..40] of Integer;'#13#10 +
    'end;'#13#10 +
    'var a, b : Pointer;'#13#10 +
    'begin'#13#10 +
    '  GetMem(a, 200);'#13#10 +
    '  FillMem(a, 200, 0);'#13#10 +
    '  GetMem(b, 200);'#13#10 +
    '  FillMem(b, 200, 0);'#13#10 +
    '  TArmy(b).fRest[5] := 55;'#13#10 +
    '  FreeMem(a);'#13#10 +
    '  FreeMem(b);'#13#10 +
    '  Answer(0, TArmy(b).fCount);'#13#10 +
    '  Answer(1, TArmy(b).fCapacity);'#13#10 +
    '  Answer(2, TArmy(b).fRest[5]);'#13#10 +
    '  Answer(3, TArmy(a).fCount);'#13#10 +
    'end';
var
  U: TTakingUnit;
  M: TDSManager;
  P: TDSProgram;
  I, N: Integer;
begin
  U := TTakingUnit.Create('test', [], nil);
  U.Names := TStringList.Create;
  M := TDSManager.Create('m', [], nil);
  try
    XDScriptStateMachine.RegisterUnit(U);
    N := 0;
    for I := 0 to U.Names.Count - 1 do
      if (Pos('procedure GetMem(', U.Names[I]) = 1) or (Pos('procedure FreeMem(', U.Names[I]) = 1) or
        (Pos('procedure FillMem(', U.Names[I]) = 1) then
      begin
        M.Sub_0051A78C(U.Names[I], Pointer(U.Names.Objects[I]));
        Inc(N);
      end;
    AssertEquals('the script functions', 3, N);
    M.Sub_0051A78C('procedure Answer(index: Integer; value: Integer)', @TakeAnswer);
    for I := 0 to 3 do
      Answers[I] := -1;
    P := M.Sub_00534F30(Code, Cardinal($180), '');
    AssertFalse('compiled: ' + M.F44.Text, M.F48);
    P.Sub_0051D464;
    P.Free;
    AssertEquals('count of the deleted army', 0, Answers[0]);
    AssertEquals('capacity', 0, Answers[1]);
    AssertEquals('another field', 55, Answers[2]);
    AssertEquals('count of the army deleted before', 0, Answers[3]);
  finally
    M.Free;
    U.Names.Free;
    U.Free;
  end;
end;

initialization
  RegisterTest(TTestScriptMem);
end.
