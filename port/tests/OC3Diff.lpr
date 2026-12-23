program OC3Diff;
{ Differential harness: calls pure routines of the original game exe (mapped by OC3DiffImage, never run as a
  program) and the port's routine of the same address on many inputs (edge cases + random with a fixed seed) and
  reports every difference bit-exactly. Win32 only (i386, Delphi register convention):
    python tools/port/build.py --diff
  The exe is read from OC3_ORIG_EXE or <OC3_GAME_DIR or .local/port/game>/cossacks_gog.exe; when it is
  missing the run is skipped (exit 0). Options: -n <count> inputs per routine (default 4000), -v all mismatches,
  -only <name part>, -show <n> (print the first n results of both sides), -cw <hex> (the x87 control word of both
  sides). Exit code 1 when a routine differs. The default control word $1372 lets NaN, infinity and a division by
  zero raise an exception, which is part of the result of a side; so it does not compare what happens after them.
  The running game has $127F: all exceptions masked, 53-bit precision. -seed <hex> gives other inputs, -part <k>/<n>
  takes every n-th routine from the k-th on. }

{$mode delphi}
{$asmmode intel}
{$apptype console}

uses
  OC3DiffImage, // first: maps the image before anything else grows into its range
  OC3DiffObj, // no message boxes from here on
  Interfaces, // LCL widgetset: the game units pull in LCL
  Windows, SysUtils, Math, ScktComp, XRecordPackage, XLan, XLanPublicServer, OSWPersistentClasses, OSWSerializer,
  XPattern, XMapGenerator, XMapCover, XGlobalMap, XManager, XStretchBrush, OSWVectorLists, debug, dsUnit, dsBase, OSWScene, OSWMisc, OSWCadencer, XStateMachine, XGameObject, XGroup, XPlayer, XProject, XRenderer,
  XMap, XTerrain, XGui, XProperty, XTrackPoint, XGameObjectsGrid, XRecordManager, XDMScript, XDScriptLan, XDScriptMisc, XAnimation, XWallConstructor, XCastleCollection,
  OSWVectorTypes, OSWGeometry, XMath, D7StrFloat, D7Val, D7Math, D7FloatStr, OC3Diag, OC3Random, XHash,
  D7StrUtils, ValueReader, OSWParticleFX, XSpacePartition, OSWUtils, OSWZipFile, ZLib, Classes, XColorTable,
  XCollisionMask, XWorld, XTopology, XPath, OSWPerlinNoise, OSWSpline, XLODProxyActor, XDateTimeManager, XCollisionInertia,
  dsCommon, XDScriptBehaviour, XDScriptCamera, XDScriptDebug, XDScriptEditor, XDScriptEnviroment, XDScriptGameObject,
  XDScriptGroup, XDScriptGui, XDScriptMap, XDScriptParser, XDScriptPlayer, XDScriptProject, XDScriptQueryMachine,
  XDScriptSound, XDScriptStateMachine, XDScriptUser, DSTypeClass,
  XTerrainData, XTerrainDataLite, XTerrainBorders, XHeightField;

const
  cHarnessCW = $133F; { the harness itself: all exceptions masked (printing a NaN input must not raise) }
  MaxItems = 24;
  cHangCode = $E0000077; { raised by a detour of a test: the routine does not come to an end }

var
  CallCW: Word = $1372;  { the control word around the calls of both sides (-cw) }
  SeedOption: LongWord = 0; { other inputs (-seed) }
  Part: Integer = 0;        { only every Parts-th routine, from the Part-th on (-part) }
  Parts: Integer = 1;

type
  TItem = record
    K: AnsiChar;  { s Single, d Double, e Extended, i Integer, b Byte }
    B: array[0..9] of Byte;
  end;

  TOut = record
    N: Integer;
    Items: array[0..MaxItems - 1] of TItem;
    Text: AnsiString;
    Exc: AnsiString;
    Trace: AnsiString;   { the log up to the exception; shown with a difference, not compared }
  end;

  TInp = record
    F: array[0..15] of Single;
    E: array[0..3] of Extended;
    I: array[0..3] of Integer;
    S: AnsiString;
  end;

  TRunProc = procedure(Side: Integer; var I: TInp; var O: TOut);
  { True: a known difference that is not a translation error (counted apart, see the report) }
  TKnownProc = function(const I: TInp; const O0, O1: TOut): Boolean;
  TGenProc = procedure(Index: Integer; var I: TInp);

  TTest = record
    Name: string;
    Addr: LongWord;
    NF, NE, NI: Integer;   { inputs to print }
    HasS: Boolean;
    Gen: TGenProc;
    Run: TRunProc;
    Port: Pointer;   { the port's routine of the generic kinds (R_K*) }
    Known: TKnownProc;
    Defect: string;  { set: the known differences of this test are an open error of the port, described here }
    Share: Integer;  { a scenario test: only every Share-th of the Count inputs (0: all) }
  end;

var
  Tests: array of TTest;
  GCur: ^TTest;
  Seed: LongWord;
  Count: Integer = 4000;
  Verbose: Boolean = False;
  CrowdSide: Integer = 0;
  PlaceRuns: Integer = 0;
  CrowdUnits: Integer = 0;
  FnsFilter: string = '';
  FnsRuns: Integer = 0;
  FnsFirst: Integer = 0;
  CrowdSeeds: Integer = 0;
  Show: Integer = 0;      { -show <n>: print the first n results of each routine (both sides) }
  Only: string = '';

{ ---- output collection ---- }

procedure PutB(var O: TOut; K: AnsiChar; const X; Size: Integer);
begin
  if O.N >= MaxItems then
    Exit;
  O.Items[O.N].K := K;
  FillChar(O.Items[O.N].B, SizeOf(O.Items[O.N].B), 0);
  Move(X, O.Items[O.N].B, Size);
  Inc(O.N);
end;

procedure PutS(var O: TOut; X: Single);
begin
  PutB(O, 's', X, 4);
end;

procedure PutE(var O: TOut; X: Extended);
begin
  PutB(O, 'e', X, 10);
end;

procedure PutI(var O: TOut; X: Integer);
begin
  PutB(O, 'i', X, 4);
end;

procedure PutBool(var O: TOut; X: Boolean);
var
  B: Byte;
begin
  B := Ord(X);
  PutB(O, 'b', B, 1);
end;

procedure PutV(var O: TOut; const V: TAffineVector);
begin
  PutS(O, V[0]);
  PutS(O, V[1]);
  PutS(O, V[2]);
end;

function SameOut(const A, B: TOut): Boolean;
var
  K: Integer;
begin
  Result := (A.N = B.N) and (A.Text = B.Text) and (A.Exc = B.Exc);
  if Result then
    for K := 0 to A.N - 1 do
      if (A.Items[K].K <> B.Items[K].K) or not CompareMem(@A.Items[K].B, @B.Items[K].B, 10) then
        Exit(False);
end;

function HexOf(const B: array of Byte; N: Integer): string;
var
  K: Integer;
begin
  Result := '';
  for K := N - 1 downto 0 do
    Result := Result + IntToHex(B[K], 2);
end;

function ItemStr(const It: TItem): string;
begin
  case It.K of
    's': Result := Format('%s(%s)', [HexOf(It.B, 4), FloatToStr(PSingle(@It.B)^)]);
    'd': Result := Format('%s(%s)', [HexOf(It.B, 8), FloatToStr(PDouble(@It.B)^)]);
    'e': Result := Format('%s(%s)', [HexOf(It.B, 10), FloatToStr(PExtended(@It.B)^)]);
    'i': Result := IntToStr(PInteger(@It.B)^);
    'b': Result := IntToStr(It.B[0]);
  else
    Result := '?';
  end;
end;

{ a text with the bytes out of printable ASCII as #hh }
function Esc(const S: AnsiString): string;
var
  K: Integer;
begin
  Result := '';
  for K := 1 to Length(S) do
    if (S[K] < ' ') or (S[K] > '~') or (S[K] = '#') then
      Result := Result + '#' + IntToHex(Ord(S[K]), 2)
    else
      Result := Result + string(S[K]);
end;

function OutStr(const O: TOut): string;
var
  K: Integer;
begin
  Result := '';
  for K := 0 to O.N - 1 do
    Result := Result + ' ' + ItemStr(O.Items[K]);
  if O.Text <> '' then
    Result := Result + ' "' + Esc(O.Text) + '"';
  if O.Exc <> '' then
    Result := Result + ' EXC ' + string(O.Exc);
end;

function InpStr(const T: TTest; const I: TInp): string;
var
  K: Integer;
  It: TItem;
begin
  Result := '';
  for K := 0 to T.NF - 1 do
  begin
    It.K := 's';
    FillChar(It.B, SizeOf(It.B), 0);
    Move(I.F[K], It.B, 4);
    Result := Result + ' ' + ItemStr(It);
  end;
  for K := 0 to T.NE - 1 do
  begin
    It.K := 'e';
    Move(I.E[K], It.B, 10);
    Result := Result + ' ' + ItemStr(It);
  end;
  for K := 0 to T.NI - 1 do
    Result := Result + ' ' + IntToStr(I.I[K]);
  if T.HasS then
    Result := Result + ' "' + Esc(I.S) + '"';
end;

{ ---- inputs ---- }

function Rnd: LongWord;
begin
  { xorshift32, fixed seed: the same inputs on every run }
  Seed := Seed xor (Seed shl 13);
  Seed := Seed xor (Seed shr 17);
  Seed := Seed xor (Seed shl 5);
  Result := Seed;
end;

function RndF(Lo, Hi: Double): Double;
begin
  Result := Lo + (Hi - Lo) * (Rnd / 4294967296.0);
end;

function BitsS(L: LongWord): Single;
begin
  Result := PSingle(@L)^;
end;

const
  EdgeBits: array[0..19] of LongWord = (
    $00000000, $80000000, $3F800000, $BF800000, $3F000000, $40000000, $C0000000, $00000001, $80000001,
    $007FFFFF, $00800000, $7F7FFFFF, $FF7FFFFF, $7F800000, $FF800000, $3EAAAAAB, $42C80000, $C2C80000,
    $33D6BF95, $4B7FFFFF);

{ a Single: edge values for the first indexes and now and then, otherwise mostly ordinary values }
function GenS(Index: Integer): Single;
var
  R: LongWord;
begin
  if Index < 40 then
    Exit(BitsS(EdgeBits[Rnd mod 20]));
  R := Rnd mod 100;
  if R < 4 then
    Result := BitsS(EdgeBits[Rnd mod 20])
  else if R < 8 then
    Result := BitsS(Rnd)                      { any bits, NaN and denormals included }
  else if R < 12 then
    Result := Round(RndF(-10, 10))            { small integers: equal and parallel cases }
  else if R < 50 then
    Result := RndF(-2, 2)
  else if R < 90 then
    Result := RndF(-1000, 1000)
  else
    Result := RndF(-1E7, 1E7);
end;

procedure GenSingles(Index: Integer; var I: TInp);
var
  K: Integer;
begin
  for K := 0 to High(I.F) do
    I.F[K] := GenS(Index);
  for K := 0 to 3 do
    case Rnd mod 4 of
      0: I.I[K] := Integer(Rnd mod 21) - 10;
      1: I.I[K] := Integer(Rnd mod 201) - 100;
      2: I.I[K] := Integer(Rnd mod 16);
    else
      I.I[K] := Integer(Rnd);
    end;
  { now and then the same points / zero length, the degenerate cases of the geometry }
  if Rnd mod 10 = 0 then
  begin
    I.F[3] := I.F[0];
    I.F[4] := I.F[1];
    I.F[5] := I.F[2];
  end;
  if Rnd mod 10 = 0 then
  begin
    I.F[6] := I.F[2];
    I.F[7] := I.F[3];
  end;
end;

{ ordinary values only (no NaN / INF / huge): routines whose degenerate inputs are not of interest }
procedure GenSinglesPlain(Index: Integer; var I: TInp);
var
  K: Integer;
begin
  for K := 0 to High(I.F) do
    case Rnd mod 4 of
      0: I.F[K] := Round(RndF(-10, 10));
      1: I.F[K] := RndF(-2, 2);
    else
      I.F[K] := RndF(-1000, 1000);
    end;
  if Rnd mod 8 = 0 then
  begin
    I.F[2] := I.F[0];
    I.F[3] := I.F[1];
  end;
end;

function GenExt(Index: Integer): Extended;
const
  EE: array[0..15] of Extended = (0, -0.0, 1, -1, 0.5, 2, 10, 1E-10, 1E10, 1E300, -1E300, 1E4000, 0.1, 3.5, -2.5,
    1E-4000);
var
  R: LongWord;
begin
  if Index < 40 then
    Exit(EE[Rnd mod 16]);
  R := Rnd mod 10;
  case R of
    0: Result := EE[Rnd mod 16];
    1: Result := Round(RndF(-100, 100));
    2, 3: Result := RndF(-5, 5);
    4, 5: Result := RndF(-1000, 1000);
    6: Result := RndF(-1, 1) * Power(10, Integer(Rnd mod 80) - 40);
    7: Result := Round(RndF(-100, 100)) + 0.5;
  else
    Result := RndF(-50, 50);
  end;
end;

procedure GenExts(Index: Integer; var I: TInp);
var
  K: Integer;
begin
  for K := 0 to 3 do
    I.E[K] := GenExt(Index);
  for K := 0 to 3 do
    case Rnd mod 4 of
      0: I.I[K] := Integer(Rnd mod 21) - 10;
      1: I.I[K] := Integer(Rnd mod 201) - 100;
      2: I.I[K] := Integer(Rnd mod 9000) - 4500;
    else
      I.I[K] := Integer(Rnd);
    end;
  if Rnd mod 6 = 0 then
    I.E[1] := I.E[0];
end;

{ number text: digits, signs, separators, exponents, blanks and junk }
procedure GenNumText(Index: Integer; var I: TInp);
const
  Pieces: array[0..23] of AnsiString = ('0', '1', '9', '12', '345', '.', '.', 'e', 'E', '+', '-', ' ', '00',
    '7', 'x', '$', 'e-', 'E+', '1e400', '99999999999', '2147483647', '2147483648', '-2147483648', '$7FFFFFFF');
var
  K, N: Integer;
begin
  I.S := '';
  N := 1 + Integer(Rnd mod 6);
  for K := 1 to N do
    I.S := I.S + Pieces[Rnd mod 24];
  if Rnd mod 3 = 0 then
    I.S := FloatToStr(RndF(-1E6, 1E6));
  if Rnd mod 5 = 0 then
    I.S := IntToStr(Integer(Rnd));
end;

{ ---- calls of the original ---- }

var
  DStrBuf: array[0..1023] of Byte;

{ a Delphi 7 AnsiString constant (ref count -1) of S; valid until the next call }
function DStr(const S: AnsiString): Pointer;
var
  L: Integer;
begin
  L := Length(S);
  if L = 0 then
    Exit(nil);
  if L > 1000 then
    L := 1000;
  PInteger(@DStrBuf[0])^ := -1;
  PInteger(@DStrBuf[4])^ := L;
  Move(PAnsiChar(S)^, DStrBuf[8], L);
  DStrBuf[8 + L] := 0;
  Result := @DStrBuf[8];
end;

{ the original routine with its argument in ST0 (and EAX), result in ST0 }
function CallST0(Addr: Pointer; EAXv: LongWord; X: Extended): Extended; assembler;
asm
  push ebx
  push esi
  push edi
  mov ebx, eax
  mov eax, edx
  fld tbyte ptr [X]
  call ebx
  pop edi
  pop esi
  pop ebx
end;

procedure ResetFPU(CW: Word);
begin
  asm
    fninit
  end;
  Set8087CW(CW);
  SetMXCSR($1F80);
end;

{ ---- the routines ---- }

type
  TOrigV3 = procedure(V: PAffineVector; X, Y, Z: Single);
  TOrigVVV = procedure(V1, V2, R: PAffineVector);
  TOrigCombine = procedure(V1, V2, R: PAffineVector; F1, F2: Single);
  TOrigDot = function(V1, V2: PAffineVector): Extended;
  TOrigNorm = procedure(V: PAffineVector);
  TOrigRot = procedure(V: PAffineVector; Alpha: Single);
  TOrigVVBool = function(A, B: PAffineVector): Boolean;
  TOrigLines = function(X, Y: PSingle; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean;
  TOrigCircle = function(X, Y: PSingle; X1, Y1, X2, Y2, X3, Y3: Single): Boolean;
  TOrigTextToFloat = function(Buffer: PAnsiChar; Value: Pointer; ValueType: Integer): Boolean;
  TOrigVal = function(S: Pointer; Code: PInteger): Integer;
  TOrigValExt = function(S: Pointer; Code: PInteger): Extended;
  TOrigIntPower = function(Base: Extended; Exponent: Integer): Extended;
  TOrigPower = function(Base, Exponent: Extended): Extended;
  TOrigSign = function(AValue: Double): ShortInt;
  TOrigSameValue = function(A, B, Epsilon: Extended): Boolean;
  TOrigFloatToText = function(Buffer: PAnsiChar; Value: Pointer; ValueType: Integer; Format, Precision,
    Digits: Integer): Integer;

function V3(const I: TInp; K: Integer): TAffineVector;
begin
  Result[0] := I.F[K];
  Result[1] := I.F[K + 1];
  Result[2] := I.F[K + 2];
end;

procedure R_4A2144(Side: Integer; var I: TInp; var O: TOut);
var
  V: TAffineVector;
begin
  FillChar(V, SizeOf(V), $CC);
  if Side = 0 then
    TOrigV3(OA($4A2144))(@V, I.F[0], I.F[1], I.F[2])
  else
    Sub_004A2144(V, I.F[0], I.F[1], I.F[2]);
  PutV(O, V);
end;

procedure R_4A2504(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then
    TOrigVVV(OA($4A2504))(@A, @B, @R)
  else
    Sub_004A2504(A, B, R);
  PutV(O, R);
end;

procedure R_4A27D0(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then
    TOrigCombine(OA($4A27D0))(@A, @B, @R, I.F[6], I.F[7])
  else
    R := Sub_004A27D0(A, B, I.F[6], I.F[7]);
  PutV(O, R);
end;

procedure R_4A29D0(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TAffineVector;
  E: Extended;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  if Side = 0 then
    E := TOrigDot(OA($4A29D0))(@A, @B)
  else
    E := Sub_004A29D0(A, B);
  PutE(O, E);
end;

procedure R_4A328C(Side: Integer; var I: TInp; var O: TOut);
var
  A: TAffineVector;
begin
  A := V3(I, 0);
  if Side = 0 then
    TOrigNorm(OA($4A328C))(@A)
  else
    Sub_004A328C(A);
  PutV(O, A);
end;

procedure R_4A3B9C(Side: Integer; var I: TInp; var O: TOut);
var
  A: TAffineVector;
begin
  A := V3(I, 0);
  if Side = 0 then
    TOrigRot(OA($4A3B9C))(@A, I.F[3])
  else
    Sub_004A3B9C(A, I.F[3]);
  PutV(O, A);
end;

procedure R_50FD4C(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TAffineVector;
  R: Boolean;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  if Rnd mod 2 = 0 then
    B[1] := A[1] + I.F[6] * 1E-5;
  if Side = 0 then
    R := TOrigVVBool(OA($50FD4C))(@A, @B)
  else
    R := Sub_0050FD4C(A, B);
  PutBool(O, R);
end;

procedure R_50E24C(Side: Integer; var I: TInp; var O: TOut);
var
  X, Y: Single;
  R: Boolean;
begin
  X := -7;
  Y := -9;
  if Side = 0 then
    R := TOrigLines(OA($50E24C))(@X, @Y, I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5], I.F[6], I.F[7])
  else
    R := Sub_0050E24C(X, Y, I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5], I.F[6], I.F[7]);
  PutBool(O, R);
  PutS(O, X);
  PutS(O, Y);
end;

procedure R_510C60(Side: Integer; var I: TInp; var O: TOut);
var
  X, Y: Single;
  R: Boolean;
begin
  X := -7;
  Y := -9;
  if Side = 0 then
    R := TOrigCircle(OA($510C60))(@X, @Y, I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5])
  else
    R := Sub_00510C60(X, Y, I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5]);
  PutBool(O, R);
  PutS(O, X);
  PutS(O, Y);
end;

procedure R_510D6C(Side: Integer; var I: TInp; var O: TOut);
var
  X, Y: Single;
  R: Boolean;
begin
  X := -7;
  Y := -9;
  if Side = 0 then
    R := TOrigCircle(OA($510D6C))(@X, @Y, I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5])
  else
    R := Sub_00510D6C(X, Y, I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5]);
  PutBool(O, R);
  PutS(O, X);
  PutS(O, Y);
end;

type
  TOrigDet = function(X1, Y1, X2, Y2: Single): Extended;
  TOrigLinesS = function(Strict: Boolean; X, Y: PSingle; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean;

procedure R_50DFE0(Side: Integer; var I: TInp; var O: TOut);
var
  E: Extended;
begin
  if Side = 0 then
    E := TOrigDet(OA($50DFE0))(I.F[0], I.F[1], I.F[2], I.F[3])
  else
    E := Sub_0050DFE0(I.F[0], I.F[1], I.F[2], I.F[3]);
  PutE(O, E);
end;

procedure RunLines(Addr: LongWord; Side: Integer; var I: TInp; var O: TOut);
var
  X, Y: Single;
  R: Boolean;
begin
  X := -7;
  Y := -9;
  if Side = 0 then
    R := TOrigLines(OA(Addr))(@X, @Y, I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5], I.F[6], I.F[7])
  else
    case Addr of
      $50DFF8: R := Sub_0050DFF8(X, Y, I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5], I.F[6], I.F[7]);
      $50E164: R := Sub_0050E164(X, Y, I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5], I.F[6], I.F[7]);
      $50E43C: R := Sub_0050E43C(X, Y, I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5], I.F[6], I.F[7]);
    else
      R := False;
    end;
  PutBool(O, R);
  PutS(O, X);
  PutS(O, Y);
end;

procedure R_50DFF8(Side: Integer; var I: TInp; var O: TOut);
begin
  RunLines($50DFF8, Side, I, O);
end;

procedure R_50E164(Side: Integer; var I: TInp; var O: TOut);
begin
  RunLines($50E164, Side, I, O);
end;

procedure R_50E43C(Side: Integer; var I: TInp; var O: TOut);
begin
  RunLines($50E43C, Side, I, O);
end;

procedure R_50E4D0(Side: Integer; var I: TInp; var O: TOut);
var
  X, Y: Single;
  R, St: Boolean;
begin
  X := -7;
  Y := -9;
  St := Rnd mod 2 = 0;
  if Side = 0 then
    R := TOrigLinesS(OA($50E4D0))(St, @X, @Y, I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5], I.F[6], I.F[7])
  else
    R := Sub_0050E4D0(St, X, Y, I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5], I.F[6], I.F[7]);
  PutBool(O, St);
  PutBool(O, R);
  PutS(O, X);
  PutS(O, Y);
end;

