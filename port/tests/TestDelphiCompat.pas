unit TestDelphiCompat;
{ Places where FPC 3.2.2 / its RTL compute differently from Delphi 7 and the port reproduces the original.
  The expected float bits were produced by the routines of the game executable itself (System.@EXP 0x403414,
  Math.IntPower 0x439F78, Math.Power 0x43A02C, Math.SameValue 0x43A2F4, Math.Sign 0x43A2AC), run on the x87
  with the game's control word $133F; FPC's own routines give other last bits for most of these inputs.
  The layout tests pin the compiler settings of oc3.inc that keep the Delphi 7 sizes. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, Math, fpcunit, testregistry, D7Math, OSWRegExpr, Windows, D7IniChange, D7FloatStr, D7StrUtils;

type
  TTestDelphiCompat = class(TTestCase)
  private
    FSavedCW: Word;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestExp;
    procedure TestIntPowerNegative;
    procedure TestPower;
    procedure TestPowerSpecialValues;
    procedure TestSignDouble;
    procedure TestSameValueExtendedEpsilon;
    procedure TestSetSizes;
    procedure TestEnumSizes;
    procedure TestRecordAlignment;
    procedure TestCardinalSubtraction;
    procedure TestCardinalLoopBound;
    procedure TestIniChangeReadsTheLocale;
    procedure TestFormatFixedAndExponent;
    procedure TestStringListDuplicateOrder;
    procedure TestSameTextAllBytes;
    procedure TestSameTextStrings;
  end;

implementation

type
  TExtBits = array[0..9] of Byte;

{ 80-bit value written as in a disassembler listing: exponent word first, then the 64-bit mantissa }
function ExtHex(const X: Extended): string;
var
  B: TExtBits absolute X;
  I: Integer;
begin
  Result := '';
  for I := 9 downto 0 do
    Result := Result + IntToHex(B[I], 2);
end;

procedure TTestDelphiCompat.SetUp;
begin
  FSavedCW := Get8087CW;
  Set8087CW($133F);   { the game's control word (0x4BDD10) }
end;

procedure TTestDelphiCompat.TearDown;
begin
  Set8087CW(FSavedCW);
end;

procedure TTestDelphiCompat.TestExp;
begin
  AssertEquals('Exp(-9.1)', '3FF1EA2E1FDB84363773', ExtHex(D7Exp(-9.1)));      { FPC: ...774 }
  AssertEquals('Exp(-3.3)', '3FFA9712CDDC2DF41D24', ExtHex(D7Exp(-3.3)));      { FPC: ...D26 }
  AssertEquals('Exp(0.7)', '400080E15309344C35FF', ExtHex(D7Exp(0.7)));
  AssertEquals('Exp(2.5)', '4002C2EB7EC98F05D8EB', ExtHex(D7Exp(2.5)));        { FPC: ...8EA }
  AssertEquals('Exp(11.75)', '400FF790C78D800D216A', ExtHex(D7Exp(11.75)));    { FPC: ...167 }
end;

procedure TTestDelphiCompat.TestIntPowerNegative;
begin
  { the original divides 1 by the positive power at the end; FPC inverts the base first }
  AssertEquals('1.1^-7', '3FFE835E54977A503E00', ExtHex(D7IntPower(1.1, -7)));
  AssertEquals('1.1^-6', '3FFE90815D0D068B7767', ExtHex(D7IntPower(1.1, -6)));
  AssertEquals('1.1^-5', '3FFE9EF4B327ED9969BE', ExtHex(D7IntPower(1.1, -5)));
  AssertEquals('1.1^-4', '3FFEAED9F845855BF451', ExtHex(D7IntPower(1.1, -4)));
  AssertEquals('1.1^-3', '3FFEC0562AB2DF7EBFF3', ExtHex(D7IntPower(1.1, -3)));
  AssertEquals('3^13', '4013C29E980000000000', ExtHex(D7IntPower(3, 13)));
  AssertEquals('x^0', '3FFF8000000000000000', ExtHex(D7IntPower(0, 0)));
end;

procedure TTestDelphiCompat.TestPower;
begin
  AssertEquals('0.37^1.7', '3FFCBCE79DF52FEECB9E', ExtHex(D7Power(0.37, 1.7)));    { FPC: ...BA0 }
  AssertEquals('12.5^0.45', '4000C76DF61A2BC61D10', ExtHex(D7Power(12.5, 0.45)));
  AssertEquals('2^-3', '3FFC8000000000000000', ExtHex(D7Power(2, -3)));
  AssertEquals('1.1^-5', '3FFE9EF4B327ED9969BE', ExtHex(D7Power(1.1, -5)));        { FPC: ...9BD }
end;

procedure TTestDelphiCompat.TestPowerSpecialValues;
begin
  { FCOMP/SAHF of the original: a NaN compares "equal to 0" }
  AssertEquals('NaN^2', '00000000000000000000', ExtHex(D7Power(NaN, 2)));
  AssertEquals('2^NaN', '3FFF8000000000000000', ExtHex(D7Power(2, NaN)));
  AssertEquals('0^-2', '7FFF8000000000000000', ExtHex(D7Power(0, -2)));
  AssertTrue('2^Inf', IsNan(D7Power(2, Infinity)));
  AssertTrue('(-8)^(1/3)', IsNan(D7Power(-8, 1 / 3)));
end;

procedure TTestDelphiCompat.TestSignDouble;
var
  D: Double;
begin
  AssertEquals('+1', 1, D7Sign(0.25));
  AssertEquals('-1', -1, D7Sign(-0.25));
  AssertEquals('+0', 0, D7Sign(0.0));
  D := -0.0;
  PQWord(@D)^ := QWord($8000000000000000);
  AssertEquals('-0', 0, D7Sign(D));
  { the sign bit of a NaN decides; FPC's Math.Sign gives 0 }
  PQWord(@D)^ := QWord($FFF8000000000000);
  AssertEquals('-NaN', -1, D7Sign(D));
  PQWord(@D)^ := QWord($7FF8000000000000);
  AssertEquals('+NaN', 1, D7Sign(D));
end;

procedure TTestDelphiCompat.TestSameValueExtendedEpsilon;
var
  A, B: Single;
begin
  { two Singles 1E-5 + 2^-42 apart: inside the Extended epsilon 1E-5 the original passes (XSpacePartition,
    0x821C54), outside Single(1E-5) }
  PLongWord(@A)^ := $375A1A94;
  PLongWord(@B)^ := $3649539F;
  AssertTrue('Extended 1E-5', D7SameValue(A, B, 1E-5));
  AssertFalse('Single(1E-5) would not match', Abs(A - B) <= Single(1E-5));
  AssertTrue('symmetric', D7SameValue(B, A, 1E-5));
  AssertFalse('far', D7SameValue(1.0, 1.001, 1E-5));
  { epsilon 0: Max(Min(|A|, |B|) * 1E-16, 1E-16) }
  AssertTrue('eps 0, close', D7SameValue(1.0, 1.0 + 1E-17));
  AssertFalse('eps 0, apart', D7SameValue(1.0, 1.0 + 1E-15));
end;

type
  TSet17 = set of 0..16;
  TSet8To15 = set of 8..15;
  TSet5To20 = set of 5..20;
  TSet40 = set of 0..39;
  TEnum300 = (e300Low = 0, e300High = 299);
  TEnum3 = (e3A, e3B, e3C);
  TSet3 = set of TEnum3;

procedure TTestDelphiCompat.TestSetSizes;
var
  S: TSet8To15;
begin
  AssertEquals('set of an enum of 3', 1, SizeOf(TSet3));
  AssertEquals('set of 0..16 (3 bytes -> 4)', 4, SizeOf(TSet17));
  AssertEquals('set of 8..15', 1, SizeOf(TSet8To15));
  AssertEquals('set of 5..20', 4, SizeOf(TSet5To20));
  AssertEquals('set of 0..39', 5, SizeOf(TSet40));
  AssertEquals('set of AnsiChar', 32, SizeOf(TSysCharSet));
  S := [8];
  AssertEquals('element 8 is bit 0', 1, PByte(@S)^);
end;

procedure TTestDelphiCompat.TestEnumSizes;
begin
  AssertEquals('3 values', 1, SizeOf(TEnum3));
  AssertEquals('300 values', 2, SizeOf(TEnum300));
  AssertEquals('Boolean', 1, SizeOf(Boolean));
end;

type
  { oc3.inc: PACKRECORDS 8 = Delphi 7 $A8 }
  TRecDouble = record
    A: Byte;
    D: Double;
  end;
  TRecExtended = record
    A: Byte;
    E: Extended;
  end;
  TRecInt64 = record
    A: Byte;
    I: Int64;
  end;
{$A+}
  { FPC's $A+ is the default (C) packing, not Delphi's $A8: units must write $A8 }
  TRecDoubleAPlus = record
    A: Byte;
    D: Double;
  end;
{$A8}

procedure TTestDelphiCompat.TestRecordAlignment;
begin
  AssertEquals('Byte + Double', 16, SizeOf(TRecDouble));
  AssertEquals('Double at 8', 8, PtrUInt(@TRecDouble(nil^).D));
  AssertEquals('Byte + Extended', 24, SizeOf(TRecExtended));
  AssertEquals('Extended at 8', 8, PtrUInt(@TRecExtended(nil^).E));
  AssertEquals('Byte + Int64', 16, SizeOf(TRecInt64));
  AssertEquals('FPC $A+ (not Delphi)', 12, SizeOf(TRecDoubleAPlus));
end;

procedure TTestDelphiCompat.TestCardinalSubtraction;
var
  A, B: Cardinal;
  R: Int64;
begin
  { Delphi 7 evaluates Cardinal - Cardinal in 32 bits (4294967295 here); FPC widens it to Int64 (-1). A
    translation that depends on the wrap must cast: Cardinal(A - B). }
  A := 1;
  B := 2;
  R := A - B;
  AssertEquals('FPC widens', -1, R);
  R := Cardinal(A - B);
  AssertEquals('Delphi value via cast', 4294967295, R);
end;

{ the loop bound MaxLen - 1 of OSWRegExpr's StrLCopy (MaxLen: Cardinal) in 32 bits as Delphi 7: no pass for 0,
  and the input reaches the expression whole (TRegExpr copies it with StrLCopy) }
procedure TTestDelphiCompat.TestCardinalLoopBound;
var
  M: Cardinal;
  R: TRegExpr;
begin
  M := 0;
  AssertEquals('0 - 1 as the Delphi 7 loop bound', -1, Integer(M - 1));
  M := $80000001;
  AssertEquals('a bound past MaxInt is negative in Delphi 7', Integer($80000000), Integer(M - 1));
  R := TRegExpr.Create;
  try
    R.Expression := 'b+c';
    AssertFalse('empty input', R.Exec(''));
    AssertTrue('match', R.Exec('aabbbcd'));
    AssertEquals('match text', 'bbbc', R.Match[0]);
  finally
    R.Free;
  end;
end;

{ WM_WININICHANGE as the VCL's TApplication: the game's DecimalSeparator (',') gives way to the user's }
procedure TTestDelphiCompat.TestIniChangeReadsTheLocale;
var
  W: HWND;
  Buf: array[0..7] of AnsiChar;
  Expected: AnsiChar;
  Saved: Char;
begin
  GetLocaleInfoA(LOCALE_USER_DEFAULT, LOCALE_SDECIMAL, Buf, SizeOf(Buf));
  Expected := Buf[0];
  Saved := DefaultFormatSettings.DecimalSeparator;
  W := CreateWindowExA(0, 'STATIC', 'ini change test', 0, 0, 0, 10, 10, 0, 0, HInstance, nil);
  AssertTrue('window', W <> 0);
  try
    HookIniChange(W);
    DefaultFormatSettings.DecimalSeparator := '#';
    SendMessageA(W, WM_WININICHANGE, 0, LPARAM(PAnsiChar('intl')));
    AssertEquals('the user''s decimal separator', Expected, AnsiChar(DefaultFormatSettings.DecimalSeparator));
    UpdateFormatSettings := False;
    DefaultFormatSettings.DecimalSeparator := '#';
    SendMessageA(W, WM_WININICHANGE, 0, 0);
    AssertEquals('UpdateFormatSettings off: kept', '#', DefaultFormatSettings.DecimalSeparator);
  finally
    UpdateFormatSettings := True;
    UnhookIniChange;
    DestroyWindow(W);
    DefaultFormatSettings.DecimalSeparator := Saved;
  end;
end;

{ Format '%f', '%e', '%n' as Delphi 7 (FloatToText 0x40E5F8 / 0x40E5C1 from Format 0x40E297) }
procedure TTestDelphiCompat.TestFormatFixedAndExponent;
var
  DS, TS: Char;
  D: Double;
begin
  DS := DefaultFormatSettings.DecimalSeparator;
  TS := DefaultFormatSettings.ThousandSeparator;
  DefaultFormatSettings.DecimalSeparator := '.';
  DefaultFormatSettings.ThousandSeparator := ',';
  try
    AssertEquals('%f: 2 decimals', '3.14', D7Format('%f', [3.14159]));
    AssertEquals('%.4f', '0.1000', D7Format('%.4f', [0.1]));
    AssertEquals('%.1f rounds the 18 digits up', '0.1', D7Format('%.1f', [0.05]));
    D := 2.675;                                    { the Double is 2.67499.., the Extended literal 2.675 }
    AssertEquals('%.2f of the Double 2.675', '2.67', D7Format('%.2f', [D]));
    AssertEquals('%.2f of the Extended 2.675', '2.68', D7Format('%.2f', [2.675]));
    AssertEquals('a negative value that rounds to 0 has no sign', '0.00', D7Format('%.2f', [-0.001]));
    AssertEquals('negative', '-12.50', D7Format('%.2f', [-12.5]));
    AssertEquals('%.0f: no separator', '3', D7Format('%.0f', [2.5]));
    AssertEquals('small: zeros after the separator', '0.00012', D7Format('%.5f', [0.000123]));
    AssertEquals('more than 18 integer digits: general', '1E20', D7Format('%f', [1E20]));
    AssertEquals('%e: 15 digits, sign, 3 exponent digits', '1.23450000000000E+003', D7Format('%e', [1234.5]));
    AssertEquals('%.3e', '1.23E-005', D7Format('%.3e', [0.0000123]));
    AssertEquals('%e of 0', '0.00000000000000E+000', D7Format('%e', [0.0]));
    AssertEquals('%n: thousands', '1,234,567.89', D7Format('%n', [1234567.891]));
    AssertEquals('%g as D7FormatG', D7FormatG(0.1), D7Format('%g', [0.1]));
    AssertEquals('width, right', '    3.14|', D7Format('%8.2f|', [3.14159]));
    AssertEquals('width, left', '3.14    |', D7Format('%-8.2f|', [3.14159]));
    AssertEquals('other specifiers, %%', 'x=7 y=ab 50.0% 1F', D7Format('x=%d y=%s %.1f%% %x', [7, 'ab', 50.0, 31]));
    AssertEquals('index', 'b a 1.50', D7Format('%1:s %0:s %2:.2f', ['a', 'b', 1.5]));
    AssertEquals('the native strings', '1.0000; -2.5000; 0.0000',
      D7Format('%.4f; %.4f; %.4f', [1.0, -2.5, 0.0]));
  finally
    DefaultFormatSettings.DecimalSeparator := DS;
    DefaultFormatSettings.ThousandSeparator := TS;
  end;
end;

procedure TTestDelphiCompat.TestStringListDuplicateOrder;
var
  L: TStringList;
begin
  { Sorted + dupAccept, CaseSensitive False: Find stops at the first equal entry, so a new duplicate goes in
    front of the older ones, as in Delphi 7 (0x427828) }
  L := TStringList.Create;
  try
    L.CaseSensitive := False;
    L.Sorted := True;
    L.Duplicates := dupAccept;
    L.AddObject('b', TObject(1));
    L.AddObject('a', TObject(2));
    L.AddObject('B', TObject(3));
    L.AddObject('b', TObject(4));
    AssertEquals(4, L.Count);
    AssertEquals('a', L[0]);
    AssertEquals('newest duplicate first', 4, PtrInt(L.Objects[1]));
    AssertEquals(3, PtrInt(L.Objects[2]));
    AssertEquals(1, PtrInt(L.Objects[3]));
    AssertEquals('IndexOf: first equal', 1, L.IndexOf('B'));
  finally
    L.Free;
  end;
end;

{ D7SameText must give the Boolean of FPC's SameText for every input: all pairs of bytes, alone and inside a string }
procedure TTestDelphiCompat.TestSameTextAllBytes;
var
  I, J, Same: Integer;
  A, B: AnsiString;
begin
  Same := 0;
  for I := 0 to 255 do
    for J := 0 to 255 do
    begin
      A := AnsiChar(I);
      B := AnsiChar(J);
      if D7SameText(A, B) <> SameText(A, B) then
        Fail(Format('bytes %d and %d', [I, J]));
      if D7SameText(A, B) then
        Inc(Same);
      A := 'aZ' + AnsiChar(I) + #0'q';
      B := 'Az' + AnsiChar(J) + #0'Q';
      if D7SameText(A, B) <> SameText(A, B) then
        Fail(Format('bytes %d and %d in a string', [I, J]));
      A := AnsiChar(I) + 'x' + AnsiChar(J);
      B := AnsiChar(J) + 'X' + AnsiChar(I);
      if D7SameText(A, B) <> SameText(A, B) then
        Fail(Format('bytes %d and %d twice', [I, J]));
    end;
  { every byte is itself, and each of the 26 letters is also its other case }
  AssertEquals('pairs that are the same', 256 + 2 * 26, Same);
end;

procedure TTestDelphiCompat.TestSameTextStrings;
const
  Chars: array[0..11] of AnsiChar = ('a', 'A', 'z', 'Z', '@', '`', '[', '{', #0, #128, #224, #255);
var
  Seed: Cardinal;

  function Next(N: Integer): Integer;            { not Random: the game's generator stays as it is }
  begin
    Seed := Cardinal(Int64(Seed) * 1664525 + 1013904223);
    Result := (Seed shr 8) mod Cardinal(N);
  end;

  function Text(Len: Integer): AnsiString;
  var
    I: Integer;
  begin
    SetLength(Result, Len);
    for I := 1 to Len do
      Result[I] := Chars[Next(Length(Chars))];
  end;

  procedure Check(const A, B: AnsiString);
  begin
    if (D7SameText(A, B) <> SameText(A, B)) or (D7SameText(B, A) <> SameText(A, B)) then
      Fail('"' + A + '" and "' + B + '"');
  end;

var
  I, Same: Integer;
  A, B: AnsiString;
begin
  AssertTrue('two empty strings', D7SameText('', ''));
  AssertFalse('empty and one letter', D7SameText('', 'a'));
  AssertFalse('one letter and empty', D7SameText('a', ''));
  AssertFalse('the start of the other', D7SameText('name', 'names'));
  AssertFalse('the other way round', D7SameText('names', 'name'));
  AssertTrue('letters', D7SameText('GetPlayerName', 'getplayerNAME'));
  A := 'one string';
  B := A;
  AssertTrue('the same string', D7SameText(A, B));
  Seed := 1;
  Same := 0;
  for I := 1 to 300000 do
  begin
    A := Text(Next(4));
    B := Text(Next(4));
    Check(A, B);
    if D7SameText(A, B) then
      Inc(Same);
    Check(A, UpperCase(A));
    Check(A + 'b', LowerCase(A) + 'B');
  end;
  AssertTrue('some of them were the same', Same > 1000);
end;

initialization
  RegisterTest(TTestDelphiCompat);
end.
