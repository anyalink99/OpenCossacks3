unit TestStrToNumber;
{ Text -> number as Delphi 7 does it (compat/D7StrFloat): SysUtils.TextToFloat 0x40E95C behind StrToFloatDef /
  TryStrToFloat (script tokens, DS strings, editor fields) and System.@ValLong 0x403C80 behind StrToInt /
  StrToIntDef / TryStrToInt (parser structs, colour tables, scripts, network host ids).
  The expected 80-bit patterns were produced by the executable's own TextToFloat run in-process (2 million random
  strings, 0 differences to D7TextToFloat; @ValLong 0 differences). FPC's TryStrToFloat gives other last bits
  for long digit strings, accepts '1E4999' (INF) and rejects '1E'; FPC's Val for integers also skips tabs and
  reads '%' binary and '&' octal. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, D7StrFloat;

type
  TTestStrToNumber = class(TTestCase)
  private
    FSavedDS: Char;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestTextToFloatMatchesNative;
    procedure TestTextToFloatSyntax;
    procedure TestTryStrToFloatSingle;
    procedure TestStrToFloatDef;
    procedure TestValLong;
    procedure TestStrToIntFamily;
  end;

implementation

type
  TPin = record
    S: AnsiString;
    Ok: Boolean;
    X: AnsiString;   { 80-bit pattern, sign/exponent first }
  end;

const
  cPins: array[0..15] of TPin = (
    (S: '353967836685448308867.1579282955209120118575'; Ok: True; X: '40439982530081ED0743'),
    (S: '6327400265376.33798847850775567e4'; Ok: True; X: '4036E0CB5EC3B1D733E4'),
    (S: '7112903512846547477179'; Ok: True; X: '4047C0CBAECD93F74B70'),
    (S: ' 0747179712566777e-897 '; Ok: True; X: '348CC752173E7208B43F'),
    (S: '0.1'; Ok: True; X: '3FFBCCCCCCCCCCCCCCCD'),
    (S: '-1.5E-5'; Ok: True; X: 'BFEEFBA8826AA8EB4635'),
    (S: '123456789012345678901'; Ok: True; X: '4041D629D3F025E6CD86'),
    (S: '3.14159265358979323846'; Ok: True; X: '4000C90FDAA22168C234'),
    (S: '.'; Ok: True; X: '00000000000000000000'),
    (S: '-.'; Ok: True; X: '80000000000000000000'),
    (S: '1E'; Ok: True; X: '3FFF8000000000000000'),
    (S: '1e+'; Ok: True; X: '3FFF8000000000000000'),
    (S: ' 12 '; Ok: True; X: '4002C000000000000000'),
    (S: '1E4999'; Ok: False; X: '7FFF8000000000000000'),
    (S: '1E-4999'; Ok: True; X: '00000000000000000000'),
    (S: '2.5e-4950'; Ok: True; X: '00000000000000000007'));

function ExtHex(const E: Extended): AnsiString;
var
  P: PByte;
  I: Integer;
begin
  Result := '';
  P := @E;
  for I := 9 downto 0 do
    Result := Result + AnsiString(IntToHex(P[I], 2));
end;

procedure TTestStrToNumber.SetUp;
begin
  FSavedDS := DefaultFormatSettings.DecimalSeparator;
  DefaultFormatSettings.DecimalSeparator := '.';
end;

procedure TTestStrToNumber.TearDown;
begin
  DefaultFormatSettings.DecimalSeparator := FSavedDS;
end;

procedure TTestStrToNumber.TestTextToFloatMatchesNative;
var
  I: Integer;
  E: Extended;
  Ok: Boolean;
  CW: Word;
begin
  for I := 0 to High(cPins) do
  begin
    FillChar(E, SizeOf(E), 0);
    CW := Get8087CW;
    Ok := D7TextToFloat(PAnsiChar(cPins[I].S), E);
    AssertEquals('control word restored', CW, Get8087CW);
    AssertEquals(string(cPins[I].S) + ' ok', cPins[I].Ok, Ok);
    AssertEquals(string(cPins[I].S) + ' bits', string(cPins[I].X), string(ExtHex(E)));
  end;
end;

procedure TTestStrToNumber.TestTextToFloatSyntax;
var
  E: Extended;
  I: Integer;
const
  cBad: array[0..13] of AnsiString = ('', ' ', '+', '-', 'E5', #9'1', '1'#9, '1,5', '1 000', 'INF', 'NAN', '$10',
    '1E5000', '1.2.3');