{ ---- generic kinds: one original signature (Delphi register convention, records by reference, a record result
  through the hidden pointer after the declared parameters) and the port's routine of the same address ---- }

type
  OVVE = function(A, B: Pointer): Extended;
  OVE = function(A: Pointer): Extended;
  OVVR = procedure(A, B, R: Pointer);
  OV = procedure(A: Pointer);
  OVF = procedure(A: Pointer; F: Single);
  OVRF = procedure(A, R: Pointer; F: Single);
  OVVRF = procedure(A, B, R: Pointer; F: Single);
  OSSE = function(X, Y: Single): Extended;
  OSSSE = function(X, Y, Z: Single): Extended;
  OVVB = function(A, B: Pointer): Boolean;
  OVB = function(A: Pointer): Boolean;

  PVVE = function(const A, B: TAffineVector): Extended;
  PQQE = function(const A, B: TVector): Extended;
  PVE = function(const A: TAffineVector): Extended;
  PQE = function(const A: TVector): Extended;
  PVVV = function(const A, B: TAffineVector): TAffineVector;
  PVVvarV = procedure(const A, B: TAffineVector; var R: TAffineVector);
  PVarV = procedure(var V: TAffineVector);
  PVarQ = procedure(var V: TVector);
  PVarVF = procedure(var V: TAffineVector; const F: Single);
  PVFV = function(const V: TAffineVector; const F: Single): TAffineVector;
  PVVFV = function(const A, B: TAffineVector; const F: Single): TAffineVector;
  PSSE = function(const X, Y: Single): Extended;
  PSSS = function(const X, Y: Single): Single;
  PSSSE = function(const X, Y, Z: Single): Extended;
  PSSSS = function(const X, Y, Z: Single): Single;
  PVVB = function(const A, B: TAffineVector): Boolean;
  PQQB = function(const A, B: TVector): Boolean;
  PVB = function(const A: TAffineVector): Boolean;

function Q4(const I: TInp; K: Integer): TVector;
begin
  Result[0] := I.F[K];
  Result[1] := I.F[K + 1];
  Result[2] := I.F[K + 2];
  Result[3] := I.F[K + 3];
end;

procedure PutQ(var O: TOut; const V: TVector);
begin
  PutS(O, V[0]);
  PutS(O, V[1]);
  PutS(O, V[2]);
  PutS(O, V[3]);
end;

procedure R_KVVE(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  if Side = 0 then
    PutE(O, OVVE(OA(GCur^.Addr))(@A, @B))
  else
    PutE(O, PVVE(GCur^.Port)(A, B));
end;

procedure R_KQQE(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  if Side = 0 then
    PutE(O, OVVE(OA(GCur^.Addr))(@A, @B))
  else
    PutE(O, PQQE(GCur^.Port)(A, B));
end;

procedure R_KVE(Side: Integer; var I: TInp; var O: TOut);
var
  A: TAffineVector;
begin
  A := V3(I, 0);
  if Side = 0 then
    PutE(O, OVE(OA(GCur^.Addr))(@A))
  else
    PutE(O, PVE(GCur^.Port)(A));
end;

procedure R_KQE(Side: Integer; var I: TInp; var O: TOut);
var
  A: TVector;
begin
  A := Q4(I, 0);
  if Side = 0 then
    PutE(O, OVE(OA(GCur^.Addr))(@A))
  else
    PutE(O, PQE(GCur^.Port)(A));
end;

procedure R_KVVV(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then
    OVVR(OA(GCur^.Addr))(@A, @B, @R)
  else
    R := PVVV(GCur^.Port)(A, B);
  PutV(O, R);
end;

procedure R_KVVvarV(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then
    OVVR(OA(GCur^.Addr))(@A, @B, @R)
  else
    PVVvarV(GCur^.Port)(A, B, R);
  PutV(O, R);
end;

procedure R_KVarV(Side: Integer; var I: TInp; var O: TOut);
var
  A: TAffineVector;
begin
  A := V3(I, 0);
  if Side = 0 then
    OV(OA(GCur^.Addr))(@A)
  else
    PVarV(GCur^.Port)(A);
  PutV(O, A);
end;

procedure R_KVarQ(Side: Integer; var I: TInp; var O: TOut);
var
  A: TVector;
begin
  A := Q4(I, 0);
  if Side = 0 then
    OV(OA(GCur^.Addr))(@A)
  else
    PVarQ(GCur^.Port)(A);
  PutQ(O, A);
end;

procedure R_KVarVF(Side: Integer; var I: TInp; var O: TOut);
var
  A: TAffineVector;
begin
  A := V3(I, 0);
  if Side = 0 then
    OVF(OA(GCur^.Addr))(@A, I.F[3])
  else
    PVarVF(GCur^.Port)(A, I.F[3]);
  PutV(O, A);
end;

procedure R_KVFV(Side: Integer; var I: TInp; var O: TOut);
var
  A, R: TAffineVector;
begin
  A := V3(I, 0);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then
    OVRF(OA(GCur^.Addr))(@A, @R, I.F[3])
  else
    R := PVFV(GCur^.Port)(A, I.F[3]);
  PutV(O, R);
end;

procedure R_KVVFV(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then
    OVVRF(OA(GCur^.Addr))(@A, @B, @R, I.F[6])
  else
    R := PVVFV(GCur^.Port)(A, B, I.F[6]);
  PutV(O, R);
end;

procedure R_KSSE(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then
    PutE(O, OSSE(OA(GCur^.Addr))(I.F[0], I.F[1]))
  else
    PutE(O, PSSE(GCur^.Port)(I.F[0], I.F[1]));
end;

{ a Single result: the original leaves it in ST0 after FLD dword, compared as the 80-bit value }
procedure R_KSSS(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then
    PutE(O, OSSE(OA(GCur^.Addr))(I.F[0], I.F[1]))
  else
    PutE(O, PSSS(GCur^.Port)(I.F[0], I.F[1]));
end;

procedure R_KSSSE(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then
    PutE(O, OSSSE(OA(GCur^.Addr))(I.F[0], I.F[1], I.F[2]))
  else
    PutE(O, PSSSE(GCur^.Port)(I.F[0], I.F[1], I.F[2]));
end;

procedure R_KSSSS(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then
    PutE(O, OSSSE(OA(GCur^.Addr))(I.F[0], I.F[1], I.F[2]))
  else
    PutE(O, PSSSS(GCur^.Port)(I.F[0], I.F[1], I.F[2]));
end;

procedure R_KVVB(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  if Side = 0 then
    PutBool(O, OVVB(OA(GCur^.Addr))(@A, @B))
  else
    PutBool(O, PVVB(GCur^.Port)(A, B));
end;

procedure R_KQQB(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  if Rnd mod 3 = 0 then
    B := A;
  if Side = 0 then
    PutBool(O, OVVB(OA(GCur^.Addr))(@A, @B))
  else
    PutBool(O, PQQB(GCur^.Port)(A, B));
end;

procedure R_KVB(Side: Integer; var I: TInp; var O: TOut);
var
  A: TAffineVector;
begin
  A := V3(I, 0);
  if Rnd mod 3 = 0 then
    FillChar(A, SizeOf(A), 0);
  if Side = 0 then
    PutBool(O, OVB(OA(GCur^.Addr))(@A))
  else
    PutBool(O, PVB(GCur^.Port)(A));
end;

type
  TVec2 = TVector2f;
  OIIE = function(A, B: Integer; X, Y: Single): Extended;
  OIII = function(A, B, C: Integer): Integer;
  OS6B = function(A, B, C, D, E, F: Single): Boolean;
  OS5B = function(A, B, C, D, E: Single): Boolean;
  OSSI = function(A, B: Single): Integer;
  OSSSB = function(A, B, C: Single): Boolean;
  OVVFB = function(A, B: Pointer; F: Single): Boolean;
  ORF = procedure(R: Pointer; F: Single);
  OQ4E = function(A, B, C, D: Pointer): Extended;
  OQ4SSE = function(A, B, C, D: Pointer; X, Y: Single): Extended;
  OQ4SSI = function(A, B, C, D: Pointer; X, Y: Single): Integer;

  PVVS = function(const A, B: TAffineVector): Single;
  PVS = function(const A: TAffineVector): Single;
  PQQvarQ = procedure(const A, B: TVector; var R: TVector);
  PFV = function(Angle: Single): TAffineVector;
  PVarVF2 = procedure(var V: TAffineVector; F: Single);
  PS6B = function(A, B, C, D, E, F: Single): Boolean;
  PS5B = function(A, B, C, D, E: Single): Boolean;
  PSSI = function(A, B: Single): LongInt;
  PSSS2 = function(A, B: Single): Single;
  PSSSB = function(A, B, C: Single): Boolean;
  PIISS = function(A, B: LongInt; X, Y: Single): Single;
  PIII = function(A, B, C: LongInt): LongInt;
  PII = function(A, B: LongInt): LongInt;
  PIIIB = function(A, B, C: LongInt): Boolean;
  PVVFB = function(const A, B: TAffineVector; Epsilon: Single): Boolean;
  P2S = function(const V, W: TVec2): Single;
  P1S = function(const V: TVec2): Single;
  PVar2F = procedure(var V: TVec2; Factor: Single);
  PQ4S = function(A, B, C, D: TAffineVector): Single;
  PQ4SSS = function(A, B, C, D: TAffineVector; X, Y: Single): Single;
  PQ4SSI = function(A, B, C, D: TAffineVector; X, Y: Single): LongInt;

procedure R_KVVS(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  if Side = 0 then
    PutE(O, OVVE(OA(GCur^.Addr))(@A, @B))
  else
    PutE(O, PVVS(GCur^.Port)(A, B));
end;

procedure R_KVS(Side: Integer; var I: TInp; var O: TOut);
var
  A: TAffineVector;
begin
  A := V3(I, 0);
  if Side = 0 then
    PutE(O, OVE(OA(GCur^.Addr))(@A))
  else
    PutE(O, PVS(GCur^.Port)(A));
end;

procedure R_KQQvarQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then
    OVVR(OA(GCur^.Addr))(@A, @B, @R)
  else
    PQQvarQ(GCur^.Port)(A, B, R);
  PutQ(O, R);
end;

procedure R_KFV(Side: Integer; var I: TInp; var O: TOut);
var
  R: TAffineVector;
begin
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then
    ORF(OA(GCur^.Addr))(@R, I.F[0])
  else
    R := PFV(GCur^.Port)(I.F[0]);
  PutV(O, R);
end;

procedure R_KVarVF2(Side: Integer; var I: TInp; var O: TOut);
var
  A: TAffineVector;
begin
  A := V3(I, 0);
  if Side = 0 then
    OVF(OA(GCur^.Addr))(@A, I.F[3])
  else
    PVarVF2(GCur^.Port)(A, I.F[3]);
  PutV(O, A);
end;

procedure R_KS6B(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then
    PutBool(O, OS6B(OA(GCur^.Addr))(I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5]))
  else
    PutBool(O, PS6B(GCur^.Port)(I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5]));
end;

procedure R_KS5B(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then
    PutBool(O, OS5B(OA(GCur^.Addr))(I.F[0], I.F[1], I.F[2], I.F[3], I.F[4]))
  else
    PutBool(O, PS5B(GCur^.Port)(I.F[0], I.F[1], I.F[2], I.F[3], I.F[4]));
end;

procedure R_KSSI(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then
    PutI(O, OSSI(OA(GCur^.Addr))(I.F[0], I.F[1]))
  else
    PutI(O, PSSI(GCur^.Port)(I.F[0], I.F[1]));
end;

procedure R_KSSS2(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then
    PutE(O, OSSE(OA(GCur^.Addr))(I.F[0], I.F[1]))
  else
    PutE(O, PSSS2(GCur^.Port)(I.F[0], I.F[1]));
end;

procedure R_KSSSB(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then
    PutBool(O, OSSSB(OA(GCur^.Addr))(I.F[0], I.F[1], I.F[2]))
  else
    PutBool(O, PSSSB(GCur^.Port)(I.F[0], I.F[1], I.F[2]));
end;

procedure R_KIISS(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then
    PutE(O, OIIE(OA(GCur^.Addr))(I.I[0], I.I[1], I.F[0], I.F[1]))
  else
    PutE(O, PIISS(GCur^.Port)(I.I[0], I.I[1], I.F[0], I.F[1]));
end;

{ the original returns AL only (a Byte result, the rest of EAX is an address); masks 0..15 (the port's table) }
procedure R_KIIByte(Side: Integer; var I: TInp; var O: TOut);
begin
  I.I[0] := I.I[0] and 15;
  if Side = 0 then
    PutI(O, Byte(OIII(OA(GCur^.Addr))(I.I[0], I.I[1], 0)))
  else
    PutI(O, Byte(PII(GCur^.Port)(I.I[0], I.I[1])));
end;

procedure R_KIII(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then
    PutI(O, OIII(OA(GCur^.Addr))(I.I[0], I.I[1], I.I[2]))
  else
    PutI(O, PIII(GCur^.Port)(I.I[0], I.I[1], I.I[2]));
end;

procedure R_KII(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then
    PutI(O, OIII(OA(GCur^.Addr))(I.I[0], I.I[1], 0))
  else
    PutI(O, PII(GCur^.Port)(I.I[0], I.I[1]));
end;

procedure R_KIIIB(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then
    PutBool(O, Byte(OIII(OA(GCur^.Addr))(I.I[0], I.I[1], I.I[2])) <> 0)
  else
    PutBool(O, PIIIB(GCur^.Port)(I.I[0], I.I[1], I.I[2]));
end;

procedure R_KVVFB(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  if Rnd mod 2 = 0 then
    B[0] := A[0] + I.F[7] * 1E-3;
  if Side = 0 then
    PutBool(O, OVVFB(OA(GCur^.Addr))(@A, @B, I.F[6]))
  else
    PutBool(O, PVVFB(GCur^.Port)(A, B, I.F[6]));
end;

procedure R_K2S(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TVec2;
begin
  A[0] := I.F[0];
  A[1] := I.F[1];
  B[0] := I.F[2];
  B[1] := I.F[3];
  if Side = 0 then
    PutE(O, OVVE(OA(GCur^.Addr))(@A, @B))
  else
    PutE(O, P2S(GCur^.Port)(A, B));
end;

procedure R_K1S(Side: Integer; var I: TInp; var O: TOut);
var
  A: TVec2;
begin
  A[0] := I.F[0];
  A[1] := I.F[1];
  if Side = 0 then
    PutE(O, OVE(OA(GCur^.Addr))(@A))
  else
    PutE(O, P1S(GCur^.Port)(A));
end;

procedure R_KVar2F(Side: Integer; var I: TInp; var O: TOut);
var
  A: TVec2;
begin
  A[0] := I.F[0];
  A[1] := I.F[1];
  if Side = 0 then
    OVF(OA(GCur^.Addr))(@A, I.F[2])
  else
    PVar2F(GCur^.Port)(A, I.F[2]);
  PutS(O, A[0]);
  PutS(O, A[1]);
end;

procedure R_KQ4S(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C, D: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  C := V3(I, 6);
  D := V3(I, 9);
  if Side = 0 then
    PutE(O, OQ4E(OA(GCur^.Addr))(@A, @B, @C, @D))
  else
    PutE(O, PQ4S(GCur^.Port)(A, B, C, D));
end;

procedure R_KQ4SSS(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C, D: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  C := V3(I, 6);
  D := V3(I, 9);
  if Side = 0 then
    PutE(O, OQ4SSE(OA(GCur^.Addr))(@A, @B, @C, @D, I.F[12], I.F[13]))
  else
    PutE(O, PQ4SSS(GCur^.Port)(A, B, C, D, I.F[12], I.F[13]));
end;

procedure R_KQ4SSI(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C, D: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  C := V3(I, 6);
  D := V3(I, 9);
  if Side = 0 then
    PutI(O, OQ4SSI(OA(GCur^.Addr))(@A, @B, @C, @D, I.F[12], I.F[13]))
  else
    PutI(O, PQ4SSI(GCur^.Port)(A, B, C, D, I.F[12], I.F[13]));
end;

{ ---- System.Random (RandSeed 0x8F2008) and XHash MD5 (objects and strings of the original: its memory manager
  record 0x8F2044 points at this program's heap, see SetOrigGlobals) ---- }

type
  TOrigRandInt = function(Range: Integer): Integer;
  TOrigRandExt = function: Extended;
  TOrigMD5Str = procedure(S: Pointer; var R: Pointer);

procedure R_RandInt(Side: Integer; var I: TInp; var O: TOut);
var
  R: Integer;
begin
  if Side = 0 then
  begin
    PInteger(OA($8F2008))^ := I.I[0];
    R := TOrigRandInt(OA($403A0C))(I.I[1]);
    PutI(O, R);
    PutI(O, PInteger(OA($8F2008))^);
  end
  else
  begin
    OC3Random.RandSeed := I.I[0];
    R := OC3Random.Random(I.I[1]);
    PutI(O, R);
    PutI(O, OC3Random.RandSeed);
  end;
end;

procedure R_RandExt(Side: Integer; var I: TInp; var O: TOut);
var
  R: Extended;
begin
  if Side = 0 then
  begin
    PInteger(OA($8F2008))^ := I.I[0];
    R := TOrigRandExt(OA($403A28))();
    PutE(O, R);
    PutI(O, PInteger(OA($8F2008))^);
  end
  else
  begin
    OC3Random.RandSeed := I.I[0];
    R := OC3Random.Random;
    PutE(O, R);
    PutI(O, OC3Random.RandSeed);
  end;
end;

procedure GenText(Index: Integer; var I: TInp);
var
  K, N: Integer;
begin
  N := Integer(Rnd mod 8);
  case N of
    0: N := 0;
    1..5: N := Integer(Rnd mod 70);
  else
    N := Integer(Rnd mod 300);
  end;
  SetLength(I.S, N);
  for K := 1 to N do
    if Rnd mod 2 = 0 then
      I.S[K] := AnsiChar(32 + Rnd mod 95)
    else
      I.S[K] := AnsiChar(Rnd and $FF);
end;

procedure R_MD5Str(Side: Integer; var I: TInp; var O: TOut);
var
  R: Pointer;
begin
  if Side = 0 then
  begin
    R := nil;
    TOrigMD5Str(OA($6BE484))(DStr(I.S), R);
    if R <> nil then
      SetString(O.Text, PAnsiChar(R), PInteger(PAnsiChar(R) - 4)^);
  end
  else
    O.Text := Sub_006BE484(I.S);
end;

{ ---- generic kinds, part 3: scalars, matrices, planes, quaternions of OSWGeometry ---- }

type
  OSE = function(X: Single): Extended;
  OSI = function(X: Single): Integer;
  OEE = function(X: Extended): Extended;
  OS9E = function(A1, A2, A3, B1, B2, B3, C1, C2, C3: Single): Extended;
  OSinCos = procedure(S, C: Pointer; Theta: Single);
  OSinCosR = procedure(S, C: Pointer; Theta, Radius: Single);
  ORSS = procedure(R: Pointer; A, B: Single);
  OVVVR = procedure(A, B, C: Pointer; R: Pointer);
  OVVVE = function(A, B, C: Pointer): Extended;
  OVVVB = function(A, B, C: Pointer): Boolean;
  OVVVVE = function(A, B, C, D: Pointer): Extended;
  OVR = procedure(A, R: Pointer);

  PSEc = function(const X: Single): Extended;
  PSSc = function(const X: Single): Single;
  PSIc = function(const X: Single): Integer;
  PEEc = function(const X: Extended): Extended;
  PSSSBc = function(const X, A, B: Single): Boolean;
  PIIc = function(const A, B: Integer): Integer;
  PIIIc = function(const A, B, C: Integer): Integer;
  PS9S = function(const A1, A2, A3, B1, B2, B3, C1, C2, C3: Single): Single;
  PSinCos = procedure(const Theta: Single; var Sine, Cosine: Single);
  PSinCosR = procedure(const Theta, Radius: Single; var Sine, Cosine: Single);
  PSSM = function(const Sine, Cosine: Single): TMatrix;
  PVFM = function(const Axis: TAffineVector; const Angle: Single): TMatrix;
  PQFM = function(const Axis: TVector; const Angle: Single): TMatrix;
  PMMvarM = procedure(const M1, M2: TMatrix; var MR: TMatrix);
  PQMQ = function(const V: TVector; const M: TMatrix): TVector;
  PVMV = function(const V: TAffineVector; const M: TMatrix): TAffineVector;
  PvarVVM = procedure(var VR: TAffineVector; const V: TAffineVector; const M: TMatrix);
  PMS = function(const M: TMatrix): Single;
  PvarM = procedure(var M: TMatrix);
  PvarMF = procedure(var M: TMatrix; const Factor: Single);
  PMM = function(const M: TMatrix): TMatrix;
  PVVVvarV = procedure(const P1, P2, P3: TAffineVector; var VR: TAffineVector);
  PQQQvarV = procedure(const P1, P2, P3: TVector; var VR: TAffineVector);
  PVVVQ = function(const P1, P2, P3: TAffineVector): THmgPlane;
  PQVE = function(const Plane: THmgPlane; const Point: TAffineVector): Extended;
  PQQE2 = function(const Plane: THmgPlane; const Point: TVector): Extended;
  PQVS = function(const Plane: THmgPlane; const Point: TAffineVector): Single;
  PVVVS = function(const A, B, C: TAffineVector): Single;
  PVVVB = function(const A, B, C: TAffineVector): Boolean;
  PVVVV = function(const A, B, C: TAffineVector): TAffineVector;
  PVVVVS = function(const A, B, C, D: TAffineVector): Single;
  PQuQuQu = function(const QL, QR: TQuaternion): TQuaternion;
  PQuM = function(Q: TQuaternion): TMatrix;
  PFVQu = function(const Angle: Single; const Axis: TAffineVector): TQuaternion;
  PQuQuFQu = function(const QStart, QEnd: TQuaternion; const T: Single): TQuaternion;
  PQuS = function(const Q: TQuaternion): Single;
  PvarQu = procedure(var Q: TQuaternion);

function M16(const I: TInp; Shift: Integer): TMatrix;
var
  K: Integer;
begin
  for K := 0 to 15 do
    Result[K div 4][K mod 4] := I.F[(K * 7 + Shift) mod 16];
end;

procedure PutM(var O: TOut; const M: TMatrix);
var
  K: Integer;
begin
  for K := 0 to 15 do
    PutS(O, M[K div 4][K mod 4]);
end;

function Qu(const I: TInp; K: Integer): TQuaternion;
begin
  Result.ImagPart := V3(I, K);
  Result.RealPart := I.F[K + 3];
end;

procedure PutQu(var O: TOut; const Q: TQuaternion);
begin
  PutV(O, Q.ImagPart);
  PutS(O, Q.RealPart);
end;

procedure R_KSE(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutE(O, OSE(OA(GCur^.Addr))(I.F[0])) else PutE(O, PSEc(GCur^.Port)(I.F[0]));
end;

procedure R_KSS1(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutE(O, OSE(OA(GCur^.Addr))(I.F[0])) else PutE(O, PSSc(GCur^.Port)(I.F[0]));
end;

procedure R_KSI(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutI(O, OSI(OA(GCur^.Addr))(I.F[0])) else PutI(O, PSIc(GCur^.Port)(I.F[0]));
end;

procedure R_KEE(Side: Integer; var I: TInp; var O: TOut);
var
  E: Extended;
begin
  E := I.F[0];
  if Side = 0 then PutE(O, OEE(OA(GCur^.Addr))(E)) else PutE(O, PEEc(GCur^.Port)(E));
end;

procedure R_KSSSBc(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutBool(O, OSSSB(OA(GCur^.Addr))(I.F[0], I.F[1], I.F[2]))
  else PutBool(O, PSSSBc(GCur^.Port)(I.F[0], I.F[1], I.F[2]));
end;

procedure R_KIIc(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutI(O, OIII(OA(GCur^.Addr))(I.I[0], I.I[1], 0)) else PutI(O, PIIc(GCur^.Port)(I.I[0], I.I[1]));
end;

procedure R_KIIIc(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutI(O, OIII(OA(GCur^.Addr))(I.I[0], I.I[1], I.I[2]))
  else PutI(O, PIIIc(GCur^.Port)(I.I[0], I.I[1], I.I[2]));
end;

procedure R_KS9S(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then
    PutE(O, OS9E(OA(GCur^.Addr))(I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5], I.F[6], I.F[7], I.F[8]))
  else
    PutE(O, PS9S(GCur^.Port)(I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5], I.F[6], I.F[7], I.F[8]));
end;

procedure R_KSinCos(Side: Integer; var I: TInp; var O: TOut);
var
  Sn, Cs: Single;
begin
  Sn := -7;
  Cs := -9;
  if Side = 0 then OSinCos(OA(GCur^.Addr))(@Sn, @Cs, I.F[0]) else PSinCos(GCur^.Port)(I.F[0], Sn, Cs);
  PutS(O, Sn);
  PutS(O, Cs);
end;

procedure R_KSinCosR(Side: Integer; var I: TInp; var O: TOut);
var
  Sn, Cs: Single;
begin
  Sn := -7;
  Cs := -9;
  if Side = 0 then OSinCosR(OA(GCur^.Addr))(@Sn, @Cs, I.F[0], I.F[1]) else PSinCosR(GCur^.Port)(I.F[0], I.F[1], Sn, Cs);
  PutS(O, Sn);
  PutS(O, Cs);
end;

procedure R_KSSM(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
begin
  FillChar(M, SizeOf(M), $CC);
  if Side = 0 then ORSS(OA(GCur^.Addr))(@M, I.F[0], I.F[1]) else M := PSSM(GCur^.Port)(I.F[0], I.F[1]);
  PutM(O, M);
end;

procedure R_KVFM(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
  A: TAffineVector;
begin
  A := V3(I, 0);
  FillChar(M, SizeOf(M), $CC);
  if Side = 0 then OVRF(OA(GCur^.Addr))(@A, @M, I.F[3]) else M := PVFM(GCur^.Port)(A, I.F[3]);
  PutM(O, M);
end;

procedure R_KQFM(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
  A: TVector;
begin
  A := Q4(I, 0);
  FillChar(M, SizeOf(M), $CC);
  if Side = 0 then OVRF(OA(GCur^.Addr))(@A, @M, I.F[4]) else M := PQFM(GCur^.Port)(A, I.F[4]);
  PutM(O, M);
end;

procedure R_KMMvarM(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TMatrix;
begin
  A := M16(I, 0);
  B := M16(I, 5);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVR(OA(GCur^.Addr))(@A, @B, @R) else PMMvarM(GCur^.Port)(A, B, R);
  PutM(O, R);
end;

procedure R_KQMQ(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
  V, R: TVector;
begin
  M := M16(I, 0);
  V := Q4(I, 3);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVR(OA(GCur^.Addr))(@V, @M, @R) else R := PQMQ(GCur^.Port)(V, M);
  PutQ(O, R);
end;

procedure R_KVMV(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
  V, R: TAffineVector;
begin
  M := M16(I, 0);
  V := V3(I, 3);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVR(OA(GCur^.Addr))(@V, @M, @R) else R := PVMV(GCur^.Port)(V, M);
  PutV(O, R);
end;

procedure R_KvarVVM(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
  V, R: TAffineVector;
begin
  M := M16(I, 0);
  V := V3(I, 3);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVR(OA(GCur^.Addr))(@R, @V, @M) else PvarVVM(GCur^.Port)(R, V, M);
  PutV(O, R);
end;

procedure R_KMS(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
begin
  M := M16(I, 0);
  if Side = 0 then PutE(O, OVE(OA(GCur^.Addr))(@M)) else PutE(O, PMS(GCur^.Port)(M));
end;

procedure R_KvarM(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
begin
  M := M16(I, 0);
  if Side = 0 then OV(OA(GCur^.Addr))(@M) else PvarM(GCur^.Port)(M);
  PutM(O, M);
end;

procedure R_KvarMF(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
begin
  M := M16(I, 0);
  if Side = 0 then OVF(OA(GCur^.Addr))(@M, I.F[3]) else PvarMF(GCur^.Port)(M, I.F[3]);
  PutM(O, M);
end;

procedure R_KMM(Side: Integer; var I: TInp; var O: TOut);
var
  M, R: TMatrix;
begin
  M := M16(I, 0);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVR(OA(GCur^.Addr))(@M, @R) else R := PMM(GCur^.Port)(M);
  PutM(O, R);
end;

procedure R_KVVVvarV(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C, R: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  C := V3(I, 6);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVVR(OA(GCur^.Addr))(@A, @B, @C, @R) else PVVVvarV(GCur^.Port)(A, B, C, R);
  PutV(O, R);
end;

procedure R_KQQQvarV(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C: TVector;
  R: TAffineVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  C := Q4(I, 8);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVVR(OA(GCur^.Addr))(@A, @B, @C, @R) else PQQQvarV(GCur^.Port)(A, B, C, R);
  PutV(O, R);
end;

procedure R_KVVVQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C: TAffineVector;
  R: TVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  C := V3(I, 6);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVVR(OA(GCur^.Addr))(@A, @B, @C, @R) else R := PVVVQ(GCur^.Port)(A, B, C);
  PutQ(O, R);
end;

procedure R_KQVE(Side: Integer; var I: TInp; var O: TOut);
var
  P: TVector;
  A: TAffineVector;
begin
  P := Q4(I, 0);
  A := V3(I, 4);
  if Side = 0 then PutE(O, OVVE(OA(GCur^.Addr))(@P, @A)) else PutE(O, PQVE(GCur^.Port)(P, A));
end;

procedure R_KQQE2(Side: Integer; var I: TInp; var O: TOut);
var
  P, A: TVector;
begin
  P := Q4(I, 0);
  A := Q4(I, 4);
  if Side = 0 then PutE(O, OVVE(OA(GCur^.Addr))(@P, @A)) else PutE(O, PQQE2(GCur^.Port)(P, A));
end;

procedure R_KQVS(Side: Integer; var I: TInp; var O: TOut);
var
  P: TVector;
  A: TAffineVector;
begin
  P := Q4(I, 0);
  A := V3(I, 4);
  if Side = 0 then PutE(O, OVVE(OA(GCur^.Addr))(@P, @A)) else PutE(O, PQVS(GCur^.Port)(P, A));
end;

procedure R_KVVVS(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  C := V3(I, 6);
  if Side = 0 then PutE(O, OVVVE(OA(GCur^.Addr))(@A, @B, @C)) else PutE(O, PVVVS(GCur^.Port)(A, B, C));
end;

procedure R_KVVVB(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  C := V3(I, 6);
  if Side = 0 then PutBool(O, OVVVB(OA(GCur^.Addr))(@A, @B, @C)) else PutBool(O, PVVVB(GCur^.Port)(A, B, C));
end;

procedure R_KVVVV(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C, R: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  C := V3(I, 6);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVVR(OA(GCur^.Addr))(@A, @B, @C, @R) else R := PVVVV(GCur^.Port)(A, B, C);
  PutV(O, R);
end;

procedure R_KVVVVS(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C, D: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  C := V3(I, 6);
  D := V3(I, 9);
  if Side = 0 then PutE(O, OVVVVE(OA(GCur^.Addr))(@A, @B, @C, @D)) else PutE(O, PVVVVS(GCur^.Port)(A, B, C, D));
end;

procedure R_KQuQuQu(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TQuaternion;
begin
  A := Qu(I, 0);
  B := Qu(I, 4);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVR(OA(GCur^.Addr))(@A, @B, @R) else R := PQuQuQu(GCur^.Port)(A, B);
  PutQu(O, R);
end;

procedure R_KQuM(Side: Integer; var I: TInp; var O: TOut);
var
  A: TQuaternion;
  M: TMatrix;
begin
  A := Qu(I, 0);
  FillChar(M, SizeOf(M), $CC);
  if Side = 0 then OVR(OA(GCur^.Addr))(@A, @M) else M := PQuM(GCur^.Port)(A);
  PutM(O, M);
end;

procedure R_KFVQu(Side: Integer; var I: TInp; var O: TOut);
var
  A: TAffineVector;
  R: TQuaternion;
begin
  A := V3(I, 0);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVRF(OA(GCur^.Addr))(@A, @R, I.F[3]) else R := PFVQu(GCur^.Port)(I.F[3], A);
  PutQu(O, R);
end;

procedure R_KQuQuFQu(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TQuaternion;
begin
  A := Qu(I, 0);
  B := Qu(I, 4);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVRF(OA(GCur^.Addr))(@A, @B, @R, I.F[8]) else R := PQuQuFQu(GCur^.Port)(A, B, I.F[8]);
  PutQu(O, R);
end;

procedure R_KQuS(Side: Integer; var I: TInp; var O: TOut);
var
  A: TQuaternion;
begin
  A := Qu(I, 0);
  if Side = 0 then PutE(O, OVE(OA(GCur^.Addr))(@A)) else PutE(O, PQuS(GCur^.Port)(A));
end;

procedure R_KvarQu(Side: Integer; var I: TInp; var O: TOut);
var
  A: TQuaternion;
begin
  A := Qu(I, 0);
  if Side = 0 then OV(OA(GCur^.Addr))(@A) else PvarQu(GCur^.Port)(A);
  PutQu(O, A);
end;

{ ---- generic kinds, part 4 ---- }

type
  OV4 = procedure(A, B, C, D: Pointer);
  OV6 = procedure(A, B, C, D, E, F: Pointer);
  OVVVVPB = function(A, B, C, D, E: Pointer): Boolean;
  OVVVPI = function(A, B, C, D: Pointer): Integer;
  OVVVVB = function(A, B, C, D: Pointer): Boolean;
  OSphere = function(A, B, C: Pointer; R: Single; I1, I2: Pointer): Integer;
  OEIE = function(Base: Extended; Exponent: Integer): Extended;
  OSIE = function(Base: Single; Exponent: Integer): Extended;
  OEEE = function(Y, X: Extended): Extended;
  OSSSI = function(A, B, C: Single): Integer;
  OWSSE = function(W: Integer; A, B: Single): Extended;
  ORSSB = function(R: Pointer; X, Y: Single): Boolean;
  ORSSSB = function(R: Pointer; X, Y, Z: Single): Boolean;
  OCirc = function(A, B, C: Pointer; P1, P2, P3, P4, P5, P6: Single; D: Pointer): Boolean;

  PVM = function(const V: TAffineVector): TMatrix;
  PQQM = function(const A, B: TVector): TMatrix;
  PAMS = function(const M: TAffineMatrix): Single;
  PvarMV = procedure(var M: TMatrix; const V: TAffineVector);
  PVVQ = function(const A, B: TAffineVector): THmgPlane;
  PQQQ = function(const A, B: TVector): TVector;
  PQQQS = function(const A, B, C: TVector): Single;
  PQQQB = function(const A, B, C: TVector): Boolean;
  PQQQE = function(const A, B, C: TVector): Extended;
  PVVVE = function(const A, B, C: TAffineVector): Extended;
  PClosest = procedure(const S0Start, S0Stop, S1Start, S1Stop: TAffineVector; var Closest0, Closest1: TAffineVector);
  PEIE = function(const Base: Extended; const Exponent: Integer): Extended;
  PSIE = function(const Base: Single; const Exponent: Integer): Extended;
  PEEE = function(const Y, X: Extended): Extended;
  PVV1 = function(const V: TAffineVector): TAffineVector;
  PQQ1 = function(const V: TVector): TVector;
  PvarQQ = procedure(var V: TVector; const V1: TVector);
  PQQQQ = function(const V, VMin, VMax: TVector): TVector;
  PPlanes3 = function(P1, P2, P3: THmgPlane; var Point: TAffineVector): Boolean;
  PSSSW = function(const V, AMin, AMax: Single): Word;
  PWSSS = function(const W: Word; const AMin, AMax: Single): Single;
  PQQFQ = function(const V1, V2: TVector; const T: Single): TVector;
  PQQvarQF = procedure(const V1, V2: TVector; var VR: TVector; const T: Single);
  PQQvarV = procedure(const V1, V2: TVector; var VR: TAffineVector);
  PQQS = function(const V1, V2: TVector): Single;
  PVVM = function(const A, B: TAffineVector): TMatrix;
  PMVM = function(const M: TMatrix; const V: TAffineVector): TMatrix;
  PRayPlane = function(const RayStart, RayVector, PlanePoint, PlaneNormal: TVector; IntersectPoint: PVector): Boolean;
  PPointPlaneQ = function(const Point, Direction, Plane: TVector; IntersectPoint: PVector): Integer;
  PPointPlaneV = function(const Point, Direction: TAffineVector; const Plane: THmgPlane;
    IntersectPoint: PAffineVector): Integer;
  PSphereI = function(const RayStart, RayVector, SphereCenter: TVector; const SphereRadius: Single;
    var Intersect1, Intersect2: TVector): Integer;
  PSphereB = function(const RayStart, RayVector, SphereCenter: TVector; const SphereRadius: Single;
    var Intersect1, Intersect2: TVector): Boolean;
  PQdQd = procedure(const Q: TXQuadrangle; var R: TXQuadrangle);
  PvarQdF = procedure(var Q: TXQuadrangle; Percent: Single);
  PQdQdB = function(const A, B: TXQuadrangle): Boolean;
  Pvar4V = procedure(var A, B, C, D: TAffineVector);
  PSSRB = function(X, Y: Single; const R: TXFloatRect): Boolean;
  PRRB = function(const A, B: TXFloatRect): Boolean;
  PSSSRB = function(X, Z, Radius: Single; const R: TXFloatRect): Boolean;
  PCirc = function(var Y1, X1, Y2: Single; P20, P1C, P18, P14, P10, P0C: Single; var X2: Single): Boolean;

function Quad(const I: TInp): TXQuadrangle;
var
  K: Integer;
begin
  for K := 0 to 3 do
    Result[K] := V3(I, K * 3);
end;

procedure PutQuad(var O: TOut; const Q: TXQuadrangle);
var
  K: Integer;
begin
  for K := 0 to 3 do
    PutV(O, Q[K]);
end;

function Rect4(const I: TInp; K: Integer): TXFloatRect;
begin
  Result.Left := I.F[K];
  Result.Top := I.F[K + 1];
  Result.Right := I.F[K + 2];
  Result.Bottom := I.F[K + 3];
end;

procedure R_KVM(Side: Integer; var I: TInp; var O: TOut);
var
  A: TAffineVector;
  M: TMatrix;
begin
  A := V3(I, 0);
  FillChar(M, SizeOf(M), $CC);
  if Side = 0 then OVR(OA(GCur^.Addr))(@A, @M) else M := PVM(GCur^.Port)(A);
  PutM(O, M);
end;

procedure R_KQQM(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TVector;
  M: TMatrix;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  FillChar(M, SizeOf(M), $CC);
  if Side = 0 then OVVR(OA(GCur^.Addr))(@A, @B, @M) else M := PQQM(GCur^.Port)(A, B);
  PutM(O, M);
end;

procedure R_KAMS(Side: Integer; var I: TInp; var O: TOut);
var
  M: TAffineMatrix;
begin
  M[0] := V3(I, 0);
  M[1] := V3(I, 3);
  M[2] := V3(I, 6);
  if Side = 0 then PutE(O, OVE(OA(GCur^.Addr))(@M)) else PutE(O, PAMS(GCur^.Port)(M));
end;

procedure R_KvarMV(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
  A: TAffineVector;
begin
  M := M16(I, 0);
  A := V3(I, 5);
  if Side = 0 then OVR(OA(GCur^.Addr))(@M, @A) else PvarMV(GCur^.Port)(M, A);
  PutM(O, M);
end;

procedure R_KVVQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TAffineVector;
  R: TVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVR(OA(GCur^.Addr))(@A, @B, @R) else R := PVVQ(GCur^.Port)(A, B);
  PutQ(O, R);
end;

procedure R_KQQQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVR(OA(GCur^.Addr))(@A, @B, @R) else R := PQQQ(GCur^.Port)(A, B);
  PutQ(O, R);
end;

procedure R_KQQQS(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  C := Q4(I, 8);
  if Side = 0 then PutE(O, OVVVE(OA(GCur^.Addr))(@A, @B, @C)) else PutE(O, PQQQS(GCur^.Port)(A, B, C));
end;

procedure R_KQQQB(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  C := Q4(I, 8);
  if Side = 0 then PutBool(O, OVVVB(OA(GCur^.Addr))(@A, @B, @C)) else PutBool(O, PQQQB(GCur^.Port)(A, B, C));
end;

procedure R_KQQQE(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  C := Q4(I, 8);
  if Side = 0 then PutE(O, OVVVE(OA(GCur^.Addr))(@A, @B, @C)) else PutE(O, PQQQE(GCur^.Port)(A, B, C));
end;

procedure R_KVVVE(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  C := V3(I, 6);
  if Side = 0 then PutE(O, OVVVE(OA(GCur^.Addr))(@A, @B, @C)) else PutE(O, PVVVE(GCur^.Port)(A, B, C));
end;

procedure R_KClosest(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C, D, R1, R2: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  C := V3(I, 6);
  D := V3(I, 9);
  FillChar(R1, SizeOf(R1), $CC);
  FillChar(R2, SizeOf(R2), $CC);
  if Side = 0 then OV6(OA(GCur^.Addr))(@A, @B, @C, @D, @R1, @R2) else PClosest(GCur^.Port)(A, B, C, D, R1, R2);
  PutV(O, R1);
  PutV(O, R2);
end;

procedure R_KEIE(Side: Integer; var I: TInp; var O: TOut);
var
  E: Extended;
  N: Integer;
begin
  E := I.F[0];
  N := Integer(I.I[0] mod 64);
  I.I[0] := N;
  if Side = 0 then PutE(O, OEIE(OA(GCur^.Addr))(E, N)) else PutE(O, PEIE(GCur^.Port)(E, N));
end;

procedure R_KSIE(Side: Integer; var I: TInp; var O: TOut);
var
  N: Integer;
begin
  N := Integer(I.I[0] mod 64);
  I.I[0] := N;
  if Side = 0 then PutE(O, OSIE(OA(GCur^.Addr))(I.F[0], N)) else PutE(O, PSIE(GCur^.Port)(I.F[0], N));
end;

procedure R_KEEE(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: Extended;
begin
  A := I.F[0];
  B := I.F[1];
  if Side = 0 then PutE(O, OEEE(OA(GCur^.Addr))(A, B)) else PutE(O, PEEE(GCur^.Port)(A, B));
end;

procedure R_KVV1(Side: Integer; var I: TInp; var O: TOut);
var
  A, R: TAffineVector;
begin
  A := V3(I, 0);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVR(OA(GCur^.Addr))(@A, @R) else R := PVV1(GCur^.Port)(A);
  PutV(O, R);
end;

procedure R_KQQ1(Side: Integer; var I: TInp; var O: TOut);
var
  A, R: TVector;
begin
  A := Q4(I, 0);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVR(OA(GCur^.Addr))(@A, @R) else R := PQQ1(GCur^.Port)(A);
  PutQ(O, R);
end;

procedure R_KvarQQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  if Side = 0 then OVR(OA(GCur^.Addr))(@A, @B) else PvarQQ(GCur^.Port)(A, B);
  PutQ(O, A);
end;

procedure R_KQQQQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C, R: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  C := Q4(I, 8);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVVR(OA(GCur^.Addr))(@A, @B, @C, @R) else R := PQQQQ(GCur^.Port)(A, B, C);
  PutQ(O, R);
end;

procedure R_KPlanes3(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C: TVector;
  R: TAffineVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  C := Q4(I, 8);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then PutBool(O, OVVVVB(OA(GCur^.Addr))(@A, @B, @C, @R)) else PutBool(O, PPlanes3(GCur^.Port)(A, B, C, R));
  PutV(O, R);
end;

procedure R_KSSSW(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutI(O, Word(OSSSI(OA(GCur^.Addr))(I.F[0], I.F[1], I.F[2])))
  else PutI(O, PSSSW(GCur^.Port)(I.F[0], I.F[1], I.F[2]));
end;

procedure R_KWSSS(Side: Integer; var I: TInp; var O: TOut);
var
  W: Word;
begin
  W := Word(I.I[0]);
  if Side = 0 then PutE(O, OWSSE(OA(GCur^.Addr))(W, I.F[0], I.F[1])) else PutE(O, PWSSS(GCur^.Port)(W, I.F[0], I.F[1]));
end;

procedure R_KQQFQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVRF(OA(GCur^.Addr))(@A, @B, @R, I.F[8]) else R := PQQFQ(GCur^.Port)(A, B, I.F[8]);
  PutQ(O, R);
end;

procedure R_KQQvarQF(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVRF(OA(GCur^.Addr))(@A, @B, @R, I.F[8]) else PQQvarQF(GCur^.Port)(A, B, R, I.F[8]);
  PutQ(O, R);
end;

procedure R_KQQvarV(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TVector;
  R: TAffineVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVR(OA(GCur^.Addr))(@A, @B, @R) else PQQvarV(GCur^.Port)(A, B, R);
  PutV(O, R);
end;

procedure R_KQQS(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  if Side = 0 then PutE(O, OVVE(OA(GCur^.Addr))(@A, @B)) else PutE(O, PQQS(GCur^.Port)(A, B));
end;

procedure R_KVVM(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TAffineVector;
  M: TMatrix;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  FillChar(M, SizeOf(M), $CC);
  if Side = 0 then OVVR(OA(GCur^.Addr))(@A, @B, @M) else M := PVVM(GCur^.Port)(A, B);
  PutM(O, M);
end;

procedure R_KMVM(Side: Integer; var I: TInp; var O: TOut);
var
  A: TAffineVector;
  M, R: TMatrix;
begin
  M := M16(I, 0);
  A := V3(I, 5);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVR(OA(GCur^.Addr))(@M, @A, @R) else R := PMVM(GCur^.Port)(M, A);
  PutM(O, R);
end;

procedure R_KRayPlane(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C, D, R: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  C := Q4(I, 8);
  D := Q4(I, 12);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then PutBool(O, OVVVVPB(OA(GCur^.Addr))(@A, @B, @C, @D, @R))
  else PutBool(O, PRayPlane(GCur^.Port)(A, B, C, D, @R));
  PutQ(O, R);
end;

procedure R_KPointPlaneQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C, R: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  C := Q4(I, 8);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then PutI(O, OVVVPI(OA(GCur^.Addr))(@A, @B, @C, @R)) else PutI(O, PPointPlaneQ(GCur^.Port)(A, B, C, @R));
  PutQ(O, R);
end;

procedure R_KPointPlaneV(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TAffineVector;
  C: TVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  C := Q4(I, 6);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then PutI(O, OVVVPI(OA(GCur^.Addr))(@A, @B, @C, @R)) else PutI(O, PPointPlaneV(GCur^.Port)(A, B, C, @R));
  PutV(O, R);
end;

procedure R_KSphereI(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C, R1, R2: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  C := Q4(I, 8);
  FillChar(R1, SizeOf(R1), $CC);
  FillChar(R2, SizeOf(R2), $CC);
  if Side = 0 then PutI(O, OSphere(OA(GCur^.Addr))(@A, @B, @C, I.F[12], @R1, @R2))
  else PutI(O, PSphereI(GCur^.Port)(A, B, C, I.F[12], R1, R2));
  PutQ(O, R1);
  PutQ(O, R2);
end;

procedure R_KSphereB(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C, R1, R2: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  C := Q4(I, 8);
  FillChar(R1, SizeOf(R1), $CC);
  FillChar(R2, SizeOf(R2), $CC);
  if Side = 0 then PutBool(O, Byte(OSphere(OA(GCur^.Addr))(@A, @B, @C, I.F[12], @R1, @R2)) <> 0)
  else PutBool(O, PSphereB(GCur^.Port)(A, B, C, I.F[12], R1, R2));
  PutQ(O, R1);
  PutQ(O, R2);
end;

procedure R_KQdQd(Side: Integer; var I: TInp; var O: TOut);
var
  A, R: TXQuadrangle;
begin
  A := Quad(I);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVR(OA(GCur^.Addr))(@A, @R) else PQdQd(GCur^.Port)(A, R);
  PutQuad(O, R);
end;

procedure R_KvarQdF(Side: Integer; var I: TInp; var O: TOut);
var
  A: TXQuadrangle;
begin
  A := Quad(I);
  if Side = 0 then OVF(OA(GCur^.Addr))(@A, I.F[12]) else PvarQdF(GCur^.Port)(A, I.F[12]);
  PutQuad(O, A);
end;

procedure R_KQdQdB(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TXQuadrangle;
  K: Integer;
begin
  A := Quad(I);
  B := A;
  if Rnd mod 2 = 0 then
  begin
    K := Integer(Rnd mod 12);
    B[K div 3][K mod 3] := B[K div 3][K mod 3] + I.F[13] * 1E-3;
  end;
  if Side = 0 then PutBool(O, OVVB(OA(GCur^.Addr))(@A, @B)) else PutBool(O, PQdQdB(GCur^.Port)(A, B));
end;

procedure R_Kvar4V(Side: Integer; var I: TInp; var O: TOut);
var
  A: TXQuadrangle;
begin
  A := Quad(I);
  if Side = 0 then OV4(OA(GCur^.Addr))(@A[0], @A[1], @A[2], @A[3]) else Pvar4V(GCur^.Port)(A[0], A[1], A[2], A[3]);
  PutQuad(O, A);
end;

procedure R_KSSRB(Side: Integer; var I: TInp; var O: TOut);
var
  R: TXFloatRect;
begin
  R := Rect4(I, 2);
  if Side = 0 then PutBool(O, ORSSB(OA(GCur^.Addr))(@R, I.F[0], I.F[1])) else PutBool(O, PSSRB(GCur^.Port)(I.F[0], I.F[1], R));
end;

procedure R_KRRB(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TXFloatRect;
begin
  A := Rect4(I, 0);
  B := Rect4(I, 4);
  if Side = 0 then PutBool(O, OVVB(OA(GCur^.Addr))(@A, @B)) else PutBool(O, PRRB(GCur^.Port)(A, B));
end;

procedure R_KSSSRB(Side: Integer; var I: TInp; var O: TOut);
var
  R: TXFloatRect;
begin
  R := Rect4(I, 3);
  if Side = 0 then PutBool(O, ORSSSB(OA(GCur^.Addr))(@R, I.F[0], I.F[1], I.F[2]))
  else PutBool(O, PSSSRB(GCur^.Port)(I.F[0], I.F[1], I.F[2], R));
end;

procedure R_KCirc(Side: Integer; var I: TInp; var O: TOut);
var
  Y1, X1, Y2, X2: Single;
begin
  Y1 := -1;
  X1 := -2;
  Y2 := -3;
  X2 := -4;
  if Side = 0 then
    PutBool(O, OCirc(OA(GCur^.Addr))(@Y1, @X1, @Y2, I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5], @X2))
  else
    PutBool(O, PCirc(GCur^.Port)(Y1, X1, Y2, I.F[0], I.F[1], I.F[2], I.F[3], I.F[4], I.F[5], X2));
  PutS(O, Y1);
  PutS(O, X1);
  PutS(O, Y2);
  PutS(O, X2);
end;

{ ---- generic kinds, part 5 ---- }

type
  OEuler = procedure(Order: Integer; R: Pointer; X, Y, Z: Single);
  OVRO = procedure(M, R: Pointer; Order: Integer);
  ORayTri = function(A, B, C, D, E, F, G: Pointer): Boolean;
  OVVB2 = function(A, B: Pointer): Boolean;
  ODivMod = procedure(Dividend, Divisor: Integer; R1, R2: Pointer);
  OI64 = function(A, B: Int64): Int64;
  OVRSS = procedure(A, R: Pointer; X, Y: Single);
  OVVVB3 = function(A, B, C: Pointer): Boolean;
  OII = function(A, B: Integer): Integer;
  OI1 = function(A: Integer): Integer;
  OM2L = procedure(A, B, C, D: Integer; R: Pointer);

  PEuler = function(const X, Y, Z: Single; Order: TEulerOrder): TQuaternion;
  PMatToEuler = procedure(const M: TMatrix; var R: TAffineVector; Order: TEulerOrder);
  PRayTri = function(const RayStart, RayVector: TVector; const P1, P2, P3: TAffineVector; IntersectPoint: PVector;
    IntersectNormal: PVector): Boolean;
  PDecompose = function(const M: TMatrix; var Tran: TTransformations): Boolean;
  PDivMod = procedure(const Dividend: Integer; const Divisor: Word; var DivResult, Remainder: Word);
  PI64 = function(const A, B: Int64): Int64;
  PDblM = procedure(var Dest: THomogeneousDblMatrix; const Src: TMatrix);
  PAffM = procedure(var Dest: TAffineMatrix; const Src: TMatrix);
  PFrustum = function(const MVP: TMatrix): TFrustum;
  PInFrustum = function(const Point: TAffineVector; const Frustum: TFrustum): Boolean;
  PInFrustumR = function(const Point: TAffineVector; const Frustum: TFrustum; const Radius: Single): Boolean;
  PToWords = procedure(const V: TAffineVector; var R: TVector3w; const AMin, AMax: Single);
  PFromWords = procedure(const W: TVector3w; var R: TAffineVector; const AMin, AMax: Single);
  PVAMV = function(const V: TAffineVector; const M: TAffineMatrix): TAffineVector;
  PQd3B = function(var A, B, C: TXQuadrangle): Boolean;
  PvarQdQd = procedure(var Q: TXQuadrangle; const P: TXQuadrangle);
  PvarQdvarQd = procedure(var Q, P: TXQuadrangle);
  P2f2f2f = function(const V, W: TVector2f): TVector2f;
  P2fF2f = function(const V: TVector2f; Factor: Single): TVector2f;
  PSwapF = procedure(var A, B: Single);
  PM2BByte = function(Value: TMatrix2B): Byte;
  PM2BInt = function(Value: TMatrix2B): LongInt;
  PM2LInt = function(const Value: TMatrix2L): LongInt;
  PM2LMake = function(A, B, C, D: ShortInt): TMatrix2L;
  PM2BB = function(A, B: TMatrix2B): Boolean;
  PM2BM2B = function(A, B: TMatrix2B): TMatrix2B;
  PvarQd = procedure(var Q: TXQuadrangle);

procedure R_KEuler(Side: Integer; var I: TInp; var O: TOut);
var
  R: TQuaternion;
  Ord_: Integer;
begin
  Ord_ := Integer(Cardinal(I.I[0]) mod 6);
  I.I[0] := Ord_;
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OEuler(OA(GCur^.Addr))(Ord_, @R, I.F[0], I.F[1], I.F[2])
  else R := PEuler(GCur^.Port)(I.F[0], I.F[1], I.F[2], TEulerOrder(Ord_));
  PutQu(O, R);
end;

procedure R_KMatToEuler(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
  R: TAffineVector;
  Ord_: Integer;
begin
  Ord_ := Integer(Cardinal(I.I[0]) mod 6);
  I.I[0] := Ord_;
  M := M16(I, 0);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVRO(OA(GCur^.Addr))(@M, @R, Ord_) else PMatToEuler(GCur^.Port)(M, R, TEulerOrder(Ord_));
  PutV(O, R);
end;

procedure R_KRayTri(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, IP, IN_: TVector;
  P1, P2, P3: TAffineVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  P1 := V3(I, 8);
  P2 := V3(I, 11);
  P3 := V3(I, 13);
  FillChar(IP, SizeOf(IP), $CC);
  FillChar(IN_, SizeOf(IN_), $CC);
  if Side = 0 then PutBool(O, ORayTri(OA(GCur^.Addr))(@A, @B, @P1, @P2, @P3, @IP, @IN_))
  else PutBool(O, PRayTri(GCur^.Port)(A, B, P1, P2, P3, @IP, @IN_));
  PutQ(O, IP);
  PutQ(O, IN_);
end;

procedure R_KDecompose(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
  T: TTransformations;
  K: Integer;
begin
  M := M16(I, 0);
  if Rnd mod 2 = 0 then
  begin
    M[0][3] := 0;
    M[1][3] := 0;
    M[2][3] := 0;
    M[3][3] := 1;
  end;
  FillChar(T, SizeOf(T), $CC);
  if Side = 0 then PutBool(O, OVVB2(OA(GCur^.Addr))(@M, @T)) else PutBool(O, PDecompose(GCur^.Port)(M, T));
  { the perspective part (12..15) of a matrix with a perspective column is transformed by a local matrix the
    original never sets (0x4A5359 passes [esp+$C8], uninitialised): undefined there, 0 in the port by the rules }
  if (M[0][3] <> 0) or (M[1][3] <> 0) or (M[2][3] <> 0) then
    for K := 0 to 11 do
      PutS(O, T[K])
  else
    for K := 0 to 15 do
      PutS(O, T[K]);
end;

procedure R_KDivMod(Side: Integer; var I: TInp; var O: TOut);
var
  D, R: Word;
  Dv: Word;
begin
  Dv := Word(I.I[1]);
  if Dv = 0 then
    Dv := 1;
  D := $CCCC;
  R := $CCCC;
  if Side = 0 then ODivMod(OA(GCur^.Addr))(I.I[0] and $7FFFFF, Dv, @D, @R) else PDivMod(GCur^.Port)(I.I[0] and $7FFFFF, Dv, D, R);
  PutI(O, D);
  PutI(O, R);
end;

procedure R_KI64(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: Int64;
begin
  A := Int64(I.I[0]) * I.I[2];
  B := Int64(I.I[1]) * 7 + I.I[3];
  if Side = 0 then R := OI64(OA(GCur^.Addr))(A, B) else R := PI64(GCur^.Port)(A, B);
  PutI(O, Integer(R));
  PutI(O, Integer(R shr 32));
end;

procedure R_KDblM(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
  D: THomogeneousDblMatrix;
  K: Integer;
begin
  M := M16(I, 0);
  FillChar(D, SizeOf(D), $CC);
  if Side = 0 then OVR(OA(GCur^.Addr))(@D, @M) else PDblM(GCur^.Port)(D, M);
  for K := 0 to 15 do
    PutB(O, 'd', D[K div 4, K mod 4], 8);
end;

procedure R_KAffM(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
  D: TAffineMatrix;
begin
  M := M16(I, 0);
  FillChar(D, SizeOf(D), $CC);
  if Side = 0 then OVR(OA(GCur^.Addr))(@D, @M) else PAffM(GCur^.Port)(D, M);
  PutV(O, D[0]);
  PutV(O, D[1]);
  PutV(O, D[2]);
end;

procedure R_KFrustum(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMatrix;
  F: TFrustum;
begin
  M := M16(I, 0);
  FillChar(F, SizeOf(F), $CC);
  if Side = 0 then OVR(OA(GCur^.Addr))(@M, @F) else F := PFrustum(GCur^.Port)(M);
  PutQ(O, F.pLeft);
  PutQ(O, F.pTop);
  PutQ(O, F.pRight);
  PutQ(O, F.pBottom);
  PutQ(O, F.pNear);
  PutQ(O, F.pFar);
end;

function Frus(const I: TInp): TFrustum;
begin
  Result.pLeft := Q4(I, 3);
  Result.pTop := Q4(I, 5);
  Result.pRight := Q4(I, 7);
  Result.pBottom := Q4(I, 9);
  Result.pNear := Q4(I, 11);
  Result.pFar := Q4(I, 12);
end;

procedure R_KInFrustum(Side: Integer; var I: TInp; var O: TOut);
var
  P: TAffineVector;
  F: TFrustum;
begin
  P := V3(I, 0);
  F := Frus(I);
  if Side = 0 then PutBool(O, OVVB2(OA(GCur^.Addr))(@P, @F)) else PutBool(O, PInFrustum(GCur^.Port)(P, F));
end;

procedure R_KInFrustumR(Side: Integer; var I: TInp; var O: TOut);
var
  P: TAffineVector;
  F: TFrustum;
begin
  P := V3(I, 0);
  F := Frus(I);
  if Side = 0 then PutBool(O, OVVFB(OA(GCur^.Addr))(@P, @F, I.F[15])) else PutBool(O, PInFrustumR(GCur^.Port)(P, F, I.F[15]));
end;

procedure R_KToWords(Side: Integer; var I: TInp; var O: TOut);
var
  V: TAffineVector;
  W: TVector3w;
begin
  V := V3(I, 0);
  W[0] := $CCCC;
  W[1] := $CCCC;
  W[2] := $CCCC;
  if Side = 0 then OVRSS(OA(GCur^.Addr))(@V, @W, I.F[3], I.F[4]) else PToWords(GCur^.Port)(V, W, I.F[3], I.F[4]);
  PutI(O, W[0]);
  PutI(O, W[1]);
  PutI(O, W[2]);
end;

procedure R_KFromWords(Side: Integer; var I: TInp; var O: TOut);
var
  V: TAffineVector;
  W: TVector3w;
begin
  W[0] := Word(I.I[0]);
  W[1] := Word(I.I[1]);
  W[2] := Word(I.I[2]);
  FillChar(V, SizeOf(V), $CC);
  if Side = 0 then OVRSS(OA(GCur^.Addr))(@W, @V, I.F[3], I.F[4]) else PFromWords(GCur^.Port)(W, V, I.F[3], I.F[4]);
  PutV(O, V);
end;

procedure R_KVAMV(Side: Integer; var I: TInp; var O: TOut);
var
  V, R: TAffineVector;
  M: TAffineMatrix;
begin
  V := V3(I, 0);
  M[0] := V3(I, 3);
  M[1] := V3(I, 6);
  M[2] := V3(I, 9);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVR(OA(GCur^.Addr))(@V, @M, @R) else R := PVAMV(GCur^.Port)(V, M);
  PutV(O, R);
end;

procedure R_KQd3B(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, C: TXQuadrangle;
  K: Integer;
begin
  A := Quad(I);
  B := A;
  C := A;
  for K := 0 to 3 do
  begin
    B[K][0] := B[K][0] * 0.5 + I.F[12];
    B[K][2] := B[K][2] * 0.5 + I.F[13];
    C[K][0] := C[K][0] * 1.5 - I.F[14];
    C[K][2] := C[K][2] * 0.7 + I.F[15];
  end;
  if Side = 0 then PutBool(O, OVVVB3(OA(GCur^.Addr))(@A, @B, @C)) else PutBool(O, PQd3B(GCur^.Port)(A, B, C));
  PutQuad(O, A);
end;

procedure R_KvarQdQd(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TXQuadrangle;
  K: Integer;
begin
  A := Quad(I);
  B := A;
  for K := 0 to 3 do
    B[K][0] := B[K][0] + I.F[12 + K] * 0.25;
  if Side = 0 then OVR(OA(GCur^.Addr))(@A, @B) else PvarQdQd(GCur^.Port)(A, B);
  PutQuad(O, A);
end;

procedure R_KvarQdvarQd(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TXQuadrangle;
  K: Integer;
begin
  A := Quad(I);
  B := A;
  for K := 0 to 3 do
    B[K][2] := B[K][2] - I.F[12 + K] * 0.25;
  if Side = 0 then OVR(OA(GCur^.Addr))(@A, @B) else PvarQdvarQd(GCur^.Port)(A, B);
  PutQuad(O, A);
  PutQuad(O, B);
end;

procedure R_K2f2f2f(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TVector2f;
begin
  A[0] := I.F[0];
  A[1] := I.F[1];
  B[0] := I.F[2];
  B[1] := I.F[3];
  R[0] := -7;
  R[1] := -9;
  if Side = 0 then OVVR(OA(GCur^.Addr))(@A, @B, @R) else R := P2f2f2f(GCur^.Port)(A, B);
  PutS(O, R[0]);
  PutS(O, R[1]);
end;

procedure R_K2fF2f(Side: Integer; var I: TInp; var O: TOut);
var
  A, R: TVector2f;
begin
  A[0] := I.F[0];
  A[1] := I.F[1];
  R[0] := -7;
  R[1] := -9;
  if Side = 0 then OVRF(OA(GCur^.Addr))(@A, @R, I.F[2]) else R := P2fF2f(GCur^.Port)(A, I.F[2]);
  PutS(O, R[0]);
  PutS(O, R[1]);
end;

procedure R_KSwapF(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: Single;
begin
  A := I.F[0];
  B := I.F[1];
  if Side = 0 then OVR(OA(GCur^.Addr))(@A, @B) else PSwapF(GCur^.Port)(A, B);
  PutS(O, A);
  PutS(O, B);
end;

function M2B(X: Integer): TMatrix2B;
begin
  Move(X, Result, 4);
end;

function M2BBits(X: Integer): Integer;
begin
  { corner levels 0..3 in each byte, now and then any byte }
  if Rnd mod 4 = 0 then
    Result := X
  else
    Result := X and $03030303;
end;

procedure R_KM2BByte(Side: Integer; var I: TInp; var O: TOut);
var
  X: Integer;
begin
  X := M2BBits(I.I[0]);
  I.I[0] := X;
  if Side = 0 then PutI(O, Byte(OI1(OA(GCur^.Addr))(X))) else PutI(O, PM2BByte(GCur^.Port)(M2B(X)));
end;

procedure R_KM2BInt(Side: Integer; var I: TInp; var O: TOut);
var
  X: Integer;
begin
  X := M2BBits(I.I[0]);
  I.I[0] := X;
  if Side = 0 then PutI(O, OI1(OA(GCur^.Addr))(X)) else PutI(O, PM2BInt(GCur^.Port)(M2B(X)));
end;

procedure R_KM2LInt(Side: Integer; var I: TInp; var O: TOut);
var
  L: TMatrix2L;
begin
  L[0, 0] := I.I[0];
  L[0, 1] := I.I[1];
  L[1, 0] := I.I[2];
  L[1, 1] := I.I[3];
  if Side = 0 then PutI(O, OI1(OA(GCur^.Addr))(Integer(PtrUInt(@L)))) else PutI(O, PM2LInt(GCur^.Port)(L));
end;

procedure R_KM2LMake(Side: Integer; var I: TInp; var O: TOut);
var
  L: TMatrix2L;
begin
  FillChar(L, SizeOf(L), $CC);
  if Side = 0 then OM2L(OA(GCur^.Addr))(ShortInt(I.I[0]), ShortInt(I.I[1]), ShortInt(I.I[2]), ShortInt(I.I[3]), @L)
  else L := PM2LMake(GCur^.Port)(ShortInt(I.I[0]), ShortInt(I.I[1]), ShortInt(I.I[2]), ShortInt(I.I[3]));
  PutI(O, L[0, 0]);
  PutI(O, L[0, 1]);
  PutI(O, L[1, 0]);
  PutI(O, L[1, 1]);
end;

procedure R_KM2BB(Side: Integer; var I: TInp; var O: TOut);
var
  X, Y: Integer;
begin
  X := M2BBits(I.I[0]);
  Y := M2BBits(I.I[1]);
  if Rnd mod 3 = 0 then
    Y := X;
  I.I[0] := X;
  I.I[1] := Y;
  if Side = 0 then PutBool(O, Byte(OII(OA(GCur^.Addr))(X, Y)) <> 0) else PutBool(O, PM2BB(GCur^.Port)(M2B(X), M2B(Y)));
end;

procedure R_KM2BM2B(Side: Integer; var I: TInp; var O: TOut);
var
  X, Y, R: Integer;
  M: TMatrix2B;
begin
  X := M2BBits(I.I[0]);
  Y := M2BBits(I.I[1]);
  I.I[0] := X;
  I.I[1] := Y;
  if Side = 0 then
    R := OII(OA(GCur^.Addr))(X, Y)
  else
  begin
    M := PM2BM2B(GCur^.Port)(M2B(X), M2B(Y));
    Move(M, R, 4);
  end;
  PutI(O, R);
end;

procedure R_KvarQd(Side: Integer; var I: TInp; var O: TOut);
var
  A: TXQuadrangle;
begin
  A := Quad(I);
  if Side = 0 then OV(OA(GCur^.Addr))(@A) else PvarQd(GCur^.Port)(A);
  PutQuad(O, A);
end;

{ ---- SysUtils string -> number (D7StrFloat) ---- }

type
  OTryFloat = function(S: Pointer; V: Pointer): Boolean;
  OStrToFloatDef = function(S: Pointer; Default: Extended): Extended;
  OStrToIntDef = function(S: Pointer; Default: Integer): Integer;

procedure R_TryFloatS(Side: Integer; var I: TInp; var O: TOut);
var
  V: Single;
  R: Boolean;
begin
  V := -7;
  if Side = 0 then R := OTryFloat(OA($40EB54))(DStr(I.S), @V) else R := D7TryStrToFloat(I.S, V);
  PutBool(O, R);
  PutS(O, V);
end;

procedure R_TryFloatD(Side: Integer; var I: TInp; var O: TOut);
var
  V: Double;
  R: Boolean;
begin
  V := -7;
  if Side = 0 then R := OTryFloat(OA($40EB28))(DStr(I.S), @V) else R := D7TryStrToFloat(I.S, V);
  PutBool(O, R);
  PutB(O, 'd', V, 8);
end;

procedure R_TryFloatE(Side: Integer; var I: TInp; var O: TOut);
var
  V: Extended;
  R: Boolean;
begin
  V := -7;
  if Side = 0 then R := OTryFloat(OA($40EB0C))(DStr(I.S), @V) else R := D7TryStrToFloat(I.S, V);
  PutBool(O, R);
  PutE(O, V);
end;

procedure R_StrToFloatDef(Side: Integer; var I: TInp; var O: TOut);
var
  D: Extended;
begin
  D := -12.5;
  if Side = 0 then PutE(O, OStrToFloatDef(OA($40EAD0))(DStr(I.S), D)) else PutE(O, D7StrToFloatDef(I.S, D));
end;

procedure R_StrToIntDef(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutI(O, OStrToIntDef(OA($40C9B4))(DStr(I.S), -77)) else PutI(O, D7StrToIntDef(I.S, -77));
end;

procedure R_TryStrToInt(Side: Integer; var I: TInp; var O: TOut);
var
  V: Integer;
  R: Boolean;
begin
  V := -7;
  if Side = 0 then R := OTryFloat(OA($40C9CC))(DStr(I.S), @V) else R := D7TryStrToInt(I.S, V);
  PutBool(O, R);
  PutI(O, V);
end;

{ ---- Delphi 7 RTL ---- }

procedure R_TextToFloat(Side: Integer; var I: TInp; var O: TOut);
var
  E: Extended;
  R: Boolean;
  Buf: array[0..1023] of AnsiChar;
begin
  StrPLCopy(Buf, I.S, 1000);
  E := -12345;
  if Side = 0 then
    R := TOrigTextToFloat(OA($40E95C))(Buf, @E, 0)
  else
    R := D7TextToFloat(Buf, E, '.');
  PutBool(O, R);
  PutE(O, E);
end;

procedure R_ValLong(Side: Integer; var I: TInp; var O: TOut);
var
  Code, R: Integer;
begin
  Code := -77;
  if Side = 0 then
    R := TOrigVal(OA($403C80))(DStr(I.S), @Code)
  else
    R := D7ValLong(I.S, Code);
  PutI(O, R);
  PutI(O, Code);
end;

procedure R_ValExt(Side: Integer; var I: TInp; var O: TOut);
var
  Code: Integer;
  R: Extended;
begin
  Code := -77;
  if Side = 0 then
    R := TOrigValExt(OA($403FB8))(DStr(I.S), @Code)
  else
    R := D7ValExt(I.S, Code);
  PutE(O, R);
  PutI(O, Code);
end;

procedure R_Pow10(Side: Integer; var I: TInp; var O: TOut);
var
  R: Extended;
  E: Integer;
begin
  E := I.I[0];
  if Rnd mod 3 = 0 then
    E := Integer(Rnd mod 12000) - 6000;
  I.I[0] := E;
  if Side = 0 then
    R := CallST0(OA($4040BC), LongWord(E), I.E[0])
  else
    R := D7Pow10(I.E[0], E);
  PutE(O, R);
end;

procedure R_Exp(Side: Integer; var I: TInp; var O: TOut);
var
  R: Extended;
begin
  if Side = 0 then
    R := CallST0(OA($403414), 0, I.E[0])
  else
    R := D7Exp(I.E[0]);
  PutE(O, R);
end;

procedure R_Frac(Side: Integer; var I: TInp; var O: TOut);
var
  R: Extended;
begin
  if Side = 0 then
    R := CallST0(OA($40343C), 0, I.E[0])
  else
    R := D7Frac(I.E[0]);
  PutE(O, R);
end;

procedure R_IntPower(Side: Integer; var I: TInp; var O: TOut);
var
  R: Extended;
begin
  if Side = 0 then
    R := TOrigIntPower(OA($439F78))(I.E[0], I.I[0])
  else
    R := D7IntPower(I.E[0], I.I[0]);
  PutE(O, R);
end;

procedure R_Power(Side: Integer; var I: TInp; var O: TOut);
var
  R: Extended;
begin
  if Side = 0 then
    R := TOrigPower(OA($43A02C))(I.E[0], I.E[1])
  else
    R := D7Power(I.E[0], I.E[1]);
  PutE(O, R);
end;

procedure R_Sign(Side: Integer; var I: TInp; var O: TOut);
var
  D: Double;
  R: Integer;
begin
  D := I.E[0];
  if Rnd mod 8 = 0 then
    PInt64(@D)^ := Int64(Rnd) shl 32 or Rnd;
  if Side = 0 then
    R := TOrigSign(OA($43A2AC))(D)
  else
    R := D7Sign(D);
  PutI(O, R);
end;

procedure R_SameValue(Side: Integer; var I: TInp; var O: TOut);
var
  R: Boolean;
  B, Eps: Extended;
begin
  B := I.E[1];
  if Rnd mod 2 = 0 then
    B := I.E[0] * (1 + I.E[2] * 1E-18);
  Eps := I.E[3];
  if Rnd mod 2 = 0 then
    Eps := 0;
  I.E[1] := B;
  I.E[3] := Eps;
  if Side = 0 then
    R := TOrigSameValue(OA($43A2F4))(I.E[0], B, Eps)
  else
    R := D7SameValue(I.E[0], B, Eps);
  PutBool(O, R);
end;

procedure R_FloatToStr(Side: Integer; var I: TInp; var O: TOut);
var
  Buf: array[0..127] of AnsiChar;
  N: Integer;
begin
  if Side = 0 then
  begin
    N := TOrigFloatToText(OA($40E45C))(Buf, @I.E[0], 0, 0, 15, 0);
    SetString(O.Text, Buf, N);
  end
  else
    O.Text := D7FloatToStr(I.E[0]);
end;

procedure Add(const Name: string; Addr: LongWord; NF, NE, NI: Integer; HasS: Boolean; Gen: TGenProc;
  Run: TRunProc);
var
  K: Integer;
begin
  K := Length(Tests);
  SetLength(Tests, K + 1);
  Tests[K].Name := Name;
  Tests[K].Addr := Addr;
  Tests[K].NF := NF;
  Tests[K].NE := NE;
  Tests[K].NI := NI;
  Tests[K].HasS := HasS;
  Tests[K].Gen := Gen;
  Tests[K].Run := Run;
  Tests[K].Known := nil;
end;

{ System.@ValExt with an exponent sum of -2^31: NEG leaves it negative and both sides index the power table of
  @Pow10 far out of its bounds (0x40410D reads $400000 entries past 0x404343: an access violation in the original,
  whatever lies there in the port); undefined in both }
function KnownValExt(const I: TInp; const O0, O1: TOut): Boolean;
begin
  { mostly an access violation; when something is mapped there, any number }
  Result := Pos('214748364', I.S) > 0;
end;

procedure AddK(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; const PortFn; NI: Integer = 0;
  Gen: TGenProc = nil);
var
  U: string;
begin
  if not Assigned(Gen) then
    Gen := GenSingles;
  if (Addr >= $50D000) and (Addr < $511000) then
    U := 'XMath'
  else
    U := 'OSWGeometry';
  Add(U + Copy(Name, Pos(' ', Name), MaxInt), Addr, NF, 0, NI, False, Gen, Run);
  Move(PortFn, Tests[High(Tests)].Port, SizeOf(Pointer));
end;

procedure AddVVE(Addr: LongWord; F: PVVE); begin AddK('OSWGeometry V,V->Extended', Addr, 6, R_KVVE, F); end;
procedure AddQQE(Addr: LongWord; F: PQQE); begin AddK('OSWGeometry Q,Q->Extended', Addr, 8, R_KQQE, F); end;
procedure AddVE(Addr: LongWord; F: PVE); begin AddK('OSWGeometry V->Extended', Addr, 3, R_KVE, F); end;
procedure AddQE(Addr: LongWord; F: PQE); begin AddK('OSWGeometry Q->Extended', Addr, 4, R_KQE, F); end;
procedure AddVVV(Addr: LongWord; F: PVVV); begin AddK('OSWGeometry V,V->V', Addr, 6, R_KVVV, F); end;
procedure AddVVvarV(Addr: LongWord; F: PVVvarV); begin AddK('OSWGeometry V,V,var V', Addr, 6, R_KVVvarV, F); end;
procedure AddVarV(Addr: LongWord; F: PVarV); begin AddK('OSWGeometry var V', Addr, 3, R_KVarV, F); end;
procedure AddVarQ(Addr: LongWord; F: PVarQ); begin AddK('OSWGeometry var Q', Addr, 4, R_KVarQ, F); end;
procedure AddVarVF(Addr: LongWord; F: PVarVF); begin AddK('OSWGeometry var V,F', Addr, 4, R_KVarVF, F); end;
procedure AddVFV(Addr: LongWord; F: PVFV); begin AddK('OSWGeometry V,F->V', Addr, 4, R_KVFV, F); end;
procedure AddVVFV(Addr: LongWord; F: PVVFV); begin AddK('OSWGeometry V,V,F->V', Addr, 7, R_KVVFV, F); end;
procedure AddSSE(Addr: LongWord; F: PSSE); begin AddK('OSWGeometry S,S->Extended', Addr, 2, R_KSSE, F); end;
procedure AddSSS(Addr: LongWord; F: PSSS); begin AddK('OSWGeometry S,S->Single', Addr, 2, R_KSSS, F); end;
procedure AddSSSE(Addr: LongWord; F: PSSSE); begin AddK('OSWGeometry S,S,S->Extended', Addr, 3, R_KSSSE, F); end;
procedure AddSSSS(Addr: LongWord; F: PSSSS); begin AddK('OSWGeometry S,S,S->Single', Addr, 3, R_KSSSS, F); end;
procedure AddVVB(Addr: LongWord; F: PVVB); begin AddK('OSWGeometry V,V->Boolean', Addr, 6, R_KVVB, F); end;
procedure AddQQB(Addr: LongWord; F: PQQB); begin AddK('OSWGeometry Q,Q->Boolean', Addr, 8, R_KQQB, F); end;
procedure AddVB(Addr: LongWord; F: PVB); begin AddK('OSWGeometry V->Boolean', Addr, 3, R_KVB, F); end;

procedure AddVVS(Addr: LongWord; F: PVVS); begin AddK('x V,V->Single', Addr, 6, R_KVVS, F); end;
procedure AddVS(Addr: LongWord; F: PVS); begin AddK('x V->Single', Addr, 3, R_KVS, F); end;
procedure AddQQvarQ(Addr: LongWord; F: PQQvarQ); begin AddK('x Q,Q,var Q', Addr, 8, R_KQQvarQ, F); end;
procedure AddFV(Addr: LongWord; F: PFV); begin AddK('x F->V', Addr, 1, R_KFV, F); end;
procedure AddVarVF2(Addr: LongWord; F: PVarVF2); begin AddK('x var V,F', Addr, 4, R_KVarVF2, F); end;
procedure AddS6B(Addr: LongWord; F: PS6B); begin AddK('x 6 S->Boolean', Addr, 6, R_KS6B, F, 0, GenSinglesPlain); end;
procedure AddS5B(Addr: LongWord; F: PS5B); begin AddK('x 5 S->Boolean', Addr, 5, R_KS5B, F, 0, GenSinglesPlain); end;
procedure AddSSI(Addr: LongWord; F: PSSI); begin AddK('x S,S->Integer', Addr, 2, R_KSSI, F, 0, GenSinglesPlain); end;
procedure AddSSS2(Addr: LongWord; F: PSSS2); begin AddK('x S,S->Single', Addr, 2, R_KSSS2, F); end;
procedure AddSSSB(Addr: LongWord; F: PSSSB); begin AddK('x S,S,S->Boolean', Addr, 3, R_KSSSB, F); end;
procedure AddIISS(Addr: LongWord; F: PIISS); begin AddK('x I,I,S,S->Single', Addr, 2, R_KIISS, F, 2); end;
procedure AddIII(Addr: LongWord; F: PIII); begin AddK('x I,I,I->Integer', Addr, 0, R_KIII, F, 3); end;
procedure AddII(Addr: LongWord; F: PII); begin AddK('x I,I->Integer', Addr, 0, R_KII, F, 2); end;
procedure AddIIByte(Addr: LongWord; F: PII); begin AddK('x I,I->Byte', Addr, 0, R_KIIByte, F, 2); end;
procedure AddIIIB(Addr: LongWord; F: PIIIB); begin AddK('x I,I,I->Boolean', Addr, 0, R_KIIIB, F, 3); end;
procedure AddVVFB(Addr: LongWord; F: PVVFB); begin AddK('x V,V,F->Boolean', Addr, 8, R_KVVFB, F); end;
procedure Add2S(Addr: LongWord; F: P2S); begin AddK('x 2f,2f->Single', Addr, 4, R_K2S, F); end;
procedure Add1S(Addr: LongWord; F: P1S); begin AddK('x 2f->Single', Addr, 2, R_K1S, F); end;
procedure AddVar2F(Addr: LongWord; F: PVar2F); begin AddK('x var 2f,F', Addr, 3, R_KVar2F, F); end;
procedure AddQ4S(Addr: LongWord; F: PQ4S); begin AddK('x 4 V->Single', Addr, 12, R_KQ4S, F, 0, GenSinglesPlain); end;
procedure AddQ4SSS(Addr: LongWord; F: PQ4SSS); begin AddK('x 4 V,S,S->Single', Addr, 14, R_KQ4SSS, F, 0, GenSinglesPlain); end;
procedure AddQ4SSI(Addr: LongWord; F: PQ4SSI); begin AddK('x 4 V,S,S->Integer', Addr, 14, R_KQ4SSI, F, 0, GenSinglesPlain); end;

procedure AddSE(Addr: LongWord; F: PSEc); begin AddK('x S->Extended', Addr, 1, R_KSE, F); end;
procedure AddSS1(Addr: LongWord; F: PSSc); begin AddK('x S->Single', Addr, 1, R_KSS1, F); end;
procedure AddSI(Addr: LongWord; F: PSIc); begin AddK('x S->Integer', Addr, 1, R_KSI, F, 0, GenSinglesPlain); end;
procedure AddEE(Addr: LongWord; F: PEEc); begin AddK('x E->Extended', Addr, 1, R_KEE, F); end;
procedure AddSSSBc(Addr: LongWord; F: PSSSBc); begin AddK('x S,S,S->Boolean', Addr, 3, R_KSSSBc, F); end;
procedure AddIIc(Addr: LongWord; F: PIIc); begin AddK('x I,I->Integer', Addr, 0, R_KIIc, F, 2); end;
procedure AddIIIc(Addr: LongWord; F: PIIIc); begin AddK('x I,I,I->Integer', Addr, 0, R_KIIIc, F, 3); end;
procedure AddS9S(Addr: LongWord; F: PS9S); begin AddK('x 9 S->Single', Addr, 9, R_KS9S, F); end;
procedure AddSinCos(Addr: LongWord; F: PSinCos); begin AddK('x SinCos', Addr, 1, R_KSinCos, F); end;
procedure AddSinCosR(Addr: LongWord; F: PSinCosR); begin AddK('x SinCos radius', Addr, 2, R_KSinCosR, F); end;
procedure AddSSM(Addr: LongWord; F: PSSM); begin AddK('x S,C->Matrix', Addr, 2, R_KSSM, F); end;
procedure AddVFM(Addr: LongWord; F: PVFM); begin AddK('x V,F->Matrix', Addr, 4, R_KVFM, F); end;
procedure AddQFM(Addr: LongWord; F: PQFM); begin AddK('x Q,F->Matrix', Addr, 5, R_KQFM, F); end;
procedure AddMMvarM(Addr: LongWord; F: PMMvarM); begin AddK('x M,M,var M', Addr, 16, R_KMMvarM, F); end;
procedure AddQMQ(Addr: LongWord; F: PQMQ); begin AddK('x Q,M->Q', Addr, 16, R_KQMQ, F); end;
procedure AddVMV(Addr: LongWord; F: PVMV); begin AddK('x V,M->V', Addr, 16, R_KVMV, F); end;
procedure AddvarVVM(Addr: LongWord; F: PvarVVM); begin AddK('x var V,V,M', Addr, 16, R_KvarVVM, F); end;
procedure AddMS(Addr: LongWord; F: PMS); begin AddK('x M->Single', Addr, 16, R_KMS, F); end;
procedure AddvarM(Addr: LongWord; F: PvarM); begin AddK('x var M', Addr, 16, R_KvarM, F); end;
procedure AddvarMF(Addr: LongWord; F: PvarMF); begin AddK('x var M,F', Addr, 16, R_KvarMF, F); end;
procedure AddMM(Addr: LongWord; F: PMM); begin AddK('x M->M', Addr, 16, R_KMM, F); end;
procedure AddVVVvarV(Addr: LongWord; F: PVVVvarV); begin AddK('x V,V,V,var V', Addr, 9, R_KVVVvarV, F); end;
procedure AddQQQvarV(Addr: LongWord; F: PQQQvarV); begin AddK('x Q,Q,Q,var V', Addr, 12, R_KQQQvarV, F); end;
procedure AddVVVQ(Addr: LongWord; F: PVVVQ); begin AddK('x V,V,V->Plane', Addr, 9, R_KVVVQ, F); end;
procedure AddQVE(Addr: LongWord; F: PQVE); begin AddK('x Plane,V->Extended', Addr, 7, R_KQVE, F); end;
procedure AddQQE2(Addr: LongWord; F: PQQE2); begin AddK('x Plane,Q->Extended', Addr, 8, R_KQQE2, F); end;
procedure AddQVS(Addr: LongWord; F: PQVS); begin AddK('x Plane,V->Single', Addr, 7, R_KQVS, F); end;
procedure AddVVVS(Addr: LongWord; F: PVVVS); begin AddK('x V,V,V->Single', Addr, 9, R_KVVVS, F); end;
procedure AddVVVB(Addr: LongWord; F: PVVVB); begin AddK('x V,V,V->Boolean', Addr, 9, R_KVVVB, F); end;
procedure AddVVVV(Addr: LongWord; F: PVVVV); begin AddK('x V,V,V->V', Addr, 9, R_KVVVV, F); end;
procedure AddVVVVS(Addr: LongWord; F: PVVVVS); begin AddK('x 4 V->Single', Addr, 12, R_KVVVVS, F); end;
procedure AddQuQuQu(Addr: LongWord; F: PQuQuQu); begin AddK('x Quat,Quat->Quat', Addr, 8, R_KQuQuQu, F); end;
procedure AddQuM(Addr: LongWord; F: PQuM); begin AddK('x Quat->Matrix', Addr, 4, R_KQuM, F); end;
procedure AddFVQu(Addr: LongWord; F: PFVQu); begin AddK('x F,V->Quat', Addr, 4, R_KFVQu, F); end;
procedure AddQuQuFQu(Addr: LongWord; F: PQuQuFQu); begin AddK('x Quat,Quat,F->Quat', Addr, 9, R_KQuQuFQu, F); end;

procedure AddQuS(Addr: LongWord; F: PQuS); begin AddK('x Quat->Single', Addr, 4, R_KQuS, F); end;
procedure AddvarQu(Addr: LongWord; F: PvarQu); begin AddK('x var Quat', Addr, 4, R_KvarQu, F); end;

procedure AddVM(Addr: LongWord; F: PVM); begin AddK('x V->Matrix', Addr, 3, R_KVM, F); end;
procedure AddQQM(Addr: LongWord; F: PQQM); begin AddK('x Q,Q->Matrix', Addr, 8, R_KQQM, F); end;
procedure AddAMS(Addr: LongWord; F: PAMS); begin AddK('x AffineMatrix->Single', Addr, 9, R_KAMS, F); end;
procedure AddvarMV(Addr: LongWord; F: PvarMV); begin AddK('x var M,V', Addr, 16, R_KvarMV, F); end;
procedure AddVVQ(Addr: LongWord; F: PVVQ); begin AddK('x V,V->Plane', Addr, 6, R_KVVQ, F); end;
procedure AddQQQ(Addr: LongWord; F: PQQQ); begin AddK('x Q,Q->Q', Addr, 8, R_KQQQ, F); end;
procedure AddQQQS(Addr: LongWord; F: PQQQS); begin AddK('x Q,Q,Q->Single', Addr, 12, R_KQQQS, F); end;
procedure AddQQQB(Addr: LongWord; F: PQQQB); begin AddK('x Q,Q,Q->Boolean', Addr, 12, R_KQQQB, F); end;
procedure AddQQQE(Addr: LongWord; F: PQQQE); begin AddK('x Q,Q,Q->Extended', Addr, 12, R_KQQQE, F); end;
procedure AddVVVE(Addr: LongWord; F: PVVVE); begin AddK('x V,V,V->Extended', Addr, 9, R_KVVVE, F); end;
procedure AddClosest(Addr: LongWord; F: PClosest); begin AddK('x segments closest points', Addr, 12, R_KClosest, F, 0, GenSinglesPlain); end;
procedure AddEIE(Addr: LongWord; F: PEIE); begin AddK('x E,I->Extended', Addr, 1, R_KEIE, F, 1); end;
procedure AddSIE(Addr: LongWord; F: PSIE); begin AddK('x S,I->Extended', Addr, 1, R_KSIE, F, 1); end;
procedure AddEEE(Addr: LongWord; F: PEEE); begin AddK('x E,E->Extended', Addr, 2, R_KEEE, F); end;
procedure AddVV1(Addr: LongWord; F: PVV1); begin AddK('x V->V', Addr, 3, R_KVV1, F); end;
procedure AddQQ1(Addr: LongWord; F: PQQ1); begin AddK('x Q->Q', Addr, 4, R_KQQ1, F); end;
procedure AddvarQQ(Addr: LongWord; F: PvarQQ); begin AddK('x var Q,Q', Addr, 8, R_KvarQQ, F); end;
procedure AddQQQQ(Addr: LongWord; F: PQQQQ); begin AddK('x Q,Q,Q->Q', Addr, 12, R_KQQQQ, F); end;
procedure AddPlanes3(Addr: LongWord; F: PPlanes3); begin AddK('x 3 planes->point', Addr, 12, R_KPlanes3, F, 0, GenSinglesPlain); end;
procedure AddSSSW(Addr: LongWord; F: PSSSW); begin AddK('x S,S,S->Word', Addr, 3, R_KSSSW, F, 0, GenSinglesPlain); end;
procedure AddWSSS(Addr: LongWord; F: PWSSS); begin AddK('x W,S,S->Single', Addr, 2, R_KWSSS, F, 1); end;
procedure AddQQFQ(Addr: LongWord; F: PQQFQ); begin AddK('x Q,Q,F->Q', Addr, 9, R_KQQFQ, F); end;
procedure AddQQvarQF(Addr: LongWord; F: PQQvarQF); begin AddK('x Q,Q,var Q,F', Addr, 9, R_KQQvarQF, F); end;
procedure AddQQvarV(Addr: LongWord; F: PQQvarV); begin AddK('x Q,Q,var V', Addr, 8, R_KQQvarV, F); end;
procedure AddQQS(Addr: LongWord; F: PQQS); begin AddK('x Q,Q->Single', Addr, 8, R_KQQS, F); end;
procedure AddVVM(Addr: LongWord; F: PVVM); begin AddK('x V,V->Matrix', Addr, 6, R_KVVM, F); end;
procedure AddMVM(Addr: LongWord; F: PMVM); begin AddK('x M,V->Matrix', Addr, 16, R_KMVM, F); end;
procedure AddRayPlane(Addr: LongWord; F: PRayPlane); begin AddK('x ray-plane', Addr, 16, R_KRayPlane, F, 0, GenSinglesPlain); end;
procedure AddPointPlaneQ(Addr: LongWord; F: PPointPlaneQ); begin AddK('x point,dir,plane (Q)', Addr, 12, R_KPointPlaneQ, F, 0, GenSinglesPlain); end;
procedure AddPointPlaneV(Addr: LongWord; F: PPointPlaneV); begin AddK('x point,dir,plane (V)', Addr, 10, R_KPointPlaneV, F, 0, GenSinglesPlain); end;
procedure AddSphereI(Addr: LongWord; F: PSphereI); begin AddK('x ray-sphere count', Addr, 13, R_KSphereI, F, 0, GenSinglesPlain); end;
procedure AddSphereB(Addr: LongWord; F: PSphereB); begin AddK('x ray-sphere', Addr, 13, R_KSphereB, F, 0, GenSinglesPlain); end;
procedure AddQdQd(Addr: LongWord; F: PQdQd); begin AddK('x Quad->Quad', Addr, 12, R_KQdQd, F); end;
procedure AddvarQdF(Addr: LongWord; F: PvarQdF); begin AddK('x var Quad,F', Addr, 13, R_KvarQdF, F, 0, GenSinglesPlain); end;
procedure AddQdQdB(Addr: LongWord; F: PQdQdB); begin AddK('x Quad,Quad->Boolean', Addr, 14, R_KQdQdB, F); end;
procedure Addvar4V(Addr: LongWord; F: Pvar4V); begin AddK('x var 4 V', Addr, 12, R_Kvar4V, F, 0, GenSinglesPlain); end;
procedure AddSSRB(Addr: LongWord; F: PSSRB); begin AddK('x S,S,Rect->Boolean', Addr, 6, R_KSSRB, F, 0, GenSinglesPlain); end;
procedure AddRRB(Addr: LongWord; F: PRRB); begin AddK('x Rect,Rect->Boolean', Addr, 8, R_KRRB, F, 0, GenSinglesPlain); end;
procedure AddSSSRB(Addr: LongWord; F: PSSSRB); begin AddK('x S,S,S,Rect->Boolean', Addr, 7, R_KSSSRB, F, 0, GenSinglesPlain); end;
procedure AddCirc(Addr: LongWord; F: PCirc); begin AddK('x circles', Addr, 6, R_KCirc, F, 0, GenSinglesPlain); end;

procedure AddEuler(Addr: LongWord; F: PEuler); begin AddK('x Euler->Quat', Addr, 3, R_KEuler, F, 1); end;
procedure AddMatToEuler(Addr: LongWord; F: PMatToEuler); begin AddK('x Matrix->Euler', Addr, 16, R_KMatToEuler, F, 1); end;
procedure AddRayTri(Addr: LongWord; F: PRayTri); begin AddK('x ray-triangle', Addr, 16, R_KRayTri, F, 0, GenSinglesPlain); end;
procedure AddDecompose(Addr: LongWord; F: PDecompose); begin AddK('x matrix decompose', Addr, 16, R_KDecompose, F, 0, GenSinglesPlain); end;
procedure AddDivMod(Addr: LongWord; F: PDivMod); begin AddK('x DivMod', Addr, 0, R_KDivMod, F, 2); end;
procedure AddI64(Addr: LongWord; F: PI64); begin AddK('x Int64,Int64->Int64', Addr, 0, R_KI64, F, 4); end;
procedure AddDblM(Addr: LongWord; F: PDblM); begin AddK('x Matrix->Double matrix', Addr, 16, R_KDblM, F); end;
procedure AddAffM(Addr: LongWord; F: PAffM); begin AddK('x Matrix->Affine matrix', Addr, 16, R_KAffM, F); end;
procedure AddFrustum(Addr: LongWord; F: PFrustum); begin AddK('x Matrix->Frustum', Addr, 16, R_KFrustum, F, 0, GenSinglesPlain); end;
procedure AddInFrustum(Addr: LongWord; F: PInFrustum); begin AddK('x point in frustum', Addr, 16, R_KInFrustum, F, 0, GenSinglesPlain); end;
procedure AddInFrustumR(Addr: LongWord; F: PInFrustumR); begin AddK('x sphere in frustum', Addr, 16, R_KInFrustumR, F, 0, GenSinglesPlain); end;
procedure AddToWords(Addr: LongWord; F: PToWords); begin AddK('x V->words', Addr, 5, R_KToWords, F, 0, GenSinglesPlain); end;
procedure AddFromWords(Addr: LongWord; F: PFromWords); begin AddK('x words->V', Addr, 5, R_KFromWords, F, 3, GenSinglesPlain); end;
procedure AddVAMV(Addr: LongWord; F: PVAMV); begin AddK('x V,AffineMatrix->V', Addr, 12, R_KVAMV, F); end;
procedure AddQd3B(Addr: LongWord; F: PQd3B); begin AddK('x 3 Quads->Boolean', Addr, 16, R_KQd3B, F, 0, GenSinglesPlain); end;
procedure AddvarQdQd(Addr: LongWord; F: PvarQdQd); begin AddK('x var Quad,Quad', Addr, 16, R_KvarQdQd, F, 0, GenSinglesPlain); end;
procedure AddvarQdvarQd(Addr: LongWord; F: PvarQdvarQd); begin AddK('x var Quad,var Quad', Addr, 16, R_KvarQdvarQd, F, 0, GenSinglesPlain); end;
procedure Add2f2f2f(Addr: LongWord; F: P2f2f2f); begin AddK('x 2f,2f->2f', Addr, 4, R_K2f2f2f, F); end;
procedure Add2fF2f(Addr: LongWord; F: P2fF2f); begin AddK('x 2f,F->2f', Addr, 3, R_K2fF2f, F); end;
procedure AddSwapF(Addr: LongWord; F: PSwapF); begin AddK('x SwapF', Addr, 2, R_KSwapF, F); end;
procedure AddM2BByte(Addr: LongWord; F: PM2BByte); begin AddK('x Matrix2B->Byte', Addr, 0, R_KM2BByte, F, 1); end;
procedure AddM2BInt(Addr: LongWord; F: PM2BInt); begin AddK('x Matrix2B->Integer', Addr, 0, R_KM2BInt, F, 1); end;
procedure AddM2LInt(Addr: LongWord; F: PM2LInt); begin AddK('x Matrix2L->Integer', Addr, 0, R_KM2LInt, F, 4); end;
procedure AddM2LMake(Addr: LongWord; F: PM2LMake); begin AddK('x Matrix2L make', Addr, 0, R_KM2LMake, F, 4); end;
procedure AddM2BB(Addr: LongWord; F: PM2BB); begin AddK('x Matrix2B,Matrix2B->Boolean', Addr, 0, R_KM2BB, F, 2); end;
procedure AddM2BM2B(Addr: LongWord; F: PM2BM2B); begin AddK('x Matrix2B,Matrix2B->Matrix2B', Addr, 0, R_KM2BM2B, F, 2); end;
procedure AddvarQd(Addr: LongWord; F: PvarQd); begin AddK('x var Quad', Addr, 12, R_KvarQd, F); end;

{ ---- part 6: OSWUtils strings, number <-> text, CRC-32, XHash, colours, Perlin noise, splines (strings of the
  original come back through its memory manager, which is this program's heap) ---- }

var
  DStrBufs: array[0..2, 0..1023] of Byte;

{ like DStr, in one of three slots (routines with several string arguments) }
function DStrN(const S: AnsiString; Slot: Integer): Pointer;
var
  L: Integer;
begin
  L := Length(S);
  if L = 0 then
    Exit(nil);
  if L > 1000 then
    L := 1000;
  PInteger(@DStrBufs[Slot, 0])^ := -1;
  PInteger(@DStrBufs[Slot, 4])^ := L;
  Move(PAnsiChar(S)^, DStrBufs[Slot, 8], L);
  DStrBufs[Slot, 8 + L] := 0;
  Result := @DStrBufs[Slot, 8];
end;

{ an AnsiString of the original (nil = '') }
function OStr(P: Pointer): AnsiString;
begin
  if P = nil then
    Result := ''
  else
    SetString(Result, PAnsiChar(P), PInteger(PAnsiChar(P) - 4)^);
end;

type
  OStrStr = procedure(S: Pointer; var R: Pointer);
  OStrB = function(S: Pointer): Boolean;
  OStrI = function(S: Pointer): Integer;
  OChB = function(C: AnsiChar): Boolean;
  OStrChB = function(S: Pointer; D: AnsiChar): Boolean;
  OStrChChI = function(S: Pointer; D, Q: AnsiChar): Integer;
  OStrChChIStr = procedure(S: Pointer; D, Q: AnsiChar; Index: Integer; var R: Pointer);
  OKeyIdx = function(S: Pointer; var Base, Extra: Pointer): Integer;
  OTryGame = function(S: Pointer; var V: Extended): Boolean;
  OExtStr = procedure(V: Extended; var R: Pointer);
  OPtrStr = procedure(P: Pointer; var R: Pointer);
  OPPStr = procedure(P: Pointer; N: Integer; var R: Pointer);
  OIIStr = procedure(V, D: Integer; var R: Pointer);
  OIStr = procedure(V: Integer; var R: Pointer);
  OPtrPtrPtr = procedure(S, D, R: Pointer);
  OII1 = function(V: Integer): Integer;
  OPI = function(P: Pointer; N: Integer): LongWord;
  OLwB = function(V: LongWord; C: Byte): LongWord;
  O4B = function(R, G, B, A: Byte): LongWord;
  OLwP = procedure(C: LongWord; V: Pointer);
  OLerp = procedure(Self: Pointer; C1, C2: LongWord; T: Single; R: Pointer);
  OPtrS = function(P: Pointer): Single;
  OSelfI = procedure(Self: Pointer; Seed: Integer);
  OSelfSS = function(Self: Pointer; X, Y: Single): Single;
  OSelfIISS = function(Self: Pointer; A, B: Integer; X, Y: Single): Single;
  OPIP = function(P: Pointer; N: Integer): Pointer;
  OPISS = function(P: Pointer; N: Integer; X: Single): Single;
  TPtrArr = array[0..1023] of Pointer;
  PPtrArr = ^TPtrArr;

procedure GenHex(Index: Integer; var I: TInp);
const
  Pieces: array[0..15] of AnsiString = ('#', '$', ' ', #9, '0', 'F', 'a', 'f', 'G', 'z', '12', 'AB', 'ff', '7',
    '-', #0);
var
  K, N: Integer;
begin
  I.S := '';
  N := Integer(Rnd mod 12);
  for K := 1 to N do
    I.S := I.S + Pieces[Rnd mod 16];
  if Rnd mod 3 = 0 then
    I.S := '#' + IntToHex(Integer(Rnd), 1 + Integer(Rnd mod 8));
  if Rnd mod 5 = 0 then
    I.S := ' $' + LowerCase(IntToHex(Integer(Rnd), 2 * (1 + Integer(Rnd mod 4)))) + ' ';
  I.I[0] := Integer(Rnd and $FF);
  I.I[1] := Integer(Rnd);
  for K := 0 to 7 do
    I.F[K] := GenS(K);
  if Rnd mod 2 = 0 then
    for K := 0 to 7 do
      I.F[K] := RndF(-0.2, 1.2);
end;

procedure GenDelim(Index: Integer; var I: TInp);
const
  Pieces: array[0..19] of AnsiString = ('a', 'bc', '1', '23', '-4', ' ', '  ', #9, ',', ',', '[', ']', '"', '"',
    '''', ';', 'x"y', '""', '[1]', '[2,3]');
  Dl: array[0..3] of AnsiChar = (',', '[', ';', ' ');
  Qt: array[0..2] of AnsiChar = ('"', '''', '[');
var
  K, N: Integer;
begin
  I.S := '';
  N := Integer(Rnd mod 14);
  for K := 1 to N do
    I.S := I.S + Pieces[Rnd mod 20];
  if Rnd mod 4 = 0 then
    I.S := 'key[' + IntToStr(Integer(Rnd mod 100)) + ',' + IntToStr(Integer(Rnd mod 100) - 50) + '][' +
      IntToStr(Integer(Rnd)) + ']';
  I.I[0] := Ord(Dl[Rnd mod 4]);
  I.I[1] := Ord(Qt[Rnd mod 3]);
  I.I[2] := Integer(Rnd mod 8) - 1;
end;

procedure GenQuoted(Index: Integer; var I: TInp);
begin
  GenDelim(Index, I);
  if Rnd mod 2 = 0 then
    I.S := '"' + I.S;
  if Rnd mod 4 = 0 then
    I.S := I.S + '"';
end;

procedure GenNumText2(Index: Integer; var I: TInp);
begin
  GenNumText(Index, I);
  if Rnd mod 4 = 0 then
    I.S := ' ' + I.S;
  if Rnd mod 4 = 0 then
    I.S := I.S + ' ';
  if Rnd mod 6 = 0 then
    I.S := StringReplace(I.S, '.', ',', []);
  I.E[0] := GenExt(Index);
end;

procedure R_RoundPow2(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutI(O, OII1(OA($89A218))(I.I[0])) else PutI(O, Sub_0089A218(I.I[0]));
end;

procedure GenPow2(Index: Integer; var I: TInp);
begin
  case Index mod 4 of
    0: I.I[0] := Integer(Rnd mod 70000) - 100;
    1: I.I[0] := 1 shl (Rnd mod 31) + Integer(Rnd mod 3) - 1;
    2: I.I[0] := Integer(Rnd);
  else
    I.I[0] := Integer(Rnd mod 9) - 4;
  end;
  if I.I[0] > $40000000 then
    I.I[0] := I.I[0] and $3FFFFFFF;  { above 2^30 both loop for ever (the doubling overflows to 0) }
end;

procedure R_TryGame(Side: Integer; var I: TInp; var O: TOut);
var
  V: Extended;
  R: Boolean;
begin
  V := -7;
  if Side = 0 then R := OTryGame(OA($89A3C0))(DStr(I.S), V) else R := Sub_0089A3C0(I.S, V);
  PutBool(O, R);
  PutE(O, V);
end;

procedure R_GameStrToFloatDef(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutE(O, OStrToFloatDef(OA($89A5D4))(DStr(I.S), I.E[0]))
  else PutE(O, Sub_0089A5D4(I.S, I.E[0]));
end;

procedure R_FloatToStrDot(Side: Integer; var I: TInp; var O: TOut);
var
  R: Pointer;
begin
  if Side = 0 then
  begin
    R := nil;
    OExtStr(OA($89A60C))(I.E[0], R);
    O.Text := OStr(R);
  end
  else
    O.Text := Sub_0089A60C(I.E[0]);
end;

procedure R_D7FloatToStr(Side: Integer; var I: TInp; var O: TOut);
var
  R: Pointer;
begin
  if Side = 0 then
  begin
    R := nil;
    OExtStr(OA($40EA70))(I.E[0], R);
    O.Text := OStr(R);
  end
  else
    O.Text := D7FloatToStr(I.E[0]);
end;

procedure R_IsHexChar(Side: Integer; var I: TInp; var O: TOut);
var
  C: AnsiChar;
begin
  C := AnsiChar(I.I[0]);
  if Side = 0 then PutBool(O, OChB(OA($89A850))(C)) else PutBool(O, Sub_0089A850(C));
end;

procedure R_HexTrim(Side: Integer; var I: TInp; var O: TOut);
var
  R: Pointer;
begin
  if Side = 0 then
  begin
    R := nil;
    OStrStr(OA($89A868))(DStr(I.S), R);
    O.Text := OStr(R);
  end
  else
    O.Text := Sub_0089A868(I.S);
end;

procedure R_Trim(Side: Integer; var I: TInp; var O: TOut);
var
  R: Pointer;
begin
  if Side = 0 then
  begin
    R := nil;
    OStrStr(OA($40C138))(DStr(I.S), R);
    O.Text := OStr(R);
  end
  else
    O.Text := Trim(I.S);
end;

procedure R_IsHexString(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutBool(O, OStrB(OA($89A8E8))(DStr(I.S))) else PutBool(O, Sub_0089A8E8(I.S));
end;

procedure R_HexByteCount(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutI(O, OStrI(OA($89A980))(DStr(I.S))) else PutI(O, Sub_0089A980(I.S));
end;

procedure R_ColorToHex(Side: Integer; var I: TInp; var O: TOut);
var
  C: TVector;
  R: Pointer;
begin
  C := Q4(I, 0);
  if Side = 0 then
  begin
    R := nil;
    OPtrStr(OA($89AA14))(@C, R);
    O.Text := OStr(R);
  end
  else
    O.Text := Sub_0089AA14(C);
end;

procedure R_IntToHex(Side: Integer; var I: TInp; var O: TOut);
var
  R: Pointer;
  D: Integer;
begin
  D := I.I[0] mod 12;
  if Side = 0 then
  begin
    R := nil;
    OIIStr(OA($40C950))(I.I[1], D, R);
    O.Text := OStr(R);
  end
  else
    O.Text := IntToHex(I.I[1], D);
end;

procedure R_IntToStr(Side: Integer; var I: TInp; var O: TOut);
var
  R: Pointer;
begin
  if Side = 0 then
  begin
    R := nil;
    OIStr(OA($40C758))(I.I[1], R);
    O.Text := OStr(R);
  end
  else
    O.Text := IntToStr(I.I[1]);
end;

procedure R_HexToColor3(Side: Integer; var I: TInp; var O: TOut);
var
  D, R: TAffineVector;
begin
  D := V3(I, 4);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OPtrPtrPtr(OA($89AB14))(DStr(I.S), @D, @R) else R := Sub_0089AB14(I.S, D);
  PutV(O, R);
end;

procedure R_HexToColor4(Side: Integer; var I: TInp; var O: TOut);
var
  D, R: TVector;
begin
  D := Q4(I, 4);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OPtrPtrPtr(OA($89ACB0))(DStr(I.S), @D, @R) else R := Sub_0089ACB0(I.S, D);
  PutQ(O, R);
end;

procedure R_DelimExists(Side: Integer; var I: TInp; var O: TOut);
var
  D: AnsiChar;
begin
  D := AnsiChar(I.I[0]);
  if Side = 0 then PutBool(O, OStrChB(OA($89AF80))(DStr(I.S), D)) else PutBool(O, Sub_0089AF80(I.S, D));
end;

procedure R_DelimCount(Side: Integer; var I: TInp; var O: TOut);
var
  D, Q: AnsiChar;
begin
  D := AnsiChar(I.I[0]);
  Q := AnsiChar(I.I[1]);
  if Side = 0 then PutI(O, OStrChChI(OA($89AFC0))(DStr(I.S), D, Q)) else PutI(O, Sub_0089AFC0(I.S, D, Q));
end;

procedure R_DelimByIndex(Side: Integer; var I: TInp; var O: TOut);
var
  D, Q: AnsiChar;
  R: Pointer;
begin
  D := AnsiChar(I.I[0]);
  Q := AnsiChar(I.I[1]);
  if Side = 0 then
  begin
    R := nil;
    OStrChChIStr(OA($89B0B8))(DStr(I.S), D, Q, I.I[2], R);
    O.Text := OStr(R);
  end
  else
    O.Text := Sub_0089B0B8(I.S, D, Q, I.I[2]);
end;

procedure R_KeyIndices(Side: Integer; var I: TInp; var O: TOut);
var
  B, E: Pointer;
  SB, SE: AnsiString;
begin
  if Side = 0 then
  begin
    B := nil;
    E := nil;
    PutI(O, OKeyIdx(OA($89B208))(DStr(I.S), B, E));
    O.Text := OStr(B) + '|' + OStr(E);
  end
  else
  begin
    PutI(O, Sub_0089B208(I.S, SB, SE));
    O.Text := SB + '|' + SE;
  end;
end;

type
  OQuoted = procedure(var Src: PAnsiChar; Quote: AnsiChar; var R: Pointer);

procedure R_ExtractQuoted(Side: Integer; var I: TInp; var O: TOut);
var
  Buf: array[0..1023] of AnsiChar;
  P: PAnsiChar;
  R: Pointer;
  Q: AnsiChar;
begin
  StrPLCopy(Buf, I.S, 1000);
  P := @Buf[0];
  Q := AnsiChar(I.I[1]);
  if Rnd mod 2 = 0 then
    Q := '"';
  if Side = 0 then
  begin
    R := nil;
    OQuoted(OA($40C38C))(P, Q, R);
    O.Text := OStr(R);
  end
  else
    O.Text := D7AnsiExtractQuotedStr(P, Q);
  if P = nil then PutI(O, -1) else PutI(O, P - PAnsiChar(@Buf[0]));
end;

{ the original copies past the end of its result for an unterminated string with doubled quotes: into the
  empty-string constant in the code section when the result is empty (an access violation in the game too) }
function KnownQuotedAV(const I: TInp; const O0, O1: TOut): Boolean;
begin
  Result := O0.Exc = 'EAccessViolation';
end;

procedure R_CRCStr(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutI(O, Integer(OStrI(OA($4A1390))(DStr(I.S)))) else PutI(O, Integer(Sub_004A1390(I.S)));
end;

procedure R_CRCBuf(Side: Integer; var I: TInp; var O: TOut);
var
  N: Integer;
begin
  N := Length(I.S) - Integer(Rnd mod 3);
  if Side = 0 then PutI(O, Integer(OPI(OA($4A13D0))(PAnsiChar(I.S), N)))
  else PutI(O, Integer(Sub_004A13D0(PAnsiChar(I.S), N)));
end;

procedure R_Rol(Side: Integer; var I: TInp; var O: TOut);
var
  C: Byte;
begin
  C := Byte(I.I[0]);
  if Side = 0 then PutI(O, Integer(OLwB(OA($6BCEBC))(LongWord(I.I[1]), C)))
  else PutI(O, Integer(Sub_006BCEBC(LongWord(I.I[1]), C)));
end;

procedure R_HexOfBuf(Side: Integer; var I: TInp; var O: TOut);
var
  R, P: Pointer;
  N: Integer;
begin
  N := Length(I.S) - Integer(Rnd mod 3);
  P := PAnsiChar(I.S);
  if Rnd mod 16 = 0 then
    P := nil;
  if Side = 0 then
  begin
    R := nil;
    OPPStr(OA($6BE410))(P, N, R);
    O.Text := OStr(R);
  end
  else
    O.Text := Sub_006BE410(P, N);
end;

procedure R_MakeRGBA(Side: Integer; var I: TInp; var O: TOut);
var
  C: TRGBA;
  B: array[0..3] of Byte;
begin
  Move(I.I[1], B, 4);
  if Side = 0 then PutI(O, Integer(O4B(OA($584850))(B[0], B[1], B[2], B[3])))
  else
  begin
    C := Sub_00584850(B[0], B[1], B[2], B[3]);
    PutI(O, PInteger(@C)^);
  end;
end;

procedure R_RGBAToVector(Side: Integer; var I: TInp; var O: TOut);
var
  C: TRGBA;
  V: TVector;
begin
  Move(I.I[1], C, 4);
  FillChar(V, SizeOf(V), $CC);
  if Side = 0 then OLwP(OA($58486C))(LongWord(I.I[1]), @V) else Sub_0058486C(C, V);
  PutQ(O, V);
end;

procedure R_ColorLerp(Side: Integer; var I: TInp; var O: TOut);
var
  C1, C2: TRGBA;
  V: TVector;
begin
  Move(I.I[1], C1, 4);
  Move(I.I[2], C2, 4);
  FillChar(V, SizeOf(V), $CC);
  if Side = 0 then OLerp(OA($5882D8))(nil, LongWord(I.I[1]), LongWord(I.I[2]), I.F[0], @V)
  else V := TXColorTableInterface(nil).Sub_005882D8(C1, C2, I.F[0]);
  PutQ(O, V);
end;

procedure GenBytes(Index: Integer; var I: TInp);
begin
  GenSingles(Index, I);
  I.I[1] := Integer(Rnd);
  I.I[2] := Integer(Rnd);
  if Index mod 7 = 0 then
    I.I[1] := -1;
  if Index mod 11 = 0 then
    I.I[2] := 0;
  if Rnd mod 2 = 0 then
    I.F[0] := RndF(-0.5, 1.5);
end;

procedure R_Smooth(Side: Integer; var I: TInp; var O: TOut);
var
  T: Single;
begin
  T := I.F[0];
  if Side = 0 then PutS(O, OPtrS(OA($50BA2C))(@T)) else PutS(O, Sub_0050BA2C(T));
  PutS(O, T);
end;

var
  PerlinOrig: array[0..$1003] of Byte;
  PerlinPort: TOSWPerlin3DNoise;

procedure R_Perlin(Side: Integer; var I: TInp; var O: TOut);
var
  K: Integer;
  R: Single;
begin
  if Side = 0 then
  begin
    FillChar(PerlinOrig, SizeOf(PerlinOrig), 0);
    OSelfI(OA($50B918))(@PerlinOrig, I.I[0]);
    SetString(O.Text, PAnsiChar(@PerlinOrig[4]), $1000);
  end
  else
  begin
    if PerlinPort = nil then
      PerlinPort := TOSWPerlin3DNoise.Create(0);
    PerlinPort.Sub_0050B918(I.I[0]);
    SetString(O.Text, PAnsiChar(@PerlinPort.FPerm[0]), $1000);
  end;
  for K := 0 to 7 do
  begin
    if Side = 0 then R := OSelfSS(OA($50BA58))(@PerlinOrig, I.F[2 * K], I.F[2 * K + 1])
    else R := PerlinPort.Sub_0050BA58(I.F[2 * K], I.F[2 * K + 1]);
    PutS(O, R);
  end;
  for K := 0 to 3 do
  begin
    if Side = 0 then R := OSelfIISS(OA($50B9EC))(@PerlinOrig, I.I[1] + K, I.I[2] - K, I.F[K], I.F[K + 4])
    else R := PerlinPort.Sub_0050B9EC(I.I[1] + K, I.I[2] - K, I.F[K], I.F[K + 4]);
    PutS(O, R);
  end;
end;

procedure GenPerlin(Index: Integer; var I: TInp);
var
  K: Integer;
begin
  I.I[0] := Integer(Rnd);
  if Index < 8 then
    I.I[0] := Index - 2;
  I.I[1] := Integer(Rnd mod 600) - 300;
  I.I[2] := Integer(Rnd);
  for K := 0 to 15 do
    if Rnd mod 8 = 0 then
      I.F[K] := GenS(K)
    else
      I.F[K] := RndF(-300, 300);
end;

{ splines: Nb points in F[0..Nb-1] (Nb >= 2: GetMem(0) of the original gives nil, the routine writes to it) }
procedure GenSpline(Index: Integer; var I: TInp);
var
  K: Integer;
begin
  I.I[0] := 2 + Integer(Rnd mod 15);
  for K := 0 to 15 do
    if Rnd mod 16 = 0 then
      I.F[K] := GenS(K)
    else
      I.F[K] := RndF(-1000, 1000);
end;

procedure R_Cholesky(Side: Integer; var I: TInp; var O: TOut);
var
  P: PSplineFloatArray;
  K, Nb: Integer;
begin
  Nb := I.I[0];
  if Side = 0 then P := OPIP(OA($4AF500))(@I.F[0], Nb) else P := Sub_004AF500(@I.F[0], Nb);
  for K := 0 to Nb - 1 do
    PutS(O, P^[K]);
  FreeMem(P);
end;

procedure R_Hermite(Side: Integer; var I: TInp; var O: TOut);
var
  M: PPtrArr;
  K, J, Nb: Integer;
begin
  Nb := 2 + I.I[0] mod 6;
  I.I[0] := Nb;
  if Side = 0 then M := OPIP(OA($4AF6CC))(@I.F[0], Nb) else M := Sub_004AF6CC(@I.F[0], Nb);
  for K := 0 to Nb - 2 do
  begin
    for J := 0 to 3 do
      PutS(O, PSplineFloatArray(M^[K])^[J]);
    FreeMem(M^[K]);
  end;
  FreeMem(M);
end;

procedure R_SplineValue(Side: Integer; var I: TInp; var O: TOut);
var
  M: PPtrArr;
  K, Nb: Integer;
  X: Single;
begin
  Nb := I.I[0];
  M := Sub_004AF6CC(@I.F[0], Nb);
  for K := 0 to 7 do
  begin
    X := BitsS(Rnd);
    if Rnd mod 8 <> 0 then
      X := RndF(-2, Nb + 1);
    if Rnd mod 8 = 0 then
      X := Integer(Rnd mod LongWord(Nb + 2)) - 1;
    if Side = 0 then PutS(O, OPISS(OA($4AF8C0))(M, Nb, X)) else PutS(O, Sub_004AF8C0(M, Nb, X));
  end;
  for K := 0 to Nb - 2 do
    FreeMem(M^[K]);
  FreeMem(M);
end;

type
  PSSnc = function(X: Single): Single;

procedure AddSIx(Addr: LongWord; F: PSIc); begin AddK('x S->Integer (specials)', Addr, 1, R_KSI, F, 0, GenSingles); end;
procedure AddSSnc(Addr: LongWord; F: PSSnc); begin AddK('x S->Single', Addr, 1, R_KSS1, F); end;

procedure AddP(const Name: string; Addr: LongWord; NF, NE, NI: Integer; HasS: Boolean; Gen: TGenProc;
  Run: TRunProc);
begin
  Add(Name, Addr, NF, NE, NI, HasS, Gen, Run);
end;

procedure Register6;
begin
  AddP('OSWUtils.RoundUpToPowerOf2', $89A218, 0, 0, 1, False, GenPow2, R_RoundPow2);
  AddP('OSWUtils.TryStrToFloat(game)', $89A3C0, 0, 0, 0, True, GenNumText2, R_TryGame);
  AddP('OSWUtils.StrToFloatDef', $89A5D4, 0, 1, 0, True, GenNumText2, R_GameStrToFloatDef);
  AddP('OSWUtils.FloatToStrDot', $89A60C, 0, 1, 0, False, GenExts, R_FloatToStrDot);
  AddP('SysUtils.FloatToStr', $40EA70, 0, 1, 0, False, GenExts, R_D7FloatToStr);
  AddP('OSWUtils.IsHexChar', $89A850, 0, 0, 1, False, GenHex, R_IsHexChar);
  AddP('OSWUtils.HexTrim', $89A868, 0, 0, 0, True, GenHex, R_HexTrim);
  AddP('SysUtils.Trim', $40C138, 0, 0, 0, True, GenHex, R_Trim);
  AddP('OSWUtils.IsHexString', $89A8E8, 0, 0, 0, True, GenHex, R_IsHexString);
  AddP('OSWUtils.HexByteCount', $89A980, 0, 0, 0, True, GenHex, R_HexByteCount);
  AddP('OSWUtils.ColorToHex', $89AA14, 4, 0, 0, False, GenHex, R_ColorToHex);
  AddP('SysUtils.IntToHex', $40C950, 0, 0, 2, False, GenHex, R_IntToHex);
  AddP('SysUtils.IntToStr', $40C758, 0, 0, 2, False, GenHex, R_IntToStr);
  AddP('OSWUtils.HexToColor3', $89AB14, 8, 0, 0, True, GenHex, R_HexToColor3);
  AddP('OSWUtils.HexToColor4', $89ACB0, 8, 0, 0, True, GenHex, R_HexToColor4);
  AddP('OSWUtils.IsDelimiterCharExists', $89AF80, 0, 0, 1, True, GenDelim, R_DelimExists);
  AddP('OSWUtils.GetDelimiterStringCount', $89AFC0, 0, 0, 2, True, GenDelim, R_DelimCount);
  Tests[High(Tests)].Known := KnownQuotedAV;
  AddP('OSWUtils.GetDelimiterStringByIndex', $89B0B8, 0, 0, 3, True, GenDelim, R_DelimByIndex);
  Tests[High(Tests)].Known := KnownQuotedAV;
  AddP('OSWUtils.DoParseKeyIndices', $89B208, 0, 0, 0, True, GenDelim, R_KeyIndices);
  Tests[High(Tests)].Known := KnownQuotedAV;
  AddP('SysUtils.AnsiExtractQuotedStr', $40C38C, 0, 0, 2, True, GenQuoted, R_ExtractQuoted);
  Tests[High(Tests)].Known := KnownQuotedAV;
  AddP('OSWZipFile.CRC32(string)', $4A1390, 0, 0, 0, True, GenText, R_CRCStr);
  AddP('OSWZipFile.CRC32(buffer)', $4A13D0, 0, 0, 0, True, GenText, R_CRCBuf);
  AddP('XHash.RotateLeft', $6BCEBC, 0, 0, 2, False, GenBytes, R_Rol);
  AddP('XHash.HexOfBuffer', $6BE410, 0, 0, 0, True, GenText, R_HexOfBuf);
  AddP('XColorTable.MakeRGBA', $584850, 0, 0, 2, False, GenBytes, R_MakeRGBA);
  AddP('XColorTable.RGBAToVector', $58486C, 0, 0, 2, False, GenBytes, R_RGBAToVector);
  AddP('XColorTable.ColorLerp', $5882D8, 1, 0, 3, False, GenBytes, R_ColorLerp);
  AddSSnc($84B0DC, Sub_0084B0DC);
  Tests[High(Tests)].Name := 'XCollisionMask.Sign 0x84B0DC';
  AddSSnc($84B66C, Sub_0084B66C);
  Tests[High(Tests)].Name := 'XCollisionMask.Sign 0x84B66C';
  AddSSnc($84BC5C, Sub_0084BC5C);
  Tests[High(Tests)].Name := 'XCollisionMask.Sign 0x84BC5C';
  { the S->Integer roundings again with the special values (out of the Integer range, INF, NaN) }
  AddSIx($4A698C, Sub_004A698C);
  AddSIx($4A6A5C, Sub_004A6A5C);
  AddSIx($4A6A6C, Sub_004A6A6C);
  AddSIx($4A6AA0, Sub_004A6AA0);
  AddSIx($4A6AD4, Sub_004A6AD4);
  AddSIx($4A6AF8, Sub_004A6AF8);
  AddP('OSWPerlinNoise.SmoothStep', $50BA2C, 1, 0, 0, False, GenSingles, R_Smooth);
  AddP('OSWPerlinNoise.Tables+Noise', $50B918, 16, 0, 3, False, GenPerlin, R_Perlin);
  AddP('OSWSpline.CholeskyTriDiag', $4AF500, 16, 0, 1, False, GenSpline, R_Cholesky);
  AddP('OSWSpline.InterpolationHermite', $4AF6CC, 8, 0, 1, False, GenSpline, R_Hermite);
  AddP('OSWSpline.ValeurSpline', $4AF8C0, 16, 0, 1, False, GenSpline, R_SplineValue);
end;

{ ---- part 7: the OSWGeometry / XMath routines not covered above (vector helpers, combinations, lerps,
  rotations about an axis) ---- }

type
  OVVF = procedure(A, B: Pointer; F: Single);
  OVVVF = procedure(A, B, C: Pointer; F: Single);
  OVVRFF = procedure(A, B, R: Pointer; F1, F2: Single);
  OVS = function(A: Pointer): Extended;
  OSinCosE = procedure(Theta: Extended; S, C: Pointer);
  OByteB = function(B: Byte): Boolean;
  OLerpN = procedure(Src1, Src2: Pointer; T: Single; N: Integer; Dest: Pointer);

  PQFV7 = function(const V: TVector; const Value: Single): TAffineVector;
  PvarVV7 = procedure(var V1: TAffineVector; const V2: TAffineVector);
  PvarVQ7 = procedure(var V1: TAffineVector; const V2: TVector);
  PVVvarQ7 = procedure(const V1, V2: TAffineVector; var VR: TVector);
  PQVvarQ7 = procedure(const V1: TVector; const V2: TAffineVector; var VR: TVector);
  PvarQF7 = procedure(var V: TVector; const Factor: Single);
  PQFQ7 = function(const V: TVector; const Factor: Single): TVector;
  PQFvarQ7 = procedure(const V: TVector; const Factor: Single; var VR: TVector);
  PVFvarV7 = procedure(const V: TAffineVector; const Factor: Single; var VR: TAffineVector);
  PQVE7 = function(const V1: TVector; const V2: TAffineVector): Extended;
  PMMB7 = function(const M1, M2: TMatrix): Boolean;
  PQS7 = function(const V: TVector): Single;
  PSinCosE7 = procedure(const Theta: Extended; var Sine, Cosine: Extended);
  PvarQVF7 = procedure(var V: TVector; const Axis: TAffineVector; const Angle: Single);
  PvarVVF7 = procedure(var V: TAffineVector; const Axis: TAffineVector; const Angle: Single);
  PQVFQ7 = function(const V: TVector; const Axis: TAffineVector; const Angle: Single): TVector;
  PQQFFQ7 = function(const V1, V2: TVector; const F1, F2: Single): TVector;
  PQQFFvarQ7 = procedure(const V1, V2: TVector; const F1, F2: Single; var VR: TVector);
  PQQFvarQ7 = procedure(const V1, V2: TVector; const F: Single; var VR: TVector);
  PVVvarVF7 = procedure(const V1, V2: TAffineVector; var VR: TAffineVector; const F: Single);
  PMMFM7 = function(const M1, M2: TMatrix; const T: Single): TMatrix;
  PvarVVvarF7 = procedure(var VR: TAffineVector; const V: TAffineVector; var F: Single);
  PvarQQvarF7 = procedure(var VR: TVector; const V: TVector; var F: Single);
  PvarVVMF7 = procedure(var VR: TAffineVector; const V: TAffineVector; const M: TMatrix; const F: Single);
  PMvarMvarF7 = procedure(const Src: TMatrix; var Dest: TMatrix; var Scale: Single);
  PByteB7 = function(B: Byte): Boolean;
  Pvar2f2f7 = procedure(var V: TVector2f; const W: TVector2f);
  PLerpN7 = procedure(const Src1, Src2: Pointer; const T: Single; const N: Integer; Dest: Pointer);

procedure R7_QFV(Side: Integer; var I: TInp; var O: TOut);
var
  A: TVector;
  R: TAffineVector;
begin
  A := Q4(I, 0);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVRF(OA(GCur^.Addr))(@A, @R, I.F[4]) else R := PQFV7(GCur^.Port)(A, I.F[4]);
  PutV(O, R);
end;

procedure R7_varVV(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  if Side = 0 then OVR(OA(GCur^.Addr))(@A, @B) else PvarVV7(GCur^.Port)(A, B);
  PutV(O, A);
end;

procedure R7_varVQ(Side: Integer; var I: TInp; var O: TOut);
var
  A: TAffineVector;
  B: TVector;
begin
  A := V3(I, 0);
  B := Q4(I, 3);
  if Side = 0 then OVR(OA(GCur^.Addr))(@A, @B) else PvarVQ7(GCur^.Port)(A, B);
  PutV(O, A);
end;

procedure R7_VVvarQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TAffineVector;
  R: TVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  R := Q4(I, 6);
  if Side = 0 then OVVR(OA(GCur^.Addr))(@A, @B, @R) else PVVvarQ7(GCur^.Port)(A, B, R);
  PutQ(O, R);
end;

procedure R7_QVvarQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, R: TVector;
  B: TAffineVector;
begin
  A := Q4(I, 0);
  B := V3(I, 4);
  R := Q4(I, 7);
  if Side = 0 then OVVR(OA(GCur^.Addr))(@A, @B, @R) else PQVvarQ7(GCur^.Port)(A, B, R);
  PutQ(O, R);
end;

procedure R7_varQF(Side: Integer; var I: TInp; var O: TOut);
var
  A: TVector;
begin
  A := Q4(I, 0);
  if Side = 0 then OVF(OA(GCur^.Addr))(@A, I.F[4]) else PvarQF7(GCur^.Port)(A, I.F[4]);
  PutQ(O, A);
end;

procedure R7_QFQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, R: TVector;
begin
  A := Q4(I, 0);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVRF(OA(GCur^.Addr))(@A, @R, I.F[4]) else R := PQFQ7(GCur^.Port)(A, I.F[4]);
  PutQ(O, R);
end;

procedure R7_QFvarQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, R: TVector;
begin
  A := Q4(I, 0);
  R := Q4(I, 5);
  if Side = 0 then OVRF(OA(GCur^.Addr))(@A, @R, I.F[4]) else PQFvarQ7(GCur^.Port)(A, I.F[4], R);
  PutQ(O, R);
end;

procedure R7_VFvarV(Side: Integer; var I: TInp; var O: TOut);
var
  A, R: TAffineVector;
begin
  A := V3(I, 0);
  R := V3(I, 4);
  if Side = 0 then OVRF(OA(GCur^.Addr))(@A, @R, I.F[3]) else PVFvarV7(GCur^.Port)(A, I.F[3], R);
  PutV(O, R);
end;

procedure R7_QVE(Side: Integer; var I: TInp; var O: TOut);
var
  A: TVector;
  B: TAffineVector;
begin
  A := Q4(I, 0);
  B := V3(I, 4);
  if Side = 0 then PutE(O, OVVE(OA(GCur^.Addr))(@A, @B)) else PutE(O, PQVE7(GCur^.Port)(A, B));
end;

procedure R7_MMB(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TMatrix;
begin
  A := M16(I, 0);
  B := A;
  if Rnd mod 2 = 0 then
    B := M16(I, Integer(Rnd mod 16));
  if Rnd mod 2 = 0 then
    B[Rnd mod 4][Rnd mod 4] := I.F[Rnd mod 16];
  if Side = 0 then PutBool(O, OVVB(OA(GCur^.Addr))(@A, @B)) else PutBool(O, PMMB7(GCur^.Port)(A, B));
end;

procedure R7_QS(Side: Integer; var I: TInp; var O: TOut);
var
  A: TVector;
begin
  A := Q4(I, 0);
  if Side = 0 then PutE(O, OVS(OA(GCur^.Addr))(@A)) else PutE(O, PQS7(GCur^.Port)(A));
end;

procedure R7_SinCosE(Side: Integer; var I: TInp; var O: TOut);
var
  T, S, C: Extended;
begin
  T := I.E[0];
  S := -1;
  C := -1;
  if Side = 0 then OSinCosE(OA(GCur^.Addr))(T, @S, @C) else PSinCosE7(GCur^.Port)(T, S, C);
  PutE(O, S);
  PutE(O, C);
end;

procedure R7_varQVF(Side: Integer; var I: TInp; var O: TOut);
var
  A: TVector;
  B: TAffineVector;
begin
  A := Q4(I, 0);
  B := V3(I, 4);
  if Side = 0 then OVVF(OA(GCur^.Addr))(@A, @B, I.F[7]) else PvarQVF7(GCur^.Port)(A, B, I.F[7]);
  PutQ(O, A);
end;

procedure R7_varVVF(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  if Side = 0 then OVVF(OA(GCur^.Addr))(@A, @B, I.F[6]) else PvarVVF7(GCur^.Port)(A, B, I.F[6]);
  PutV(O, A);
end;

procedure R7_QVFQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, R: TVector;
  B: TAffineVector;
begin
  A := Q4(I, 0);
  B := V3(I, 4);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVRF(OA(GCur^.Addr))(@A, @B, @R, I.F[7]) else R := PQVFQ7(GCur^.Port)(A, B, I.F[7]);
  PutQ(O, R);
end;

procedure R7_QQFFQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVRFF(OA(GCur^.Addr))(@A, @B, @R, I.F[8], I.F[9])
  else R := PQQFFQ7(GCur^.Port)(A, B, I.F[8], I.F[9]);
  PutQ(O, R);
end;

procedure R7_QQFFvarQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  R := Q4(I, 10);
  if Side = 0 then OVVRFF(OA(GCur^.Addr))(@A, @B, @R, I.F[8], I.F[9])
  else PQQFFvarQ7(GCur^.Port)(A, B, I.F[8], I.F[9], R);
  PutQ(O, R);
end;

procedure R7_QQFvarQ(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TVector;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  R := Q4(I, 9);
  if Side = 0 then OVVRF(OA(GCur^.Addr))(@A, @B, @R, I.F[8]) else PQQFvarQ7(GCur^.Port)(A, B, I.F[8], R);
  PutQ(O, R);
end;

procedure R7_VVvarVF(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  R := V3(I, 7);
  if Side = 0 then OVVRF(OA(GCur^.Addr))(@A, @B, @R, I.F[6]) else PVVvarVF7(GCur^.Port)(A, B, R, I.F[6]);
  PutV(O, R);
end;

procedure R7_MMFM(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: TMatrix;
  T: Single;
begin
  A := M16(I, 0);
  B := M16(I, 5);
  T := I.F[Rnd mod 16];
  if Rnd mod 2 = 0 then
    T := RndF(-0.5, 1.5);
  FillChar(R, SizeOf(R), $CC);
  if Side = 0 then OVVRF(OA(GCur^.Addr))(@A, @B, @R, T) else R := PMMFM7(GCur^.Port)(A, B, T);
  PutM(O, R);
end;

procedure R7_varVVvarF(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TAffineVector;
  F: Single;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  F := I.F[6];
  if Side = 0 then OVVR(OA(GCur^.Addr))(@A, @B, @F) else PvarVVvarF7(GCur^.Port)(A, B, F);
  PutV(O, A);
  PutS(O, F);
end;

procedure R7_varQQvarF(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TVector;
  F: Single;
begin
  A := Q4(I, 0);
  B := Q4(I, 4);
  F := I.F[8];
  if Side = 0 then OVVR(OA(GCur^.Addr))(@A, @B, @F) else PvarQQvarF7(GCur^.Port)(A, B, F);
  PutQ(O, A);
  PutS(O, F);
end;

procedure R7_varVVMF(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TAffineVector;
  M: TMatrix;
  F: Single;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  M := M16(I, 3);
  F := I.F[Rnd mod 16];
  if Side = 0 then OVVVF(OA(GCur^.Addr))(@A, @B, @M, F) else PvarVVMF7(GCur^.Port)(A, B, M, F);
  PutV(O, A);
end;

procedure R7_MvarMvarF(Side: Integer; var I: TInp; var O: TOut);
var
  A, R: TMatrix;
  F: Single;
begin
  A := M16(I, 0);
  R := M16(I, 9);
  F := I.F[Rnd mod 16];
  if Side = 0 then OVVR(OA(GCur^.Addr))(@A, @R, @F) else PMvarMvarF7(GCur^.Port)(A, R, F);
  PutM(O, R);
  PutS(O, F);
end;

procedure R7_ByteB(Side: Integer; var I: TInp; var O: TOut);
var
  B: Byte;
begin
  B := Byte(I.I[0]);
  if Side = 0 then PutI(O, Ord(OByteB(OA(GCur^.Addr))(B))) else PutI(O, Ord(PByteB7(GCur^.Port)(B)));
end;

procedure R7_var2f2f(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TVector2f;
begin
  A[0] := I.F[0];
  A[1] := I.F[1];
  B[0] := I.F[2];
  B[1] := I.F[3];
  if Side = 0 then OVR(OA(GCur^.Addr))(@A, @B) else Pvar2f2f7(GCur^.Port)(A, B);
  PutS(O, A[0]);
  PutS(O, A[1]);
end;

{ the lerps of arrays: N records (size per routine) of F[0..] and F[8..], the result into a buffer of 4 vectors }
procedure R7_LerpN(Side: Integer; var I: TInp; var O: TOut);
var
  A, B, R: array[0..15] of Single;
  N, K: Integer;
  T: Single;
begin
  N := I.I[0] mod 4;
  I.I[0] := N;
  for K := 0 to 15 do
  begin
    A[K] := I.F[K];
    B[K] := I.F[(K + 8) mod 16];
    R[K] := -77;
  end;
  T := RndF(-0.5, 1.5);
  if Rnd mod 4 = 0 then
    T := I.F[Rnd mod 16];
  if Side = 0 then OLerpN(OA(GCur^.Addr))(@A, @B, T, N, @R) else PLerpN7(GCur^.Port)(@A, @B, T, N, @R);
  for K := 0 to 15 do
    PutS(O, R[K]);
end;

procedure GenByte(Index: Integer; var I: TInp);
begin
  I.I[0] := Index and $FF;
end;

procedure Add7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; const PortFn; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, PortFn, NI, Gen);
end;

procedure A7_PByteB7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PByteB7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PLerpN7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PLerpN7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PMMB7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PMMB7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PMMFM7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PMMFM7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PMvarMvarF7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PMvarMvarF7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PQFQ7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PQFQ7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PQFV7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PQFV7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PQFvarQ7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PQFvarQ7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PQQFFQ7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PQQFFQ7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PQQFFvarQ7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PQQFFvarQ7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PQQFvarQ7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PQQFvarQ7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PQS7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PQS7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PQVE7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PQVE7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PQVFQ7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PQVFQ7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PQVvarQ7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PQVvarQ7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PSinCosE7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PSinCosE7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PVFvarV7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PVFvarV7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PVVvarQ7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PVVvarQ7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PVVvarVF7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PVVvarVF7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_Pvar2f2f7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: Pvar2f2f7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PvarQF7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PvarQF7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PvarQQvarF7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PvarQQvarF7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PvarQVF7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PvarQVF7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PvarVQ7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PvarVQ7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PvarVV7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PvarVV7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PvarVVF7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PvarVVF7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PvarVVMF7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PvarVVMF7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure A7_PvarVVvarF7(const Name: string; Addr: LongWord; NF: Integer; Run: TRunProc; F: PvarVVvarF7; NI: Integer = 0;
  Gen: TGenProc = nil);
begin
  AddK(Name, Addr, NF, Run, F, NI, Gen);
end;

procedure Register7;
begin
  A7_PQFV7('x Q,F->V', $4A23D4, 5, R7_QFV, Sub_004A23D4);
  A7_PQFV7('x Q,F->V', $4A260C, 5, R7_QFV, Sub_004A260C);
  A7_PvarVV7('x var V,V', $4A23F8, 6, R7_varVV, Sub_004A23F8);
  A7_PvarVV7('x var V,V', $4A2630, 6, R7_varVV, Sub_004A2630);
  A7_PvarVV7('x var V,V', $4A3648, 6, R7_varVV, Sub_004A3648);
  A7_PvarVQ7('x var V,Q', $4A2414, 7, R7_varVQ, Sub_004A2414);
  A7_PVVvarQ7('x V,V,var Q', $4A253C, 10, R7_VVvarQ, Sub_004A253C);
  A7_PQVvarQ7('x Q,V,var Q', $4A255C, 11, R7_QVvarQ, Sub_004A255C);
  A7_PvarQF7('x var Q,F', $4A35F4, 5, R7_varQF, Sub_004A35F4);
  A7_PQFQ7('x Q,F->Q', $4A36CC, 5, R7_QFQ, Sub_004A36CC);
  A7_PQFvarQ7('x Q,F,var Q', $4A36F8, 9, R7_QFvarQ, Sub_004A36F8);
  A7_PVFvarV7('x V,F,var V', $4A36AC, 7, R7_VFvarV, Sub_004A36AC);
  A7_PQVE7('x Q,V->Extended', $4A2A08, 7, R7_QVE, Sub_004A2A08);
  A7_PMMB7('x M,M->Boolean', $4A3768, 16, R7_MMB, Sub_004A3768);
  A7_PQS7('x Q->Single', $4A6D94, 4, R7_QS, Sub_004A6D94);
  AddVS($4A6D7C, Sub_004A6D7C);
  AddVVVS($4A6D20, Sub_004A6D20);
  AddEE($4A67D4, Sub_004A67D4);
  A7_PSinCosE7('x SinCos(Extended)', $4A6624, 0, R7_SinCosE, Sub_004A6624, 0, GenExts);
  Tests[High(Tests)].NE := 1;
  A7_PvarQVF7('x var Q,V,F', $4A3A48, 8, R7_varQVF, Sub_004A3A48);
  A7_PvarQVF7('x var Q,V,F', $4A3AC4, 8, R7_varQVF, Sub_004A3AC4);
  A7_PvarVVF7('x var V,V,F', $4A3A84, 7, R7_varVVF, Sub_004A3A84);
  A7_PQVFQ7('x Q,V,F->Q', $4A3B00, 8, R7_QVFQ, Sub_004A3B00);
  A7_PQVFQ7('x Q,V,F->Q', $4A3B68, 8, R7_QVFQ, Sub_004A3B68);
  AddVVFV($4A3B34, Sub_004A3B34);
  A7_PQQFFQ7('x Q,Q,F,F->Q', $4A2888, 10, R7_QQFFQ, Sub_004A2888);
  A7_PQQFFvarQ7('x Q,Q,F,F,var Q', $4A28D4, 14, R7_QQFFvarQ, Sub_004A28D4);
  A7_PQQFvarQ7('x Q,Q,F,var Q', $4A2968, 13, R7_QQFvarQ, Sub_004A2968);
  A7_PVVvarVF7('x V,V,var V,F', $4A27A4, 10, R7_VVvarVF, Sub_004A27A4);
  A7_PMMFM7('x M,M,T->M', $4A2C34, 16, R7_MMFM, Sub_004A2C34);
  A7_PvarVVvarF7('x var V,V,var F', $4A2694, 7, R7_varVVvarF, Sub_004A2694);
  A7_PvarVVvarF7('x var V,V,var F', $4A2784, 7, R7_varVVvarF, Sub_004A2784);
  A7_PvarVVvarF7('x var V,V,var F', $4A2868, 7, R7_varVVvarF, Sub_004A2868);
  A7_PvarQQvarF7('x var Q,Q,var F', $4A280C, 9, R7_varQQvarF, Sub_004A280C);
  A7_PvarVVMF7('x var V,V,M,F', $4A26B4, 16, R7_varVVMF, Sub_004A26B4);
  A7_PvarVVMF7('x var V,V,M,F', $4A2718, 16, R7_varVVMF, Sub_004A2718);
  A7_PMvarMvarF7('x M,var M,var F', $4A5110, 16, R7_MvarMvarF, Sub_004A5110);
  { 0x4A2F68 / 0x4A3084: 3DNow! code (femms, pfmul; the dispatchers below take it only when vSIMD = 1), an
    illegal instruction on this CPU: not compared }
  A7_PLerpN7('x lerp array', $4A2FDC, 16, R7_LerpN, Sub_004A2FDC, 1);
  A7_PLerpN7('x lerp array', $4A3140, 16, R7_LerpN, Sub_004A3140, 1);
  AddQQQ($4A238C, Sub_004A238C);
  AddQQQ($4A257C, Sub_004A257C);
  AddQQvarQ($4A25C4, Sub_004A25C4);
  AddvarQQ($4A2430, Sub_004A2430);
  AddvarQQ($4A264C, Sub_004A264C);
  AddvarQQ($4A3664, Sub_004A3664);
  A7_PByteB7('x Byte->Boolean', $50FC1C, 0, R7_ByteB, Sub_0050FC1C, 1, GenByte);
  A7_PByteB7('x Byte->Boolean', $50FC28, 0, R7_ByteB, Sub_0050FC28, 1, GenByte);
  A7_Pvar2f2f7('x var 2f,2f', $50FC34, 4, R7_var2f2f, Sub_0050FC34);
  A7_Pvar2f2f7('x var 2f,2f', $50FC40, 4, R7_var2f2f, Sub_0050FC40);
  A7_Pvar2f2f7('x var 2f,2f', $50FC70, 4, R7_var2f2f, Sub_0050FC70);
end;

{ ---- part 8: XMath quadrangles (fixed arrays of 4 points in the original, by reference; open arrays in the port)
  and the field of view ---- }

type
  OQdQdS = function(A, B: Pointer): Extended;
  OQdQdB = function(A, B: Pointer): Boolean;
  OQdSS = function(A: Pointer; X, Y: Single): Extended;
  OQdVV = function(A, P1, P2: Pointer): Extended;
  OFov = function(P, D: Pointer; Angle: Single; Pt: Pointer): Boolean;

  TQd8 = array[0..3] of TAffineVector;

{ two quadrangles of 4 points (x, z of F[0..7] and F[8..15], y from the seed): axis-aligned boxes, rotated ones or
  random points }
procedure GenQuads(Index: Integer; var I: TInp);
var
  K: Integer;
begin
  GenSinglesPlain(Index, I);
  if Index mod 3 = 0 then
    for K := 0 to 15 do
      I.F[K] := Round(RndF(-20, 20));
  I.I[0] := Integer(Rnd);
end;

function Quad8(const I: TInp; K0: Integer): TQd8;
var
  K: Integer;
begin
  for K := 0 to 3 do
  begin
    Result[K][0] := I.F[(K0 + 2 * K) mod 16];
    Result[K][1] := I.F[(K0 + 2 * K + 5) mod 16];
    Result[K][2] := I.F[(K0 + 2 * K + 1) mod 16];
  end;
end;

procedure R8_QdQdS(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TQd8;
begin
  A := Quad8(I, 0);
  B := Quad8(I, 8);
  if Side = 0 then PutE(O, OQdQdS(OA($510088))(@A, @B)) else PutE(O, Sub_00510088(A, B));
end;

procedure R8_QdQdB(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TQd8;
begin
  A := Quad8(I, 0);
  B := Quad8(I, 8);
  if Side = 0 then PutBool(O, OQdQdB(OA($510220))(@A, @B)) else PutBool(O, Sub_00510220(A, B));
end;

procedure R8_QdSS(Side: Integer; var I: TInp; var O: TOut);
var
  A: TQd8;
begin
  A := Quad8(I, 0);
  if Side = 0 then PutE(O, OQdSS(OA($510190))(@A, I.F[8], I.F[9])) else PutE(O, Sub_00510190(A, I.F[8], I.F[9]));
end;

procedure R8_QdVV(Side: Integer; var I: TInp; var O: TOut);
var
  A: TQd8;
  P1, P2: TAffineVector;
begin
  A := Quad8(I, 0);
  P1 := V3(I, 8);
  P2 := V3(I, 11);
  if Side = 0 then PutE(O, OQdVV(OA($510324))(@A, @P1, @P2)) else PutE(O, Sub_00510324(A, P1, P2));
end;

procedure R8_Fov(Side: Integer; var I: TInp; var O: TOut);
var
  P, D, Pt: TAffineVector;
begin
  P := V3(I, 0);
  D := V3(I, 3);
  Pt := V3(I, 6);
  if Side = 0 then PutBool(O, OFov(OA($510414))(@P, @D, I.F[9], @Pt)) else PutBool(O, Sub_00510414(P, D, I.F[9], Pt));
end;

procedure Register8;
begin
  Add('XMath.QuadranglesDistance', $510088, 16, 0, 0, False, GenQuads, R8_QdQdS);
  Add('XMath.QuadranglesIntersect', $510220, 16, 0, 0, False, GenQuads, R8_QdQdB);
  Add('XMath.QuadrangleDistanceToPoint', $510190, 10, 0, 0, False, GenQuads, R8_QdSS);
  Add('XMath.QuadrangleSegmentDistance', $510324, 14, 0, 0, False, GenQuads, R8_QdVV);
  Add('XMath.IsPointInFOV', $510414, 10, 0, 0, False, GenSingles, R8_Fov);
  Add('XMath.IsPointInFOV (plain)', $510414, 10, 0, 0, False, GenSinglesPlain, R8_Fov);
end;

{ ---- part 9: ValueReader (enumeration names and their parsers, packing, launch angle), OSWParticleFX mode
  names, XSpacePartition box/ray test, XDScriptEditor bit helpers and key names ---- }

type
  OByteStr = procedure(Mode: Byte; var R: Pointer);
  OStrByte = function(S: Pointer): Byte;
  OStrByteByte = function(S: Pointer; D: Byte): Byte;
  PByteStr9 = function(Mode: Byte): AnsiString;
  PStrByte9 = function(const S: AnsiString): Byte;

  TNameTest = record
    Addr: LongWord;
    Count: Integer;
    Fn: PByteStr9;
  end;

var
  NamePool: array of AnsiString;
  NameTests: array of TNameTest;

procedure AddPool(const S: AnsiString);
begin
  SetLength(NamePool, Length(NamePool) + 1);
  NamePool[High(NamePool)] := S;
end;

{ a name of the pool (some with another case, cut or extended), or junk }
procedure GenName(Index: Integer; var I: TInp);
var
  K: Integer;
begin
  I.I[0] := Integer(Rnd mod 8);
  I.I[1] := Integer(Rnd mod 4);
  if (Length(NamePool) > 0) and (Rnd mod 8 <> 0) then
  begin
    I.S := NamePool[Rnd mod LongWord(Length(NamePool))];
    case Rnd mod 6 of
      0: I.S := UpperCase(I.S);
      1: I.S := LowerCase(I.S);
      2: I.S := Copy(I.S, 1, Length(I.S) - 1);
      3: I.S := I.S + ' ';
    end;
  end
  else
  begin
    I.S := '';
    for K := 1 to Integer(Rnd mod 6) do
      I.S := I.S + AnsiChar(32 + Rnd mod 95);
  end;
end;

function FindNameTest(Addr: LongWord): Integer;
var
  K: Integer;
begin
  for K := 0 to High(NameTests) do
    if NameTests[K].Addr = Addr then
      Exit(K);
  Result := -1;
end;

procedure R9_Name(Side: Integer; var I: TInp; var O: TOut);
var
  T: Integer;
  M: Byte;
  R: Pointer;
begin
  T := FindNameTest(GCur^.Addr);
  M := Byte(I.I[0] mod NameTests[T].Count);
  I.I[0] := M;
  if Side = 0 then
  begin
    R := nil;
    OByteStr(OA(GCur^.Addr))(M, R);
    O.Text := OStr(R);
  end
  else
    O.Text := NameTests[T].Fn(M);
end;

procedure R9_Parse(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutI(O, OStrByte(OA(GCur^.Addr))(DStr(I.S))) else PutI(O, PStrByte9(GCur^.Port)(I.S));
end;

procedure AddName(Addr: LongWord; Count: Integer; F: PByteStr9);
var
  K: Integer;
begin
  K := Length(NameTests);
  SetLength(NameTests, K + 1);
  NameTests[K].Addr := Addr;
  NameTests[K].Count := Count;
  NameTests[K].Fn := F;
  for K := 0 to Count - 1 do
    AddPool(F(K));
  Add(Format('ValueReader name 0x%.6X', [Addr]), Addr, 0, 0, 1, False, GenName, R9_Name);
end;

procedure AddParse(Addr: LongWord; F: PStrByte9);
begin
  Add(Format('ValueReader parse 0x%.6X', [Addr]), Addr, 0, 0, 0, True, GenName, R9_Parse);
  Move(F, Tests[High(Tests)].Port, SizeOf(Pointer));
end;

procedure Register9Names;
begin
  AddName($846DC4, 3, PlayerControlModeName);
  AddName($846E1C, 7, AnimationModeName);
  AddName($846E74, 3, AnimationCyclesModeName);
  AddName($846ECC, 2, VerticalAlignmentName);
  AddName($846F04, 2, HorizontalAlignmentName);
  AddName($846F3C, 7, PickingModeName);
  AddName($846F74, 2, Sub_00846F74);
  AddName($846FCC, 2, Sub_00846FCC);
  AddName($847024, 2, Sub_00847024);
  AddName($84707C, 6, MovementModeName);
  AddName($847144, 5, GridFormatName);
  AddName($847164, 3, RelativePositionName);
  AddName($847184, 4, RelativeQuarterName);
  AddName($8471DC, 2, Sub_008471DC);
  AddName($847234, 4, Sub_00847234);
  AddName($84728C, 3, Sub_0084728C);
  AddName($8472C4, 1, Sub_008472C4);
  AddParse($846DE4, Sub_00846DE4);
  AddParse($846E3C, Sub_00846E3C);
  AddParse($846E94, Sub_00846E94);
  AddParse($846EEC, Sub_00846EEC);
  AddParse($846F24, Sub_00846F24);
  AddParse($846F5C, Sub_00846F5C);
  AddParse($846F94, Sub_00846F94);
  AddParse($846FEC, Sub_00846FEC);
  AddParse($847044, Sub_00847044);
  AddParse($84709C, Sub_0084709C);
  AddParse($8470D4, Sub_008470D4);
  AddParse($84710C, Sub_0084710C);
  AddParse($8471A4, Sub_008471A4);
  AddParse($8471FC, Sub_008471FC);
  AddParse($847254, Sub_00847254);
  AddParse($8472AC, Sub_008472AC);
  AddParse($8472E4, Sub_008472E4);
  AddParse($8472FC, Sub_008472FC);
end;

type
  OStr3Str = procedure(A, B, C: Pointer; var R: Pointer);
  OHiLo = function(Hi, Lo: Integer): Int64;
  OVarABXY = procedure(A, B: Pointer; X, Y: Single);
  OWW = function(A, B: SmallInt): Integer;
  OIIW = function(V, Index: Integer): Integer;
  OBB = function(A, B: Byte): Integer;
  OWIB = function(V: SmallInt; Index: Integer): Integer;
  OVVSS = function(A, B: Pointer; S: Single): Extended;
  OPPP = function(A, B, C: Pointer): Boolean;
  OBBB = function(A, B: Byte): Boolean;
  OPB = procedure(A: Pointer; B: Byte);
  OPW = function(P: Pointer): Integer;

procedure R9_PfxFrom(Side: Integer; var I: TInp; var O: TOut);
var
  D: Byte;
  R: Integer;
begin
  D := Byte(I.I[1] mod 2);
  if Side = 0 then R := OStrByteByte(OA(GCur^.Addr))(DStr(I.S), D)
  else
    case GCur^.Addr of
      $888A9C: R := Ord(Sub_00888A9C(I.S, TOSWSourcePFXVelocityMode(D)));
      $888AEC: R := Ord(Sub_00888AEC(I.S, TOSWSourcePFXDispersionMode(D)));
      $888B3C: R := Ord(Sub_00888B3C(I.S, TOSWSourcePFXProgressMode(D)));
    else
      R := Ord(Sub_00888B8C(I.S, TOSWSourcePFXPositionMode(D)));
    end;
  PutI(O, R and $FF);
end;

procedure R9_PfxTo(Side: Integer; var I: TInp; var O: TOut);
var
  V: Byte;
  R: Pointer;
begin
  if GCur^.Addr = $888B70 then V := Byte(I.I[0] mod 3) else V := Byte(I.I[0] mod 2);
  I.I[0] := V;
  if Side = 0 then
  begin
    R := nil;
    OByteStr(OA(GCur^.Addr))(V, R);
    O.Text := OStr(R);
  end
  else
    case GCur^.Addr of
      $888AD0: O.Text := Sub_00888AD0(TOSWSourcePFXVelocityMode(V));
      $888B20: O.Text := Sub_00888B20(TOSWSourcePFXDispersionMode(V));
      $888B70: O.Text := Sub_00888B70(TOSWSourcePFXProgressMode(V));
    else
      O.Text := Sub_00888BC0(TOSWSourcePFXPositionMode(V));
    end;
end;

procedure GenPfx(Index: Integer; var I: TInp);
const
  Names: array[0..11] of AnsiString = ('svmAbsolute', 'svmRelative', 'spmAbsoluteOffset', 'spmRelative',
    'sdmFast', 'sdmIsotropic', 'spmBurst', 'spmRingExp', 'spmIsoExp', 'SVMRELATIVE', 'x', '');
begin
  I.S := Names[Rnd mod 12];
  if Rnd mod 4 = 0 then
    I.S := LowerCase(I.S);
  I.I[0] := Integer(Rnd mod 8);
  I.I[1] := Integer(Rnd mod 8);
end;

procedure GenVendorLine(Index: Integer; var I: TInp);
const
  P: array[0..9] of AnsiString = ('#vendor_ifdef', ' ', 'NVidia', 'ATI', '#', 'x', '  #vendor_ifdef', ';', 'Intel',
    '#vendor_ifdef VMWare');
var
  K: Integer;
begin
  I.S := '';
  for K := 1 to 1 + Integer(Rnd mod 5) do
    I.S := I.S + P[Rnd mod 10];
  I.I[0] := Integer(Rnd mod 3);
end;

procedure R9_LinePrefix(Side: Integer; var I: TInp; var O: TOut);
const
  Seps: array[0..2] of AnsiString = (' ', ';', '');
  Pre: array[0..2] of AnsiString = ('#vendor_ifdef', '#', '');
var
  R: Pointer;
  S2, S3: AnsiString;
begin
  S2 := Seps[I.I[0] mod 3];
  S3 := Pre[Rnd mod 3];
  if Side = 0 then
  begin
    R := nil;
    OStr3Str(OA($847FD0))(DStrN(I.S, 0), DStrN(S2, 1), DStrN(S3, 2), R);
    O.Text := OStr(R);
  end
  else
    O.Text := Sub_00847FD0(I.S, S2, S3);
end;

procedure R9_Digits(Side: Integer; var I: TInp; var O: TOut);
begin
  if Side = 0 then PutBool(O, OStrB(OA($848484))(DStr(I.S))) else PutBool(O, Sub_00848484(I.S));
end;

procedure R9_MakeInt64(Side: Integer; var I: TInp; var O: TOut);
var
  R: Int64;
begin
  if Side = 0 then R := OHiLo(OA($8484AC))(I.I[0], I.I[1]) else R := MakeInt64(I.I[0], I.I[1]);
  PutB(O, 'd', R, 8);
end;

procedure R9_SetAB(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: Single;
begin
  A := -1;
  B := -2;
  if Side = 0 then OVarABXY(OA($8484D0))(@A, @B, I.F[0], I.F[1]) else Sub_008484D0(A, B, I.F[0], I.F[1]);
  PutS(O, A);
  PutS(O, B);
end;

procedure R9_Packs(Side: Integer; var I: TInp; var O: TOut);
var
  K: Integer;
begin
  K := I.I[2] and 1;
  if Side = 0 then
  begin
    PutI(O, OWW(OA($8484E4))(SmallInt(I.I[0]), SmallInt(I.I[1])));
    PutI(O, SmallInt(OIIW(OA($8484F8))(I.I[0], K)));
    PutI(O, Word(OBB(OA($848508))(Byte(I.I[0]), Byte(I.I[1]))));
    PutI(O, Byte(OWIB(OA($84851C))(SmallInt(I.I[1]), K)));
  end
  else
  begin
    PutI(O, PackWordsTail(SmallInt(I.I[0]), SmallInt(I.I[1])));
    PutI(O, UnpackWord(I.I[0], K));
    PutI(O, Word(PackFlagsTail(Byte(I.I[0]), Byte(I.I[1]))));
    PutI(O, UnpackFlag(SmallInt(I.I[1]), K));
  end;
end;

procedure GenInts(Index: Integer; var I: TInp);
begin
  I.I[0] := Integer(Rnd);
  I.I[1] := Integer(Rnd);
  I.I[2] := Integer(Rnd);
end;

procedure R9_Launch(Side: Integer; var I: TInp; var O: TOut);
var
  A, B: TAffineVector;
begin
  A := V3(I, 0);
  B := V3(I, 3);
  if Side = 0 then PutE(O, OVVSS(OA(GCur^.Addr))(@A, @B, I.F[6]))
  else if GCur^.Addr = $847314 then PutE(O, LaunchAngle(A, B, I.F[6]))
  else PutE(O, ArrowSpeedFromAngle(A, B, I.F[6]));
end;

procedure GenLaunch(Index: Integer; var I: TInp);
var
  K: Integer;
begin
  GenSinglesPlain(Index, I);
  if Rnd mod 2 = 0 then
  begin
    for K := 0 to 5 do
      I.F[K] := RndF(-300, 300);
    I.F[6] := RndF(1, 200);
    if Rnd mod 2 = 0 then
      I.F[6] := RndF(0, 89);
  end;
  if Rnd mod 8 = 0 then
    I.F[Rnd mod 7] := GenS(Index);
end;

procedure R9_BBRay(Side: Integer; var I: TInp; var O: TOut);
var
  BB: TXSpaceCube;
  Mn, Mx, P, T: TAffineVector;
  K: Integer;
begin
  for K := 0 to 2 do
  begin
    Mn[K] := Min(I.F[K], I.F[K + 3]);
    Mx[K] := Max(I.F[K], I.F[K + 3]);
  end;
  for K := 0 to 7 do
  begin
    if K and 1 = 0 then BB[K][0] := Mn[0] else BB[K][0] := Mx[0];
    if K and 2 = 0 then BB[K][1] := Mn[1] else BB[K][1] := Mx[1];
    if K < 4 then BB[K][2] := Mn[2] else BB[K][2] := Mx[2];
    BB[K][3] := 1;
  end;
  { the corners of a face in order around it }
  for K := 0 to 1 do
  begin
    P := AffineVectorFromVector(BB[K * 4 + 2]);
    BB[K * 4 + 2] := BB[K * 4 + 3];
    BB[K * 4 + 3] := VectorMake(P, 1);
  end;
  if Rnd mod 8 = 0 then
    BB[Rnd mod 8][Rnd mod 3] := I.F[Rnd mod 16];
  P := V3(I, 6);
  T := V3(I, 9);
  if Side = 0 then PutBool(O, OPPP(OA($4C5798))(@BB, @P, @T))
  else PutBool(O, Sub_004C5798(OSWScene.THmgBoundingBox(BB), P, T));
end;

{ XDScriptEditor BitSet 0x5F9B88, SetBit 0x5F9B90, StringToVKey 0x5F9DE8: not in the unit's interface, not called
  here }

procedure Register9;
begin
  Register9Names;
  Add('OSWParticleFX.VelocityModeFromString', $888A9C, 0, 0, 2, True, GenPfx, R9_PfxFrom);
  Add('OSWParticleFX.DispersionModeFromString', $888AEC, 0, 0, 2, True, GenPfx, R9_PfxFrom);
  Add('OSWParticleFX.ProgressModeFromString', $888B3C, 0, 0, 2, True, GenPfx, R9_PfxFrom);
  Add('OSWParticleFX.PositionModeFromString', $888B8C, 0, 0, 2, True, GenPfx, R9_PfxFrom);
  Add('OSWParticleFX.VelocityModeToString', $888AD0, 0, 0, 1, False, GenPfx, R9_PfxTo);
  Add('OSWParticleFX.DispersionModeToString', $888B20, 0, 0, 1, False, GenPfx, R9_PfxTo);
  Add('OSWParticleFX.ProgressModeToString', $888B70, 0, 0, 1, False, GenPfx, R9_PfxTo);
  Add('OSWParticleFX.PositionModeToString', $888BC0, 0, 0, 1, False, GenPfx, R9_PfxTo);
  Add('ValueReader.LinePrefixValue', $847FD0, 0, 0, 1, True, GenVendorLine, R9_LinePrefix);
  Add('ValueReader.IsDigits', $848484, 0, 0, 0, True, GenNumText, R9_Digits);
  Add('ValueReader.MakeInt64', $8484AC, 0, 0, 2, False, GenInts, R9_MakeInt64);
  Add('ValueReader.SetPair', $8484D0, 2, 0, 0, False, GenSingles, R9_SetAB);
  Add('ValueReader.Pack/Unpack words, flags', $8484E4, 0, 0, 3, False, GenInts, R9_Packs);
  Add('ValueReader.LaunchAngle', $847314, 7, 0, 0, False, GenLaunch, R9_Launch);
  Add('ValueReader.ArrowSpeedFromAngle', $8474B8, 7, 0, 0, False, GenLaunch, R9_Launch);
  Add('XSpacePartition.BBIntersectsRay', $4C5798, 12, 0, 0, False, GenSinglesPlain, R9_BBRay);
end;

{ ---- part 10: Delphi 7 SysUtils string routines the port takes from FPC's SysUtils ---- }

type
  OSSI10 = function(A, B: Pointer): Integer;
  OSSB10 = function(A, B: Pointer): Boolean;

procedure GenCase(Index: Integer; var I: TInp);
const
  W: array[0..11] of AnsiString = ('abc', 'ABC', 'Abc', 'abd', 'ab', '', 'a'#0'b', 'Zz', '[', '`', '{', #$E4#$C4);
begin
  if Rnd mod 2 = 0 then
  begin
    GenText(Index, I);
    I.S := Copy(I.S, 1, 1 + Integer(Rnd mod 12));
  end
  else
    I.S := W[Rnd mod 12] + W[Rnd mod 12];
  I.I[0] := Integer(Rnd mod 12);
end;

function Other10(const I: TInp): AnsiString;
const
  W: array[0..11] of AnsiString = ('abc', 'ABC', 'Abc', 'abd', 'ab', '', 'a'#0'b', 'Zz', '[', '`', '{', #$E4#$C4);
begin
  case I.I[0] mod 4 of
    0: Result := UpperCase(I.S);
    1: Result := I.S;
    2: Result := W[I.I[0]];
  else
    Result := LowerCase(I.S) + 'x';
  end;
end;

procedure R10_Upper(Side: Integer; var I: TInp; var O: TOut);
var
  R: Pointer;
begin
  if Side = 0 then
  begin
    R := nil;
    OStrStr(OA(GCur^.Addr))(DStr(I.S), R);
    O.Text := OStr(R);
  end
  else
    case GCur^.Addr of
      $40BCEC: O.Text := UpperCase(I.S);
      $40BD3C: O.Text := LowerCase(I.S);
      $40BE88: O.Text := D7AnsiLowerCase(I.S);
    else
      O.Text := D7AnsiUpperCase(I.S);
    end;
end;

procedure R10_Cmp(Side: Integer; var I: TInp; var O: TOut);
var
  B: AnsiString;
  R: Integer;
begin
  B := Other10(I);
  if Side = 0 then R := OSSI10(OA(GCur^.Addr))(DStrN(I.S, 0), DStrN(B, 1))
  else if GCur^.Addr = $40BD8C then R := CompareStr(I.S, B)
  else if GCur^.Addr = $40BEF4 then R := D7AnsiCompareText(I.S, B)
  else R := CompareText(I.S, B);
  PutI(O, R);
end;

procedure R10_Same(Side: Integer; var I: TInp; var O: TOut);
var
  B: AnsiString;
begin
  B := Other10(I);
  if Side = 0 then PutBool(O, OSSB10(OA(GCur^.Addr))(DStrN(I.S, 0), DStrN(B, 1)))
  else if GCur^.Addr = $40BF2C then PutBool(O, D7AnsiSameText(I.S, B))
  else PutBool(O, SameText(I.S, B));
end;

procedure Register10;
begin
  Add('SysUtils.UpperCase', $40BCEC, 0, 0, 0, True, GenCase, R10_Upper);
  Add('SysUtils.LowerCase', $40BD3C, 0, 0, 0, True, GenCase, R10_Upper);
  Add('SysUtils.AnsiUpperCase', $40BE54, 0, 0, 0, True, GenCase, R10_Upper);
  Add('SysUtils.CompareStr', $40BD8C, 0, 0, 1, True, GenCase, R10_Cmp);
  Add('SysUtils.CompareText', $40BDDC, 0, 0, 1, True, GenCase, R10_Cmp);
  Add('SysUtils.SameText', $40BE30, 0, 0, 1, True, GenCase, R10_Same);
  Add('SysUtils.AnsiLowerCase', $40BE88, 0, 0, 0, True, GenCase, R10_Upper);
  Add('SysUtils.AnsiCompareText', $40BEF4, 0, 0, 1, True, GenCase, R10_Cmp);
  Add('SysUtils.AnsiSameText', $40BF2C, 0, 0, 1, True, GenCase, R10_Same);
end;

{ ---- part 11: SysUtils.Format 0x40DDF8 (the port calls FPC's Format): the arguments as Delphi 7 TVarRec (value at
  0, VType at 4) for the original and as FPC's array of const for the port ---- }

type
  TD7VarRec = packed record
    Value: Pointer;
    VType: Byte;
    Pad: array[0..2] of Byte;
  end;
  OFormat = procedure(Fmt: Pointer; Args: Pointer; High: Integer; var R: Pointer);

  TFmtArgs = record
    N: Integer;
    Kind: array[0..5] of AnsiChar;   { i integer, e extended, s string, c char, 6 Int64 }
    Ints: array[0..5] of Integer;
    Exts: array[0..5] of Extended;
    I64s: array[0..5] of Int64;
    Strs: array[0..5] of AnsiString;
  end;

var
  FmtA: TFmtArgs;

procedure GenFormat(Index: Integer; var I: TInp);
const
  IntP: array[0..11] of AnsiString = ('%d', '%5d', '%-5d', '%.3d', '%x', '%.8x', '%u', '%X', '%0:d', '%3x', '%.0d',
    '%-8.3d');
  { the port's side is D7Format (the floats as Delphi 7: '%e' with 15 digits, '%g' with 3 exponent digits, the
    18 BCD digits rounded, more than 18 integer digits general), the rest FPC's Format }
  ExtP: array[0..19] of AnsiString = ('%f', '%.2f', '%.0f', '%8.3f', '%.6f', '%.3e', '%.1f', '%.9f', '%n', '%.1n',
    '%10.4e', '%-9.2f', '%.3d', '%5.3f', '%e', '%g', '%.4g', '%.18f', '%-24.17e', '%.2n');
  StrP: array[0..5] of AnsiString = ('%s', '%10s', '%-4s', '%.2s', '%s|', '[%s]');
  Lit: array[0..5] of AnsiString = (' ', 'x=', '%%', ', ', '', ';');
var
  K, N: Integer;
  F: AnsiString;
  TieD: Double;
begin
  N := 1 + Integer(Rnd mod 4);
  F := '';
  FmtA.N := N;
  for K := 0 to N - 1 do
  begin
    F := F + Lit[Rnd mod 6];
    case Rnd mod 4 of
      0:
        begin
          FmtA.Kind[K] := 'i';
          F := F + IntP[Rnd mod 12];
          FmtA.Ints[K] := Integer(Rnd);
          if Rnd mod 2 = 0 then
            FmtA.Ints[K] := Integer(Rnd mod 2000) - 1000;
          if Pos('0:', F) > 0 then
            FmtA.Kind[K] := 'i';
        end;
      1, 2:
        begin
          FmtA.Kind[K] := 'e';
          F := F + ExtP[Rnd mod 20];
          if Copy(F, Length(F) - 1, 2) = '3d' then
            FmtA.Kind[K] := 'i';
          FmtA.Exts[K] := RndF(-1E6, 1E6);
          if Rnd mod 2 = 0 then
            FmtA.Exts[K] := RndF(-10, 10);
          { short decimals, off the ties: Delphi 7 rounds the 18 BCD digits of FloatToDecimal, so a tie like
            -82.45 (binary -82.4499..) gives '-82.5' with %.1f / %.3e where FPC's Format gives '-82.4' }
          if Rnd mod 4 = 0 then
            FmtA.Exts[K] := Round(RndF(-1E4, 1E4)) / 100 + 0.0001;
          case Rnd mod 8 of
            0: begin                                                 { the ties, as a Double }
                 TieD := Round(RndF(-1E4, 1E4)) / 100;
                 FmtA.Exts[K] := TieD;
               end;
            1: FmtA.Exts[K] := RndF(-1, 1) * Power(10, Integer(Rnd mod 50) - 25);
            2: FmtA.Exts[K] := Round(RndF(-1E4, 1E4)) * Power(10, Integer(Rnd mod 30));
          end;
        end;
    else
      FmtA.Kind[K] := 's';
      F := F + StrP[Rnd mod 6];
      FmtA.Strs[K] := Copy('abcdefghijklmnop', 1 + Integer(Rnd mod 8), Integer(Rnd mod 12));
    end;
  end;
  I.S := F;
  { the 0: index refers to the first argument: only valid when it is an integer }
  if (Pos('0:', F) > 0) and (FmtA.Kind[0] <> 'i') then
    I.S := StringReplace(F, '0:', '', [rfReplaceAll]);
end;

procedure R11_Format(Side: Integer; var I: TInp; var O: TOut);
var
  D: array[0..5] of TD7VarRec;
  P: array[0..5] of TVarRec;
  StrPtr: array[0..5] of Pointer;
  K: Integer;
  R: Pointer;
begin
  for K := 0 to FmtA.N - 1 do
  begin
    FillChar(D[K], SizeOf(D[K]), 0);
    FillChar(P[K], SizeOf(P[K]), 0);
    case FmtA.Kind[K] of
      'i':
        begin
          D[K].VType := vtInteger;
          D[K].Value := Pointer(PtrInt(FmtA.Ints[K]));
          P[K].VType := vtInteger;
          P[K].VInteger := FmtA.Ints[K];
        end;
      'e':
        begin
          D[K].VType := vtExtended;
          D[K].Value := @FmtA.Exts[K];
          P[K].VType := vtExtended;
          P[K].VExtended := @FmtA.Exts[K];
        end;
    else
      { three string slots: a fourth string argument is the empty string }
      if K < 3 then
        StrPtr[K] := DStrN(FmtA.Strs[K], K)
      else
        StrPtr[K] := nil;
      D[K].VType := vtAnsiString;
      D[K].Value := StrPtr[K];
      P[K].VType := vtAnsiString;
      if K >= 3 then
        P[K].VAnsiString := nil
      else
        P[K].VAnsiString := Pointer(FmtA.Strs[K]);
    end;
  end;
  if Side = 0 then
  begin
    R := nil;
    { the format string in its own buffer: DStr shares no slot with the string arguments (slots 0..2) }
    OFormat(OA($40DDF8))(DStr(I.S), @D[0], FmtA.N - 1, R);
    O.Text := OStr(R);
  end
  else
    O.Text := D7Format(I.S, Slice(P, FmtA.N));
end;

procedure GenFormatG(Index: Integer; var I: TInp);
begin
  I.E[0] := GenExt(Index);
  if Rnd mod 2 = 0 then
    I.E[0] := RndF(-1E6, 1E6);
  case Rnd mod 4 of
    0: I.E[0] := RndF(-100, 100) * 0.5;
    1: I.E[0] := Round(RndF(-1E4, 1E4)) * Power(10, Integer(Rnd mod 40) - 20);
  end;
  I.I[0] := Integer(Rnd mod 22) - 2;
end;

{ Format('%g') and Format('%.<n>g') against D7FormatG }
procedure R11_FormatG(Side: Integer; var I: TInp; var O: TOut);
var
  D: TD7VarRec;
  R: Pointer;
  F: AnsiString;
begin
  if I.I[0] < 0 then
    F := '%g'
  else
    F := '%.' + IntToStr(I.I[0]) + 'g';
  if Side = 0 then
  begin
    FillChar(D, SizeOf(D), 0);
    D.VType := vtExtended;
    D.Value := @I.E[0];
    R := nil;
    OFormat(OA($40DDF8))(DStr(F), @D, 0, R);
    O.Text := OStr(R);
  end
  else if I.I[0] < 0 then
    O.Text := D7FormatG(I.E[0])
  else
    O.Text := D7FormatG(I.E[0], I.I[0]);
end;

procedure Register11;
begin
  Add('SysUtils.Format', $40DDF8, 0, 0, 0, True, GenFormat, R11_Format);
  Add('SysUtils.Format %g (D7FormatG)', $40DDF8, 0, 1, 1, False, GenFormatG, R11_FormatG);
end;

{ Delphi 7 TMemoryManager of the original (register convention as here): this program's heap }
{ every block 256 bytes longer: a few routines of the original write past the length they set (D7
  AnsiExtractQuotedStr 0x40C38C with an unterminated string), which must not break the heap of the harness }
const
  cOrigPad = 256;

function HookGetMem(Size: Integer): Pointer;
begin
  Result := System.GetMem(Size + cOrigPad);
end;

function HookFreeMem(P: Pointer): Integer;
begin
  System.FreeMem(P);
  Result := 0;
end;

function HookReallocMem(P: Pointer; Size: Integer): Pointer;
begin
  Result := P;
  System.ReallocMem(Result, Size + cOrigPad);
end;

procedure SetOrigMemory;
begin
  OrigPokeLong($8F2044, LongWord(PtrUInt(@HookGetMem)));      { MemoryManager.GetMem }
  OrigPokeLong($8F2048, LongWord(PtrUInt(@HookFreeMem)));     { MemoryManager.FreeMem }
  OrigPokeLong($8F204C, LongWord(PtrUInt(@HookReallocMem)));  { MemoryManager.ReallocMem }
end;

{ ---- part 7: zlib (the streams of the original at 0x497778..0x497D26 with its deflate and inflate 1.0.4 against
  ZLib.pas / D7ZDeflate.pas) and the archive entry read by TZipFile ---- }

type
  TGuardBlock = record
    Region: Pointer;
    Data: PByte;
    Size: Integer;
  end;

var
  { sError of ZLib as a resource string record with its text in place (identifier >= $10000, LoadResString
    0x407AE0): the resources of the original are not available here }
  ZErrorText: array[0..5] of AnsiChar = 'Error'#0;
  ZErrorRec: array[0..1] of Pointer = (nil, @ZErrorText);
  GuardBlocks: array[0..255] of TGuardBlock;
  GuardCount: Integer;
  GuardOn: Boolean = False;     { the original has the guarded memory (GuardBegin until the end of the call) }

{ the memory of the original for these tests: every block ends right before a page without access (rounded to 4
  bytes), because its inflate runs far past its window on some damaged streams; what a raise leaves behind is
  released by GuardEnd (RunSide calls it after every call) }
function ZGetMem(Size: Integer): Pointer;
var
  N: Integer;
  P: PByte;
begin
  if GuardCount > High(GuardBlocks) then
  begin
    WriteLn('OC3Diff: more than ', Length(GuardBlocks), ' guarded blocks in one call');
    Halt(2);
  end;
  N := (Size + 4095) and not 4095;
  P := VirtualAlloc(nil, N + 4096, MEM_RESERVE, PAGE_NOACCESS);
  VirtualAlloc(P, N, MEM_COMMIT, PAGE_READWRITE);
  GuardBlocks[GuardCount].Region := P;
  Result := P + (N - (Size + 3) and not 3);
  GuardBlocks[GuardCount].Data := Result;
  GuardBlocks[GuardCount].Size := Size;
  Inc(GuardCount);
end;

function ZFreeMem(P: Pointer): Integer;
var
  K: Integer;
begin
  Result := 0;
  for K := 0 to GuardCount - 1 do
    if GuardBlocks[K].Data = P then
    begin
      VirtualFree(GuardBlocks[K].Region, 0, MEM_RELEASE);
      Dec(GuardCount);
      GuardBlocks[K] := GuardBlocks[GuardCount];
      Exit;
    end;
  Result := 1;
end;

function ZReallocMem(P: Pointer; Size: Integer): Pointer;
var
  K, N: Integer;
begin
  Result := ZGetMem(Size);
  for K := 0 to GuardCount - 1 do
    if GuardBlocks[K].Data = P then
    begin
      N := GuardBlocks[K].Size;
      if N > Size then
        N := Size;
      Move(P^, Result^, N);
      Break;
    end;
  ZFreeMem(P);
end;

procedure GuardEnd;
begin
  while GuardCount > 0 do
  begin
    Dec(GuardCount);
    VirtualFree(GuardBlocks[GuardCount].Region, 0, MEM_RELEASE);
  end;
  { the ordinary memory again: the routines after the zlib ones would fill GuardBlocks and run past its end }
  if GuardOn then
    SetOrigMemory;
  GuardOn := False;
end;

procedure GuardBegin;
begin
  GuardEnd;
  GuardOn := True;
  OrigPokeLong($8F2044, LongWord(PtrUInt(@ZGetMem)));
  OrigPokeLong($8F2048, LongWord(PtrUInt(@ZFreeMem)));
  OrigPokeLong($8F204C, LongWord(PtrUInt(@ZReallocMem)));
  OrigPokeLong($8FBEF0, LongWord(PtrUInt(@ZErrorRec)));
end;

{ a string constant of the original of any length, in the guarded memory }
function ZStr(const S: AnsiString): Pointer;
var
  P: PByte;
begin
  if S = '' then
    Exit(nil);
  P := ZGetMem(Length(S) + 9);
  PInteger(P)^ := -1;
  PInteger(P + 4)^ := Length(S);
  Move(PAnsiChar(S)^, P[8], Length(S) + 1);
  Result := P + 8;
end;

type
  OZCreateStr = function(Cls: Pointer; Alloc: Integer; S: Pointer): PPointer;
  OZCreateComp = function(Cls: Pointer; Alloc: Integer; Level: Byte; Dest: Pointer): Pointer;
  OZWrite = function(Self, Buf: Pointer; Count: Integer): Integer;
  OZFree = procedure(Self: Pointer);
  OZGet = procedure(Self: Pointer; Index: Integer; var R: Pointer);

{ data of all kinds the matcher and the block chooser tell apart }
function ZData(N: Integer): AnsiString;
const
  Words: array[0..15] of AnsiString = ('section.begin', 'section.end', 'Name = ', 'position', '0.25', 'unit',
    'building', '='#13#10, '   ', 'struct.begin', '[*] = ;', 'peasant', 'colour', '-1', '12345', 'x');
var
  Kind, M, L, K: Integer;
  S: AnsiString;
begin
  SetLength(Result, N);
  Kind := Rnd mod 6;
  L := 0;
  M := Kind;
  while L < N do
  begin
    if (Kind = 5) and ((L = 0) or (Rnd mod 100 = 0)) then
      M := Rnd mod 5;
    case M of
      0: S := StringOfChar(AnsiChar(Rnd), 1 + Rnd mod 600);
      1, 2:
        begin
          SetLength(S, 64);
          for K := 1 to 64 do
            if M = 1 then
              S[K] := AnsiChar(Rnd)
            else
              S[K] := AnsiChar(Rnd mod 4);
        end;
      3: S := Words[Rnd mod 16];
    else
      if L = 0 then
        S := 'abc'
      else
        S := Copy(Result, 1 + Integer(Rnd mod LongWord(L)), 3 + Rnd mod 300);
      S := S + AnsiChar(Rnd);
    end;
    K := Length(S);
    if K > N - L then
      K := N - L;
    Move(PAnsiChar(S)^, Result[L + 1], K);
    Inc(L, K);
  end;
end;

function ZSize(Index: Integer): Integer;
const
  Edges: array[0..17] of Integer = (0, 1, 2, 3, 4, 257, 258, 259, 16383, 16384, 32505, 32506, 32507, 32767, 32768,
    32769, 65535, 65536);
begin
  if Index < 18 then
    Result := Edges[Index]
  else
    case Rnd mod 8 of
      0..3: Result := Rnd mod 500;
      4..6: Result := Rnd mod 20000;
    else
      Result := Rnd mod 150000;
    end;
end;

{ the bytes themselves are too many to print }
procedure ZPut(var O: TOut; const S: AnsiString);
begin
  PutI(O, Length(S));
  PutI(O, Integer(Sub_004A1390(S)));
end;

function ZDeflated(const S: AnsiString; Level: Integer; Part: Integer): AnsiString;
var
  Dest: TStringStream;
  Z: ZLib.TCompressionStream;
  P, N: Integer;
begin
  Dest := TStringStream.Create('');
  Z := ZLib.TCompressionStream.Create(ZLib.TCompressionLevel(Level), Dest);
  P := 0;
  repeat
    N := Length(S) - P;
    if N > Part then
      N := Part;
    Z.Write(PAnsiChar(S)[P], N);
    Inc(P, N);
  until P = Length(S);
  Z.Free;
  Result := Dest.DataString;
  Dest.Free;
end;

{ I[0]: TCompressionLevel, I[1]: bytes per Write }
procedure GenZWrite(Index: Integer; var I: TInp);
begin
  I.S := ZData(ZSize(Index));
  if Rnd mod 2 = 0 then
    I.I[0] := 2
  else
    I.I[0] := Rnd mod 4;
  if Rnd mod 2 = 0 then
    I.I[1] := MaxInt
  else
    I.I[1] := 100 + Rnd mod 70000;
end;

procedure R_ZWrite(Side: Integer; var I: TInp; var O: TOut);
var
  Dest: PPointer;
  Z: Pointer;
  P, N: Integer;
begin
  if Side = 1 then
  begin
    ZPut(O, ZDeflated(I.S, I.I[0], I.I[1]));
    Exit;
  end;
  { in the usual memory with 256 bytes to spare: on level 0 the original writes up to 6 bytes past its buffer }
  Dest := OZCreateStr(OA($42861C))(PPointer(OA($422D78))^, 1, nil);
  Z := OZCreateComp(OA($4978A0))(PPointer(OA($497524))^, 1, I.I[0], Dest);
  P := 0;
  repeat
    N := Length(I.S) - P;
    if N > I.I[1] then
      N := I.I[1];
    OZWrite(OA($497A4C))(Z, PAnsiChar(I.S) + P, N);
    Inc(P, N);
  until P = Length(I.S);
  OZFree(OA($404574))(Z);
  ZPut(O, OStr(PPointer(PAnsiChar(Dest) + 4)^));
  OZFree(OA($404574))(Dest);
end;

{ on damaged data the original runs into its own access violations (unit comment of D7ZInflate); the port reports
  the data error. With many inputs (1 of 40000) it also takes a symbol from old stack contents and ends in the CRC
  check: that one is shown as a mismatch. }
function KnownZRead(const I: TInp; const O0, O1: TOut): Boolean;
begin
  Result := (O0.Exc = 'EAccessViolation') and (O1.Exc = 'ECompressionError');
end;

{ an archive entry: S = the packed bytes, I[0] = its uncompressed size, I[1] = its CRC-32, I[2] = the damage }
procedure GenZRead(Index: Integer; var I: TInp);
var
  D: AnsiString;
  K: Integer;
begin
  D := ZData(ZSize(Index));
  I.S := ZDeflated(D, Rnd mod 4, MaxInt);
  I.S := Copy(I.S, 3, Length(I.S) - 6);
  I.I[0] := Length(D);
  I.I[1] := Integer(Sub_004A1390(D));
  I.I[2] := Rnd mod 8;
  case I.I[2] of
    1: SetLength(I.S, Rnd mod LongWord(Length(I.S)));                 { cut off }
    2: I.S[1 + Rnd mod LongWord(Length(I.S))] := AnsiChar(Rnd);       { a byte changed }
    3: I.S[1 + Rnd mod LongWord(Length(I.S))] := AnsiChar(Rnd);
    4: for K := 0 to Rnd mod 20 do
         I.S[1 + Rnd mod LongWord(Length(I.S))] := AnsiChar(Rnd);
    5: Inc(I.I[0], Integer(Rnd mod 10) - 5);                          { a wrong size }
    6: I.S := ZData(1 + Rnd mod 300);                                 { no deflate data at all }
  end;
  if I.I[0] < 0 then
    I.I[0] := 0;
end;

procedure R_ZRead(Side: Integer; var I: TInp; var O: TOut);
var
  Z: TZipFile;
  Obj: array[0..15] of Pointer;
  Arr: array[0..$31] of Byte;   { a dynamic array with one TLocalFile (42 bytes): counter, length, the record }
  R: Pointer;
begin
  if Side = 1 then
  begin
    Z := TZipFile.Create;
    try
      SetLength(Z.Files, 1);
      Z.Files[0].CompressedData := I.S;
      Z.Files[0].CommonFileHeader.UncompressedSize := I.I[0];
      Z.Files[0].CommonFileHeader.Crc32 := I.I[1];
      ZPut(O, Z.Sub_004A0D74(0));
    finally
      Z.Free;
    end;
    Exit;
  end;
  GuardBegin;
  FillChar(Obj, SizeOf(Obj), 0);
  FillChar(Arr, SizeOf(Arr), 0);
  PInteger(@Arr[0])^ := 1;
  PInteger(@Arr[4])^ := 1;
  PLongWord(@Arr[8 + $0E])^ := I.I[1];
  PLongWord(@Arr[8 + $16])^ := I.I[0];
  PPointer(@Arr[8 + $26])^ := ZStr(I.S);
  Obj[1] := @Arr[8];
  R := nil;
  OZGet(OA($4A0D74))(@Obj, 0, R);
  ZPut(O, OStr(R));
  GuardEnd;
  SetOrigMemory;
end;

procedure Register12;
begin
  AddP('ZLib write (deflate 1.0.4)', $4978A0, 0, 0, 2, False, GenZWrite, R_ZWrite);
  AddP('OSWZipFile.GetUncompressed', $4A0D74, 0, 0, 3, False, GenZRead, R_ZRead);
  Tests[High(Tests)].Known := KnownZRead;
end;

{$I OC3DiffNet.inc}
{$I OC3DiffWorld.inc}
{$I OC3DiffRec.inc}
{$I OC3DiffPath.inc}
{$I OC3DiffTrack.inc}
{$I OC3DiffGrid.inc}
{$I OC3DiffCrowd.inc}
{$I OC3DiffTerr.inc}
{$I OC3DiffGen.inc}
{$I OC3DiffTime.inc}

procedure Register;
begin
  RegisterNet;
  RegisterRec;
  RegisterPath;
  RegisterTrack;
  RegisterGrid;
  RegisterCrowd;
  RegisterTerr;
  RegisterGen;
  RegisterTime;
  Register6;
  Register7;
  Register8;
  Register9;
  Register10;
  Register11;
  Register12;
  AddVVFV($4A2E78, Sub_004A2E78);
  AddEuler($4A610C, Sub_004A610C);
  AddEuler($4A61C8, Sub_004A61C8);
  AddMatToEuler($4A70FC, Sub_004A70FC);
  AddRayTri($4A758C, Sub_004A758C);
  AddDecompose($4A5218, Sub_004A5218);
  AddDivMod($4A6F88, Sub_004A6F88);
  AddI64($4A6CD0, Sub_004A6CD0);
  AddDblM($4A3D40, Sub_004A3D40);
  AddAffM($4A3DB0, Sub_004A3DB0);
  AddFrustum($4A7D00, Sub_004A7D00);
  AddInFrustum($4A7E38, Sub_004A7E38);
  AddInFrustum($4A7F04, Sub_004A7F04);
  AddInFrustumR($4A7FD0, Sub_004A7FD0);
  AddToWords($4A86C8, Sub_004A86C8);
  AddFromWords($4A870C, Sub_004A870C);
  AddVAMV($4A4A50, Sub_004A4A50);
  AddQd3B($50E8C8, Sub_0050E8C8);
  AddvarQdQd($50F0BC, Sub_0050F0BC);
  AddvarQdvarQd($50F524, Sub_0050F524);
  Add2f2f2f($50FC54, Sub_0050FC54);
  Add2f2f2f($50FC84, Sub_0050FC84);
  Add2fF2f($50FCBC, Sub_0050FCBC);
  AddSwapF($50DBDC, Sub_0050DBDC);
  AddM2BByte($50DC48, Sub_0050DC48);
  AddM2LInt($50DC8C, Sub_0050DC8C);
  AddM2LMake($50FDA8, Sub_0050FDA8);
  AddM2BB($50FDE0, Sub_0050FDE0);
  AddM2BInt($50FE30, Sub_0050FE30);
  AddM2BM2B($50FE58, Sub_0050FE58);
  AddM2BM2B($50FE94, Sub_0050FE94);
  AddvarQd($50FED0, Sub_0050FED0);
  AddVM($4A3DE8, Sub_004A3DE8);
  AddVM($4A3E0C, Sub_004A3E0C);
  AddQQM($4A3E30, Sub_004A3E30);
  AddAMS($4A4AF4, Sub_004A4AF4);
  AddvarMV($4A4FC8, Sub_004A4FC8);
  AddVVQ($4A572C, Sub_004A572C);
  AddQQQ($4A5758, Sub_004A5758);
  AddQQQS($4A5954, Sub_004A5954);
  AddQQQB($4A5904, Sub_004A5904);
  AddClosest($4A5B0C, Sub_004A5B0C);
  AddEIE($4A63E4, Sub_004A63E4);
  AddSIE($4A648C, Sub_004A648C);
  AddEEE($4A6828, Sub_004A6828);
  AddEE($4A6914, Sub_004A6914);
  AddEEE($4A6BA4, Sub_004A6BA4);
  AddEEE($4A6C14, Sub_004A6C14);
  AddEE($4A69AC, Sub_004A69AC);
  AddEE($4A69D8, Sub_004A69D8);
  AddVV1($4A6A20, Sub_004A6A20);
  AddVV1($4A3308, Sub_004A3308);
  AddVV1($4A3564, Sub_004A3564);
  AddQQ1($4A34A0, Sub_004A34A0);
  AddQQ1($4A357C, Sub_004A357C);
  AddQQ1($4A3D14, Sub_004A3D14);
  AddvarQQ($4A6DAC, Sub_004A6DAC);
  AddQQQQ($4A6DF0, Sub_004A6DF0);
  AddPlanes3($4A7890, Sub_004A7890);
  AddSSS($4A7B80, Sub_004A7B80);
  AddSSSW($4A862C, Sub_004A862C);
  AddWSSS($4A8694, Sub_004A8694);
  AddSSSS($4A2B88, Sub_004A2B88);
  AddQQFQ($4A2DB0, Sub_004A2DB0);
  AddQQvarQF($4A2DF4, Sub_004A2DF4);
  AddVVVE($4A2A20, Sub_004A2A20);
  AddQQQE($4A2A40, Sub_004A2A40);
  AddQQQ($4A2A94, Sub_004A2A94);
  AddQQvarQ($4A2ACC, Sub_004A2ACC);
  AddQQvarV($4A2B04, Sub_004A2B04);
  AddQQvarQ($4A2B38, Sub_004A2B38);
  AddQQQ($4A3740, Sub_004A3740);
  AddQQS($4A39B0, Sub_004A39B0);
  AddVVM($4A84A0, Sub_004A84A0);
  AddMVM($4A859C, Sub_004A859C);
  AddRayPlane($4A74DC, Sub_004A74DC);
  AddPointPlaneQ($4A7BE0, Sub_004A7BE0);
  AddPointPlaneV($4A7C6C, Sub_004A7C6C);
  AddSphereI($4A76EC, Sub_004A76EC);
  AddSphereB($4A77F8, Sub_004A77F8);
  AddVVVvarV($50E688, Sub_0050E688);
  AddQdQd($50E6D4, Sub_0050E6D4);
  AddvarQdF($50E6F8, Sub_0050E6F8);
  AddQdQdB($50E87C, Sub_0050E87C);
  Addvar4V($50EA00, Sub_0050EA00);
  Addvar4V($50EC38, Sub_0050EC38);
  AddSSRB($50FEF4, Sub_0050FEF4);
  AddRRB($50FF30, Sub_0050FF30);
  AddSSSRB($50FF64, Sub_0050FF64);
  AddCirc($510718, Sub_00510718);
  AddQuS($4A5DE8, Sub_004A5DE8);
  AddvarQu($4A5E10, Sub_004A5E10);
  AddEE($4A677C, Sub_004A677C);
  AddSE($4A63D4, Sub_004A63D4);
  AddSE($4A64E4, Sub_004A64E4);
  AddSE($4A6520, Sub_004A6520);
  AddSE($4A67B8, Sub_004A67B8);
  AddSE($4A6810, Sub_004A6810);
  AddSE($4A6924, Sub_004A6924);
  AddSE($4A6934, Sub_004A6934);
  AddSE($4A69CC, Sub_004A69CC);
  AddSE($4A69FC, Sub_004A69FC);
  AddSS1($4A6530, Sub_004A6530);
  AddSS1($4A65BC, Sub_004A65BC);
  AddSI($4A698C, Sub_004A698C);
  AddSI($4A6A5C, Sub_004A6A5C);
  AddSI($4A6A6C, Sub_004A6A6C);
  AddSI($4A6AA0, Sub_004A6AA0);
  AddSI($4A6AD4, Sub_004A6AD4);
  AddSI($4A6AF8, Sub_004A6AF8);
  AddEE($4A64B8, Sub_004A64B8);
  AddEE($4A64F4, Sub_004A64F4);
  AddSSE($4A6838, Sub_004A6838);
  AddSSE($4A6970, Sub_004A6970);
  AddSSS($4A6848, Sub_004A6848);
  AddSSS($4A6B7C, Sub_004A6B7C);
  AddSSS($4A6BEC, Sub_004A6BEC);
  AddSSS($4A6410, Sub_004A6410);
  AddSSS($4A6EC8, Sub_004A6EC8);
  AddSSSS($4A6C5C, Sub_004A6C5C);
  AddSSSS($4A6E64, Sub_004A6E64);
  AddSSSBc($4A6B30, Sub_004A6B30);
  AddIIc($4A6D10, Sub_004A6D10);
  AddIIc($4A6D18, Sub_004A6D18);
  AddIIIc($4A6E54, Sub_004A6E54);
  AddS9S($4A4B34, Sub_004A4B34);
  AddSinCos($4A6634, Sub_004A6634);
  AddSinCosR($4A6644, Sub_004A6644);
  AddSSM($4A3E68, Sub_004A3E68);
  AddSSM($4A3EAC, Sub_004A3EAC);
  AddSSM($4A3EF0, Sub_004A3EF0);
  AddVFM($4A3F34, Sub_004A3F34);
  AddQFM($4A4040, Sub_004A4040);
  AddMMvarM($4A405C, Sub_004A405C);
  AddMMvarM($4A4438, Sub_004A4438);
  AddQMQ($4A4814, Sub_004A4814);
  AddVMV($4A4910, Sub_004A4910);
  AddVMV($4A49B8, Sub_004A49B8);
  AddvarVVM($4A4964, Sub_004A4964);
  AddvarVVM($4A4A04, Sub_004A4A04);
  AddMS($4A4B7C, Sub_004A4B7C);
  AddvarM($4A4C3C, Sub_004A4C3C);
  AddvarM($4A4FE8, Sub_004A4FE8);
  AddvarM($4A5048, Sub_004A5048);
  AddvarM($4A50B8, Sub_004A50B8);
  AddvarMF($4A4F8C, Sub_004A4F8C);
  AddMM($4A5158, Sub_004A5158);
  AddVVVvarV($4A5654, Sub_004A5654);
  AddVVVvarV($4A569C, Sub_004A569C);
  AddQQQvarV($4A56E4, Sub_004A56E4);
  AddVVVQ($4A5784, Sub_004A5784);
  AddvarQ($4A57B4, Sub_004A57B4);
  AddQVE($4A57F4, Sub_004A57F4);
  AddQQE2($4A5810, Sub_004A5810);
  AddQVS($4A582C, Sub_004A582C);
  AddQVS($4A5884, Sub_004A5884);
  AddVVVS($4A592C, Sub_004A592C);
  AddVVVB($4A58DC, Sub_004A58DC);
  AddVVVV($4A597C, Sub_004A597C);
  AddVVVS($4A59E8, Sub_004A59E8);
  AddVVVV($4A5A20, Sub_004A5A20);
  AddVVVS($4A5AD4, Sub_004A5AD4);
  AddVVVVS($4A5D98, Sub_004A5D98);
  AddQuQuQu($4A5E6C, Sub_004A5E6C);
  AddQuM($4A5F08, Sub_004A5F08);
  AddFVQu($4A609C, Sub_004A609C);
  AddQuQuFQu($4A6FA4, Sub_004A6FA4);
  AddSSS2($50DBF0, Sub_0050DBF0);
  AddVVS($5103E0, Sub_005103E0);
  AddVVS($510BBC, Sub_00510BBC);
  AddVS($5105F0, Sub_005105F0);
  AddVVV($510528, Sub_00510528);
  AddVVvarV($51058C, Sub_0051058C);
  AddQQvarQ($5104C0, Sub_005104C0);
  AddVarVF2($510674, Sub_00510674);
  AddFV($510464, Sub_00510464);
  AddS6B($51004C, Sub_0051004C);
  AddS6B($51098C, Sub_0051098C);
  AddS6B($5109DC, Sub_005109DC);
  AddS5B($510A18, Sub_00510A18);
  AddSSI($5106B4, Sub_005106B4);
  AddSSSB($50FBB4, Sub_0050FBB4);
  AddIISS($50FBE4, Sub_0050FBE4);
  AddVVFB($50FD08, Sub_0050FD08);
  Add2S($50FCDC, Sub_0050FCDC);
  Add1S($50FCF4, Sub_0050FCF4);
  AddVar2F($50FCA0, Sub_0050FCA0);
  AddQ4S($50EE6C, Sub_0050EE6C);
  AddQ4SSS($50EEDC, Sub_0050EEDC);
  AddQ4SSI($50EF78, Sub_0050EF78);
  AddIIIB($50FBA0, Sub_0050FBA0);
  AddII($50DBB8, Sub_0050DBB8);
  AddIIByte($50DAEC, Sub_0050DAEC);
  AddIII($50DB08, Sub_0050DB08);
  AddVVE($4A3528, Sub_004A3528);
  AddVVE($4A38F4, Sub_004A38F4);
  AddVVE($4A3910, Sub_004A3910);
  AddVVE($4A3950, Sub_004A3950);
  AddVVE($4A3988, Sub_004A3988);
  AddQQE($4A29E8, Sub_004A29E8);
  AddQQE($4A3930, Sub_004A3930);
  AddQQE($4A396C, Sub_004A396C);
  AddQQE($4A399C, Sub_004A399C);
  AddVE($4A31FC, Sub_004A31FC);
  AddVE($4A3214, Sub_004A3214);
  AddVE($4A3264, Sub_004A3264);
  AddQE($4A3224, Sub_004A3224);
  AddQE($4A3278, Sub_004A3278);
  AddVVV($4A2338, Sub_004A2338);
  AddVVV($4A2A60, Sub_004A2A60);
  AddVVV($4A3724, Sub_004A3724);
  AddVVV($4A39D0, Sub_004A39D0);
  AddVVV($4A3A10, Sub_004A3A10);
  AddVVvarV($4A2354, Sub_004A2354);
  AddVVvarV($4A2370, Sub_004A2370);
  AddVVvarV($4A2520, Sub_004A2520);
  AddVarV($4A359C, Sub_004A359C);
  AddVarQ($4A3418, Sub_004A3418);
  AddVarQ($4A35B4, Sub_004A35B4);
  AddVarVF($4A2478, Sub_004A2478);
  AddVarVF($4A35D4, Sub_004A35D4);
  AddVFV($4A368C, Sub_004A368C);
  AddVFV($4A3BE4, Sub_004A3BE4);
  AddVFV($4A3C30, Sub_004A3C30);
  AddVFV($4A3C7C, Sub_004A3C7C);
  AddVFV($4A3CC8, Sub_004A3CC8);
  AddSSE($4A31C8, Sub_004A31C8);
  AddSSS($4A323C, Sub_004A323C);
  AddSSSE($4A31E0, Sub_004A31E0);
  AddSSSS($4A2B6C, Sub_004A2B6C);
  AddVVB($4A3858, Sub_004A3858);
  AddVVB($4A389C, Sub_004A389C);
  AddVB($4A38BC, Sub_004A38BC);
  AddQQB($4A3830, Sub_004A3830);
  AddQQB($4A3878, Sub_004A3878);
  AddVVFV($4A2C00, Sub_004A2C00);
  AddVVFV($4A2D38, Sub_004A2D38);
  Add('OSWGeometry.MakeVector', $4A2144, 3, 0, 0, False, GenSingles, R_4A2144);
  Add('OSWGeometry.VectorSubtract', $4A2504, 6, 0, 0, False, GenSingles, R_4A2504);
  Add('OSWGeometry.VectorCombine', $4A27D0, 8, 0, 0, False, GenSingles, R_4A27D0);
  Add('OSWGeometry.VectorDotProduct', $4A29D0, 6, 0, 0, False, GenSingles, R_4A29D0);
  Add('OSWGeometry.NormalizeVector', $4A328C, 3, 0, 0, False, GenSingles, R_4A328C);
  Add('OSWGeometry.RotateVectorAroundY', $4A3B9C, 4, 0, 0, False, GenSingles, R_4A3B9C);
  Add('XMath.VectorEquals', $50FD4C, 7, 0, 0, False, GenSingles, R_50FD4C);
  Add('XMath.LinesIntersection', $50E24C, 8, 0, 0, False, GenSingles, R_50E24C);
  Add('XMath.LinesIntersection(plain)', $50E24C, 8, 0, 0, False, GenSinglesPlain, R_50E24C);
  Add('XMath.Det', $50DFE0, 4, 0, 0, False, GenSinglesPlain, R_50DFE0);
  Add('XMath.LineIntersection', $50DFF8, 8, 0, 0, False, GenSinglesPlain, R_50DFF8);
  Add('XMath.LineIntersectionOutside', $50E164, 8, 0, 0, False, GenSinglesPlain, R_50E164);
  Add('XMath.Sub_0050E43C', $50E43C, 8, 0, 0, False, GenSinglesPlain, R_50E43C);
  Add('XMath.Sub_0050E4D0', $50E4D0, 8, 0, 0, False, GenSinglesPlain, R_50E4D0);
  Add('XMath.Sub_00510C60', $510C60, 6, 0, 0, False, GenSinglesPlain, R_510C60);
  Add('XMath.Sub_00510D6C', $510D6C, 6, 0, 0, False, GenSinglesPlain, R_510D6C);
  Add('SysUtils.TextToFloat', $40E95C, 0, 0, 0, True, GenNumText, R_TextToFloat);
  Add('System.@ValLong', $403C80, 0, 0, 0, True, GenNumText, R_ValLong);
  Add('SysUtils.TryStrToFloat(Single)', $40EB54, 0, 0, 0, True, GenNumText, R_TryFloatS);
  Add('SysUtils.TryStrToFloat(Double)', $40EB28, 0, 0, 0, True, GenNumText, R_TryFloatD);
  Add('SysUtils.TryStrToFloat(Extended)', $40EB0C, 0, 0, 0, True, GenNumText, R_TryFloatE);
  Add('SysUtils.StrToFloatDef', $40EAD0, 0, 0, 0, True, GenNumText, R_StrToFloatDef);
  Add('SysUtils.StrToIntDef', $40C9B4, 0, 0, 0, True, GenNumText, R_StrToIntDef);
  Add('SysUtils.TryStrToInt', $40C9CC, 0, 0, 0, True, GenNumText, R_TryStrToInt);
  Add('System.@ValExt', $403FB8, 0, 0, 0, True, GenNumText, R_ValExt);
  Tests[High(Tests)].Known := KnownValExt;
  Add('System.@Pow10', $4040BC, 0, 1, 1, False, GenExts, R_Pow10);
  Add('System.@EXP', $403414, 0, 1, 0, False, GenExts, R_Exp);
  Add('System.@FRAC', $40343C, 0, 1, 0, False, GenExts, R_Frac);
  Add('Math.IntPower', $439F78, 0, 1, 1, False, GenExts, R_IntPower);
  Add('Math.Power', $43A02C, 0, 2, 0, False, GenExts, R_Power);
  Add('Math.Sign(Double)', $43A2AC, 0, 1, 0, False, GenExts, R_Sign);
  Add('Math.SameValue(Extended)', $43A2F4, 0, 4, 0, False, GenExts, R_SameValue);
  Add('System.@RandInt', $403A0C, 0, 0, 2, False, GenSingles, R_RandInt);
  Add('System.@RandExt', $403A28, 0, 0, 1, False, GenSingles, R_RandExt);
  Add('XHash.MD5 of a string', $6BE484, 0, 0, 0, True, GenText, R_MD5Str);
  Add('SysUtils.FloatToStr', $40E45C, 0, 1, 0, False, GenExts, R_FloatToStr);
end;

{ ---- guarded call: a hardware exception (x87 exception under $1372, access violation) of either side is caught
  by an SEH frame of its own and becomes part of the result, whatever code it comes from ---- }

var
  GRun: TRunProc;
  GSide: Integer;
  GI: ^TInp;
  GO: ^TOut;
  GuardESP: LongWord;
  GuardCode: LongWord;
  GPasExc: AnsiString;

procedure CallRun;
begin
  try
    GRun(GSide, GI^, GO^);
    { a pending x87 exception of the last store (the port's code has no WAIT after it, the original has) is
      raised here, inside the call, instead of being lost in the FNINIT that follows }
    asm
      fwait
    end;
  except
    on E: Exception do
      GPasExc := AnsiString(E.ClassName);
  end;
end;

procedure RecoverPoint; assembler; nostackframe;
asm
  cld  { a fault inside a backward Move of the original (STD) leaves the direction flag set }
  mov esp, GuardESP
  pop dword ptr fs:[0]
  add esp, 4
  pop edi
  pop esi
  pop ebx
  pop ebp
  mov eax, GuardCode
end;

function SehHandler(Rec: PExceptionRecord; Frame: Pointer; Ctx: PContext; Disp: Pointer): LongInt; cdecl;
begin
  if GuardCode = 0 then
    GuardCode := Rec^.ExceptionCode;
  Ctx^.Eip := LongWord(PtrUInt(@RecoverPoint));
  Result := 0;  { ExceptionContinueExecution }
end;

{ A hardware exception inside the original's code with one of its own SEH frames on the stack (string routines:
  try/finally of the temporaries) never reaches SehHandler: the system refuses those handlers (code outside any
  loaded image) and ends the process. A vectored handler sees it first: a fault at an address of the mapped image
  during a guarded call ends the call the same way. }
type
  TExcPointers = record
    Rec: PExceptionRecord;
    Ctx: PContext;
  end;
  PExcPointers = ^TExcPointers;

var
  GuardActive: Boolean = False;

function AddVectoredExceptionHandler(First: LongWord; Handler: Pointer): Pointer; stdcall;
  external 'kernel32.dll';

function VehHandler(P: PExcPointers): LongInt; stdcall;
var
  Ip: PtrUInt;
begin
  Result := 0;  { EXCEPTION_CONTINUE_SEARCH }
  if not GuardActive then
    Exit;
  Ip := P^.Ctx^.Eip;
  { a fault in the original's code, or a Pascal exception (raise of an import stub) while the original runs:
    its SEH frames would be walked }
  if ((Ip >= PtrUInt(OA(cOrigBase))) and (Ip < PtrUInt(OA(cOrigBase)) + OrigSize)) or
    ((GSide = 0) and (P^.Rec^.ExceptionCode = $E0465043)) or (P^.Rec^.ExceptionCode = cHangCode) then
  begin
    if GuardCode = 0 then
      GuardCode := P^.Rec^.ExceptionCode;
    P^.Ctx^.Eip := LongWord(PtrUInt(@RecoverPoint));
    Result := -1;  { EXCEPTION_CONTINUE_EXECUTION }
  end;
end;

function GuardedCallRun: LongWord; assembler; nostackframe;
asm
  push ebp
  push ebx
  push esi
  push edi
  push offset SehHandler
  push dword ptr fs:[0]
  mov dword ptr fs:[0], esp
  mov GuardESP, esp
  mov GuardCode, 0
  call CallRun
  jmp RecoverPoint
end;

{ the port's hardware exceptions come back as the Pascal exceptions of FPC's SEH frames (try/finally of string
  temporaries): both sides are compared by these classes }
function SehName(C: LongWord): string;
begin
  case C of
    $C000008E: Result := 'EZeroDivide';
    $C0000090, $C000008F, $C0000092: Result := 'EInvalidOp';
    $C0000091: Result := 'EOverflow';
    $C0000093, $C000008D: Result := 'EUnderflow';
    $C0000005: Result := 'EAccessViolation';
    $C0000094: Result := 'EDivByZero';
    $C0000095: Result := 'EIntOverflow';
    $E0465043: Result := 'PascalException';
    cHangCode: Result := 'endless loop';
  else
    Result := 'SEH_' + IntToHex(C, 8);
  end;
end;

procedure RunSide(const T: TTest; Side: Integer; var I: TInp; var O: TOut; SaveSeed: LongWord);
var
  C: LongWord;
begin
  O.N := 0;
  O.Text := '';
  O.Exc := '';
  Seed := SaveSeed;   { the same extra random draws inside Run on both sides }
  GRun := T.Run;
  GSide := Side;
  GI := @I;
  GO := @O;
  GPasExc := '';
  ResetFPU(CallCW);
  OrigRaised := '';
  OrigImportRet := 0;
  GuardActive := True;
  C := GuardedCallRun;
  GuardActive := False;
  if GuardOn then
    GuardEnd;
  if (C = $E0465043) and (OrigRaised <> '') then
    O.Exc := AnsiString(OrigRaised)   { a raise of the original: its class }
  else if (C = $E0465043) and (OrigImportRet <> 0) then
    O.Exc := AnsiString(Format('Import call at 0x%.6X', [OrigImportRet - 5]))
  else if C <> 0 then
    O.Exc := AnsiString(SehName(C))
  else
    O.Exc := GPasExc;
  O.Trace := '';
  if O.Exc <> '' then
    O.Trace := LogText;
  if O.Exc <> '' then
    O.N := 0;           { an exception is the result: the outputs written before it are not compared }
  ResetFPU(cHarnessCW);
end;

var
  KnownCount: Integer;
  BothRaised: Integer;        { runs of the current routine that ended with an exception on both sides }

{ long logs (scenario tests): only the place of the first difference }
procedure WriteTextDiff(const O0, O1: TOut);
var
  P, Q: Integer;
begin
  P := 1;
  while (P <= Length(O0.Text)) and (P <= Length(O1.Text)) and (O0.Text[P] = O1.Text[P]) do
    Inc(P);
  Q := P - 60;
  if Q < 1 then
    Q := 1;
  WriteLn('    begin: ', Esc(Copy(O1.Text, 1, 300)));
  WriteLn('    first difference at ', P, ' of ', Length(O0.Text), ' / ', Length(O1.Text), ' after: ',
    Esc(Copy(O0.Text, Q, P - Q)));
  WriteLn('    orig: ', Esc(Copy(O0.Text, P, 80)), ' ', string(O0.Exc));
  WriteLn('    port: ', Esc(Copy(O1.Text, P, 80)), ' ', string(O1.Exc));
  if (O0.Exc <> '') and (O0.Trace <> '') then
    WriteLn('    orig, end of the log before the exception: ', Esc(Copy(O0.Trace, Length(O0.Trace) - 100, 101)));
  if (O1.Exc <> '') and (O1.Trace <> '') then
    WriteLn('    port, end of the log before the exception: ', Esc(Copy(O1.Trace, Length(O1.Trace) - 100, 101)));
end;

function RunTest(const T: TTest): Integer;
var
  K, N, Shown: Integer;
  I, I0: TInp;
  O0, O1: TOut;
  S: LongWord;
begin
  Result := 0;
  Shown := 0;
  BothRaised := 0;
  Seed := $2545F491 xor T.Addr xor SeedOption;
  if Seed = 0 then
    Seed := 1;                { xorshift stays at 0 }
  N := Count;
  if T.Share > 1 then
    N := (Count + T.Share - 1) div T.Share;
  for K := 0 to N - 1 do
  begin
    FillChar(I.F, SizeOf(I.F), 0);
    FillChar(I.E, SizeOf(I.E), 0);
    FillChar(I.I, SizeOf(I.I), 0);
    I.S := '';
    T.Gen(K, I);
    GCur := @T;
    I0 := I;
    S := Rnd;
    if K < Show then
    begin
      Write('  #', K, ' in:', InpStr(T, I), ' ...');
      Flush(Output);
    end;
    RunSide(T, 0, I, O0, S);
    if K < Show then
    begin
      Write(' orig done');
      Flush(Output);
    end;
    I := I0;
    RunSide(T, 1, I, O1, S);
    Seed := S;
    if (O0.Exc <> '') and (O1.Exc <> '') then
      Inc(BothRaised);
    if K < Show then
    begin
      WriteLn;
      WriteLn('    orig:', OutStr(O0));
      WriteLn('    port:', OutStr(O1));
    end;
    if not SameOut(O0, O1) and (((Copy(O0.Exc, 1, 6) = 'Import') and (O1.Exc <> '')) or
      (Assigned(T.Known) and T.Known(I, O0, O1))) then
      Inc(KnownCount)
    else if not SameOut(O0, O1) then
    begin
      Inc(Result);
      if Verbose or (Shown < 8) then
      begin
        Inc(Shown);
        WriteLn('  MISMATCH #', K, ' in:', InpStr(T, I));
        if Length(O0.Text) + Length(O1.Text) > 200 then
        begin
          WriteTextDiff(O0, O1);
          Continue;
        end;
        WriteLn('    orig:', OutStr(O0));
        WriteLn('    port:', OutStr(O1));
      end;
    end;
  end;
end;

{$I OC3DiffFns.inc}

procedure SetOrigGlobals;
begin
  SetOrigMemory;
  { RaiseExceptionProc of its System unit (set at 0x405084): the thunk of the import, a stub here }
  OrigPokeLong($8FD014, LongWord(PtrUInt(OA($401310))));
  { SysUtils globals the routines read (BSS of the original, normally set by its unit initialization) }
  OrigPokeByte($8FF8AB, Ord('.'));   { DecimalSeparator }
  OrigPokeByte($8FF8AA, Ord(','));   { ThousandSeparator }
  DefaultFormatSettings.DecimalSeparator := '.';
  DefaultFormatSettings.ThousandSeparator := ',';
end;

function ExeName: string;
begin
  Result := GetEnvironmentVariable('OC3_ORIG_EXE');
  if Result = '' then
  begin
    Result := GetEnvironmentVariable('OC3_GAME_DIR');
    if Result = '' then
      Result := ExtractFilePath(ParamStr(0)) + '..\game';
    Result := IncludeTrailingPathDelimiter(Result) + 'cossacks_gog.exe';
  end;
end;

var
  K, Bad, Total, BadTests: Integer;
  T0: QWord;
begin
  DiagQuiet := True;      { OC3Diag comes with the game units: no message boxes, no reports }
  DiagEnabled := False;
  ResetFPU(cHarnessCW);
  K := 1;
  while K <= ParamCount do
  begin
    if ParamStr(K) = '-n' then
    begin
      Inc(K);
      Count := StrToInt(ParamStr(K));
    end
    else if ParamStr(K) = '-show' then
    begin
      Inc(K);
      Show := StrToInt(ParamStr(K));
    end
    else if ParamStr(K) = '-v' then
      Verbose := True
    else if ParamStr(K) = '-cw' then
    begin
      Inc(K);
      CallCW := StrToInt('$' + ParamStr(K));
    end
    else if ParamStr(K) = '-seed' then
    begin
      Inc(K);
      SeedOption := LongWord(StrToInt64('$' + ParamStr(K)));
    end
    else if ParamStr(K) = '-part' then
    begin
      Inc(K);
      Part := StrToInt(Copy(ParamStr(K), 1, Pos('/', ParamStr(K)) - 1)) - 1;
      Parts := StrToInt(Copy(ParamStr(K), Pos('/', ParamStr(K)) + 1, 9));
    end
    else if ParamStr(K) = '-only' then
    begin
      Inc(K);
      Only := LowerCase(ParamStr(K));
    end
    else if ParamStr(K) = '-places' then     { <side> <orders>: see OC3DiffGrid.inc }
    begin
      CrowdSide := StrToInt(ParamStr(K + 1));
      PlaceRuns := StrToInt(ParamStr(K + 2));
      Inc(K, 2);
    end
    else if ParamStr(K) = '-fns' then        { <unit, part of a name or *> <runs> <first>: see OC3DiffFns.inc }
    begin
      FnsFilter := ParamStr(K + 1);
      FnsRuns := StrToInt(ParamStr(K + 2));
      FnsFirst := StrToInt(ParamStr(K + 3));
      Inc(K, 3);
    end
    else if ParamStr(K) = '-fnstest' then    { <runs>: every script function as a test }
    begin
      Inc(K);
      FnsRuns := StrToInt(ParamStr(K));
      FnsFilter := '';
    end
    else if ParamStr(K) = '-crowd' then      { <side> <units> <crowds> <ms> <first scene> <stuck limit>: see OC3DiffCrowd.inc }
    begin
      CrowdSide := StrToInt(ParamStr(K + 1));
      CrowdUnits := StrToInt(ParamStr(K + 2));
      CrowdSeeds := StrToInt(ParamStr(K + 3));
      CrowdPace := StrToInt(ParamStr(K + 4));
      CrowdFrom := StrToInt(ParamStr(K + 5));
      CrowdStuck := StrToInt(ParamStr(K + 6));
      Inc(K, 6);
    end;
    Inc(K);
  end;
  if not OrigMap(ExeName) then
  begin
    WriteLn('OC3Diff: skipped (', OrigError, ')');
    Halt(0);
  end;
  WriteLn('OC3Diff: original mapped at $', IntToHex(PtrUInt(OA(cOrigBase)), 8), ', ', Count, ' inputs per routine');
  SetOrigGlobals;
  AddVectoredExceptionHandler(1, @VehHandler);
  Register;
  if PlaceRuns > 0 then
  begin
    GridMeasure(CrowdSide, PlaceRuns);
    Halt(0);
  end;
  if FnsRuns > 0 then
  begin
    CollectFns;
    Halt(Ord((FnsMeasure(FnsFilter, FnsRuns, FnsFirst, FnsFilter = '') > 0) and (FnsFilter = '')));
  end;
  if CrowdUnits > 0 then
  begin
    CrowdMeasure(CrowdSide, CrowdUnits, CrowdSeeds);
    Halt(0);
  end;
  Total := 0;
  BadTests := 0;
  T0 := GetTickCount64;
  for K := 0 to High(Tests) do
  begin
    if (Only <> '') and (Pos(Only, LowerCase(Tests[K].Name)) = 0) then
      Continue;
    if K mod Parts <> Part then
      Continue;
    WriteLn(Format('%-34s 0x%.6X', [Tests[K].Name, Tests[K].Addr]));
    KnownCount := 0;
    Bad := RunTest(Tests[K]);
    if (KnownCount > 0) and (Tests[K].Defect <> '') then
      WriteLn(Format('  (%d differences from an open error of the port: %s)', [KnownCount, Tests[K].Defect]))
    else if KnownCount > 0 then
      WriteLn(Format('  (%d known differences, not translation errors)', [KnownCount]));
    if BothRaised > 0 then
      WriteLn(Format('  (%d runs ended with an exception on both sides)', [BothRaised]));
    Inc(Total);
    if Bad > 0 then
    begin
      Inc(BadTests);
      WriteLn(Format('  -> %d of %d differ', [Bad, Count]));
    end
    else
      WriteLn('  -> ok');
  end;
  WriteLn(Format('OC3Diff: %d routines, %d differ, %d inputs each, %d ms', [Total, BadTests, Count,
    GetTickCount64 - T0]));
  if BadTests > 0 then
    Halt(1);
end.
