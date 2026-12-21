unit TestPathAndConsts;
{ The A* node list of the path finder (XPath: compare 0x85BC44 and sorted insert 0x85BD04, checked instruction by
  instruction against the game executable; path search must be identical for multiplayer) and the floating-point
  constants whose value differs between FPC and Delphi 7 (D7Consts; OSWGeometry's typed constants 0x8F4BD4..0x8F4C04
  and the literals compared with an 80-bit constant, e.g. 0x6B1401). Expected bits are those of the executable. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, Math, fpcunit, testregistry, XPathTypes, XPath, OSWGeometry, D7Consts;

type
  TTestPathAndConsts = class(TTestCase)
  private
    FSavedCW: Word;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestAStarCompare;
    procedure TestAStarSortedInsert;
    procedure TestD7Consts;
    procedure TestLiteralCompare;
    procedure TestGeometryConstants;
  end;

implementation

type
  TExtBits = array[0..9] of Byte;

function ExtHex(const X: Extended): string;
var
  B: TExtBits absolute X;
  I: Integer;
begin
  Result := '';
  for I := 9 downto 0 do
    Result := Result + IntToHex(B[I], 2);
end;

function SBits(S: Single): LongWord;
begin
  Result := PLongWord(@S)^;
end;

function DBits(D: Double): QWord;
begin
  Result := PQWord(@D)^;
end;

function Cell(Y, X: SmallInt; Cost: Integer): TXAStarCell;
begin
  FillChar(Result, SizeOf(Result), 0);
  Result.Y := Y;
  Result.X := X;
  Result.Cost := Cost;
end;

procedure TTestPathAndConsts.SetUp;
begin
  FSavedCW := Get8087CW;
  Set8087CW($133F);   { the game's control word }
end;

procedure TTestPathAndConsts.TearDown;
begin
  Set8087CW(FSavedCW);
end;

procedure TTestPathAndConsts.TestAStarCompare;
var
  L: TXAStarList;
  A, B: TXAStarCell;
begin
  L := TXAStarList.Create;
  try
    { lower cost + Chebyshev distance first }
    A := Cell(0, 0, 5);
    B := Cell(0, 0, 6);
    AssertTrue('f lower', L.Sub_0085BC44(@A, @B, 0, 0));
    AssertFalse('f higher', L.Sub_0085BC44(@B, @A, 0, 0));
    { equal f: the smaller distance first }
    A := Cell(2, 0, 5);
    B := Cell(3, 0, 4);
    AssertTrue('h lower', L.Sub_0085BC44(@A, @B, 0, 0));
    AssertFalse('h higher', L.Sub_0085BC44(@B, @A, 0, 0));
    { equal f and distance: the smaller |dy| + |dx| first }
    A := Cell(2, 0, 1);
    B := Cell(2, 2, 1);
    AssertTrue('manhattan lower', L.Sub_0085BC44(@A, @B, 0, 0));
    AssertFalse('manhattan higher', L.Sub_0085BC44(@B, @A, 0, 0));
    { full tie: not before }
    AssertFalse('tie', L.Sub_0085BC44(@A, @A, 0, 0));
    { GX pairs with Y, GY with X }
    A := Cell(3, 0, 1);
    B := Cell(0, 3, 1);
    AssertTrue('GX is the row', L.Sub_0085BC44(@A, @B, 3, 0));
    AssertFalse('GY is the column', L.Sub_0085BC44(@A, @B, 0, 3));
  finally
    L.Free;
  end;
end;

procedure TTestPathAndConsts.TestAStarSortedInsert;
var
  L: TXAStarList;
  C: array[0..4] of TXAStarCell;
begin
  L := TXAStarList.Create;
  L.OwnsItems := False;
  try
    C[0] := Cell(0, 0, 5);
    C[1] := Cell(0, 0, 3);
    C[2] := Cell(0, 0, 7);
    C[3] := Cell(0, 0, 3);
    C[4] := Cell(0, 0, 4);
    { the search inserts only while the current cell is still queued: the list is never empty here }
    L.Sub_0089DD90(TObject(@C[0]));
    L.Sub_0085BD04(@C[1], 0, 0);
    L.Sub_0085BD04(@C[2], 0, 0);
    L.Sub_0085BD04(@C[3], 0, 0);
    L.Sub_0085BD04(@C[4], 0, 0);
    AssertEquals('count', 5, L.Count);
    { equal keys go behind the ones already queued }
    AssertTrue('0', Pointer(L.List^[0]) = @C[1]);
    AssertTrue('1', Pointer(L.List^[1]) = @C[3]);
    AssertTrue('2', Pointer(L.List^[2]) = @C[4]);
    AssertTrue('3', Pointer(L.List^[3]) = @C[0]);
    AssertTrue('4', Pointer(L.List^[4]) = @C[2]);
  finally
    L.Free;
  end;
end;

procedure TTestPathAndConsts.TestD7Consts;
var
  S: Single;
  D: Double;
  X: Extended;
begin
  S := D7MaxSingle;
  AssertEquals('MaxSingle as Single', $7F7FC99E, SBits(S));
  S := -D7MaxSingle;
  AssertEquals('-MaxSingle as Single', $FF7FC99E, SBits(S));
  D := D7MaxSingle;
  AssertEquals('MaxSingle as Double', IntToHex($47EFF933C78CDFAD, 16), IntToHex(Int64(DBits(D)), 16));
  X := D7MaxSingle;
  AssertEquals('MaxSingle as Extended', '407EFFC99E3C66FD68D2', ExtHex(X));
  S := D7MinSingle;
  AssertEquals('MinSingle', 1, SBits(S));
  D := D7MaxDouble;
  AssertEquals('MaxDouble', IntToHex($7FEE42D130773B76, 16), IntToHex(Int64(DBits(D)), 16));
  D := D7MinDouble;
  AssertEquals('MinDouble', IntToHex(1, 16), IntToHex(Int64(DBits(D)), 16));
  X := D7MaxExtended;
  AssertEquals('MaxExtended', '7FFEECB12AED7F5875E1', ExtHex(X));
  { why FPC's Math names must not be used }
  S := Math.MaxSingle;
  AssertEquals('FPC MaxSingle differs', $7F7FFFFF, SBits(S));
end;

procedure TTestPathAndConsts.TestLiteralCompare;
var
  S: Single;
begin
  { the original compares the Single result with an 80-bit 3.4E38 (fld tbyte 0x6B1428): never reached }
  S := 3.4E38;
  AssertFalse('S >= 3.4E38', S >= 3.4E38);
  AssertTrue('S < 3.4E38', S < 3.4E38);
  S := -3.4E38;
  AssertFalse('S <= -3.4E38', S <= -3.4E38);
  AssertEquals('Pi', '4000C90FDAA22168C235', ExtHex(Pi));
  S := Pi / 2;
  AssertEquals('Pi / 2', $3FC90FDB, SBits(S));
end;

procedure TTestPathAndConsts.TestGeometryConstants;
begin
  { OSWGeometry typed constants, the Single bits of 0x8F4BD4..0x8F4C04 }
  AssertEquals('EPSILON', $000116C2, SBits(EPSILON));
  AssertEquals('EPSILON2', $0DA24260, SBits(EPSILON2));
  AssertEquals('cPI', $40490FDB, SBits(cPI));
  AssertEquals('cPIdiv180', $3C8EFA35, SBits(cPIdiv180));
  AssertEquals('c180divPI', $42652EE1, SBits(c180divPI));
  AssertEquals('c2PI', $40C90FDB, SBits(c2PI));
  AssertEquals('cPIdiv2', $3FC90FDB, SBits(cPIdiv2));
  AssertEquals('cPIdiv4', $3F490FDB, SBits(cPIdiv4));
  AssertEquals('c3PIdiv4', $4016CBE4, SBits(c3PIdiv4));
  AssertEquals('cInv2PI', $3E22F983, SBits(cInv2PI));
  AssertEquals('cInv360', $3B360B61, SBits(cInv360));
  AssertEquals('c180', $43340000, SBits(c180));
  AssertEquals('c360', $43B40000, SBits(c360));
end;

initialization
  RegisterTest(TTestPathAndConsts);
end.