begin
  for I := 0 to High(cBad) do
    AssertFalse(string(cBad[I]), D7TextToFloat(PAnsiChar(cBad[I] + #0), E));
  { the separator comes from the caller / DecimalSeparator only }
  AssertTrue(D7TextToFloat('1,5', E, ','));
  AssertTrue(E = 1.5);
  AssertFalse(D7TextToFloat('1.5', E, ','));
  DefaultFormatSettings.DecimalSeparator := ',';
  AssertTrue(D7TryStrToFloat('-2,25', E));
  AssertTrue(E = -2.25);
end;

procedure TTestStrToNumber.TestTryStrToFloatSingle;
var
  S: Single;
begin
  S := 7;
  AssertFalse(D7TryStrToFloat('abc', S));
  AssertTrue('unchanged on failure', S = 7);
  AssertTrue(D7TryStrToFloat('0.1', S));
  AssertEquals(Integer($3DCCCCCD), PInteger(@S)^);
end;

procedure TTestStrToNumber.TestStrToFloatDef;
begin
  AssertTrue(D7StrToFloatDef('', 0.9) = 0.9);
  AssertTrue(D7StrToFloatDef('1E4999', 3) = 3);
  AssertTrue(D7StrToFloatDef(' 2.5 ', 3) = 2.5);
  try
    D7StrToFloat('x');
    Fail('no exception');
  except
    on E: EConvertError do
      AssertEquals('''x'' is not a valid floating point value', E.Message);
  end;
end;

procedure TTestStrToNumber.TestValLong;
type
  TIntPin = record
    S: AnsiString;
    V, Code: Integer;
  end;
const
  { value and Code of the native @ValLong }
  cInt: array[0..21] of TIntPin = (
    (S: ''; V: 0; Code: 1), (S: ' '; V: 0; Code: 2), (S: '-'; V: 0; Code: 2), (S: '$'; V: 0; Code: 3),
    (S: '0x'; V: 0; Code: 4), (S: '0'; V: 0; Code: 0), (S: '-0'; V: 0; Code: 0), (S: ' 12 '; V: 12; Code: 4),
    (S: '00012'; V: 12; Code: 0), (S: '1 2'; V: 1; Code: 2), (S: '-2147483648'; V: -2147483647 - 1; Code: 0),
    (S: '2147483648'; V: -2147483647 - 1; Code: 11), (S: '-2147483649'; V: 2147483647; Code: 12),
    (S: '$FFFFFFFF'; V: -1; Code: 0), (S: '-$80000000'; V: -2147483647 - 1; Code: 0),
    (S: '$100000000'; V: 268435456; Code: 10), (S: '0x1F'; V: 31; Code: 0), (S: 'x1f'; V: 31; Code: 0),
    (S: #9'1'; V: 0; Code: 1), (S: '%101'; V: 0; Code: 1), (S: '&17'; V: 0; Code: 1), (S: '1E'; V: 1; Code: 2));
var
  I, V, Code: Integer;
begin
  for I := 0 to High(cInt) do
  begin
    V := D7ValLong(cInt[I].S, Code);
    AssertEquals(string(cInt[I].S) + ' value', cInt[I].V, V);
    AssertEquals(string(cInt[I].S) + ' code', cInt[I].Code, Code);
  end;
  { a #0 inside the string ends the number, as in the original's PChar scan }
  AssertEquals(12, D7ValLong('12'#0'x', Code));
  AssertEquals(0, Code);
end;

procedure TTestStrToNumber.TestStrToIntFamily;
var
  V: Integer;
begin
  AssertEquals(-1, D7StrToIntDef(#9'5', -1));
  AssertEquals(-1, D7StrToIntDef('%11', -1));
  AssertEquals(255, D7StrToIntDef('$ff', -1));
  AssertFalse(D7TryStrToInt('123x', V));
  AssertEquals('partial value stored', 123, V);
  AssertTrue(D7TryStrToInt('-$10', V));
  AssertEquals(-16, V);
  AssertEquals(42, D7StrToInt(' 42'));
  try
    D7StrToInt('4 2');
    Fail('no exception');
  except
    on E: EConvertError do
      AssertEquals('''4 2'' is not a valid integer value', E.Message);
  end;
end;

initialization
  RegisterTest(TTestStrToNumber);

end.
