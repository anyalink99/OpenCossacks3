unit TestDiffFindings2;
{ Differences between the port and the original found by the differential harness, second set (OSWUtils string
  helpers, the truncating roundings of OSWGeometry). The expected results are those of the original routines on the
  same inputs, called in-process by the harness (python tools/port/build.py --diff) under the control word $1372. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, Math, fpcunit, testregistry, OSWVectorTypes, OSWGeometry, OSWUtils, D7StrUtils, D7FloatStr;

type
  TTestDiffFindings2 = class(TTestCase)
  private
    FSavedCW: Word;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestTruncOutOfRangeRaisesAtNextFPUOp;
    procedure TestFloorCeilNaNRaise;
    procedure TestTruncMaskedGivesIndefinite;
    procedure TestColorToHexOutOfRangeRaises;
    procedure TestExtractQuotedUnterminated;
    procedure TestExtractQuotedDoubled;
    procedure TestDelimiterStringsUnterminatedQuote;
    procedure TestAnsiCaseOfTheCodePage;
    procedure TestFormatGeneral;
  end;

implementation

procedure TTestDiffFindings2.SetUp;
begin
  FSavedCW := Get8087CW;
  Set8087CW($1372);
end;

procedure TTestDiffFindings2.TearDown;
begin
  Set8087CW(FSavedCW);
end;

{ a floating-point operation after the call: the pending invalid-operation flag raises there }
function UseResult(R: Integer): Integer;
var
  X: Extended;
begin
  X := R;
  X := X * 2;
  Result := Trunc(X / 2);
end;

{ 0x4A698C: fistp under the chop word $1F3F (all masked) sets IE for 3E9, then fldcw puts the game's word back
  (invalid unmasked): the next x87 instruction raises. The port returned Low(Integer) without the flag. }
procedure TTestDiffFindings2.TestTruncOutOfRangeRaisesAtNextFPUOp;
var
  Raised: Boolean;
begin
  Raised := False;
  try
    UseResult(Sub_004A698C(3E9));
  except
    on EInvalidOp do
      Raised := True;
  end;
  Set8087CW($1372);
  AssertTrue('EInvalidOp after Trunc(3E9)', Raised);
  { in range: no flag }
  AssertEquals(-7, UseResult(Sub_004A698C(-7.9)));
  AssertEquals(2147483520, Sub_004A698C(2147483520.0));
end;

{ 0x4A6A6C / 0x4A6AA0: the same fist under the chop word, so INF / NaN / 1E20 raise at the compare after it }
procedure TTestDiffFindings2.TestFloorCeilNaNRaise;
var
  K: Integer;
  Raised: Boolean;
  V: Single;
begin
  for K := 0 to 3 do
  begin
    case K of
      0: V := NaN;
      1: V := Infinity;
      2: V := 1E20;
    else
      V := -1E20;
    end;
    Raised := False;
    try
      if Odd(K) then
        UseResult(Sub_004A6A6C(V))
      else
        UseResult(Sub_004A6AA0(V));
    except
      on EInvalidOp do
        Raised := True;
    end;
    Set8087CW($1372);
    AssertTrue('raises ' + IntToStr(K), Raised);
  end;
  AssertEquals(-3, Sub_004A6AA0(-2.5));
  AssertEquals(2, Sub_004A6A6C(2.5));  { the original's quirk: no increment for a positive fraction }
end;

{ masked (as under $137F): the integer indefinite }
procedure TTestDiffFindings2.TestTruncMaskedGivesIndefinite;
var
  R: Integer;
begin
  Set8087CW($137F);
  R := Sub_004A698C(-5E9);
  ClearExceptions(False);
  Set8087CW($1372);
  AssertEquals(Low(Integer), R);
end;

{ 0x89AA14: a component of 16777215 * 255 is out of the Integer range; the original raises EInvalidOp (the port
  gave '80000000...') }
procedure TTestDiffFindings2.TestColorToHexOutOfRangeRaises;
var
  C: TVector;
  Raised: Boolean;
begin
  C[0] := 16777215;
  C[1] := 100;
  C[2] := 0;
  C[3] := -1;
  Raised := False;
  try
    Sub_0089AA14(C);
  except
    on EInvalidOp do
      Raised := True;
  end;
  Set8087CW($1372);
  AssertTrue('EInvalidOp', Raised);
  C[0] := 0.009781048633;
  C[1] := 1.129996896;
  C[2] := 0.9300439358;
  C[3] := 0.7162686586;
  AssertEquals('02120EDB6', Sub_0089AA14(C));
end;

function Quoted(const S: AnsiString; Q: AnsiChar; out Rest: Integer): AnsiString;
var
  Buf: array[0..255] of AnsiChar;
  P: PAnsiChar;
begin
  StrPLCopy(Buf, S, 250);
  P := @Buf[0];
  Result := D7AnsiExtractQuotedStr(P, Q);
  Rest := P - PAnsiChar(@Buf[0]);
end;

{ 0x40C38C: an unterminated quoted string is cut by one character (FPC keeps all of it), a single character
  gives '' }
procedure TTestDiffFindings2.TestExtractQuotedUnterminated;
var
  R: Integer;
begin
  AssertEquals(';[', Quoted('";[ ', '"', R));
  AssertEquals(4, R);
  AssertEquals('', Quoted('" ', '"', R));
  AssertEquals(2, R);
  AssertEquals('1] ', Quoted('[1]  ', '[', R));
  AssertEquals('', Quoted('x"', '"', R));
  AssertEquals(0, R);
  AssertEquals('ab', Quoted('"ab"c', '"', R));
  AssertEquals(4, R);
end;

procedure TTestDiffFindings2.TestExtractQuotedDoubled;
var
  R: Integer;
begin
  AssertEquals('a"b', Quoted('"a""b"x', '"', R));
  AssertEquals(6, R);
  { unterminated with a doubled quote: the length is one short, as in the original }
  AssertEquals('][2,3][1]"-', Quoted('"][2,3][1]""-4', '"', R));
  AssertEquals(14, R);
end;

{ 0x89AFC0 / 0x89B0B8 through D7AnsiExtractQuotedStr (results of the original) }
procedure TTestDiffFindings2.TestDelimiterStringsUnterminatedQuote;
begin
  AssertEquals('', Sub_0089B0B8('" ', '[', '"', 0));
  AssertEquals('1] ', Sub_0089B0B8('[1]  ', ';', '[', 0));
  AssertEquals('[2,3', Sub_0089B0B8('x"yx"y['#9'"23bc"  ,  "[2,3]', ' ', '"', 3));
  AssertEquals('2,3]] -', Sub_0089B0B8(''',1"'#9'[2,3]] -4', ',', '[', 2));
end;

{ 0x40BE54 / 0x40BE88 / 0x40BF2C: CharUpperBuffA / CharLowerBuffA / CompareStringA of the ANSI code page ($E4 and
  $C4 are one letter in both 1252 and 1251); FPC's AnsiUpperCase under the LCL is UTF-8 and kept $E4 }
procedure TTestDiffFindings2.TestAnsiCaseOfTheCodePage;
begin
  AssertEquals('upper', 'ABC'#$C4#$C4, D7AnsiUpperCase('abc'#$E4#$C4));
  AssertEquals('lower', 'x'#$E4, D7AnsiLowerCase('X'#$C4));
  AssertTrue('same', D7AnsiSameText('Ab'#$E4, 'aB'#$C4));
  AssertFalse('not same', D7AnsiSameText('ab', 'abc'));
  AssertEquals('', D7AnsiUpperCase(''));
end;

{ SysUtils.Format 0x40DDF8 with %g / %.<n>g: FloatToText(ffGeneral, precision 15 when none is given, held in 2..18,
  at least 3 exponent digits); FPC's Format writes '6.6E16' and 17 digits ('0.10000000149011612') }
procedure TTestDiffFindings2.TestFormatGeneral;
var
  X: Single;
  DS: Char;
begin
  DS := DefaultFormatSettings.DecimalSeparator;
  DefaultFormatSettings.DecimalSeparator := '.';
  try
    X := 0.1;
    AssertEquals('single', '0.100000001490116', D7FormatG(X));
    AssertEquals('exp', '1E020', D7FormatG(1E20));
    AssertEquals('.1g', '6.6E016', D7FormatG(6.622E16, 1));
    AssertEquals('.0g', '-4.5E002', D7FormatG(-450.101318303496, 0));
    AssertEquals('.0g small', '3.5', D7FormatG(3.5, 0));
    AssertEquals('.18g', '-7.449E-007', D7FormatG(-7.449E-7, 18));
    { OSWProcTextures 0x594256 writes the noise sharpness with FloatToStr, not FloatToStrF(ffGeneral, 15, 0) }
    AssertEquals('FloatToStr', '5E-5', D7FloatToStr(0.00005));
  finally
    DefaultFormatSettings.DecimalSeparator := DS;
  end;
end;

initialization
  RegisterTest(TTestDiffFindings2);
end.
