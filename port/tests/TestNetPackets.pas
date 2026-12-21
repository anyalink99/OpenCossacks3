unit TestNetPackets;
{ Bytes the port puts on the wire and into replays/saves, compared with the layout the original writes.
  - Float to text: parser struct values (sent whole in the lobby/game packets $1BB / $32 of XLan, stored in saves
    and replays) are made with Delphi 7 FloatToStr (0x40EA70, from TOSWParserStruct 0x89580C and the
    dot-separator wrapper 0x89A60C). The expected strings were produced by the executable's own FloatToText
    0x40E45C (3 million random values, 0 differences to D7FloatToStr); FPC's FloatToStr differs ('0.000015' for
    1.5E-5, last-digit rounding, and its Single overload prints 9 digits only).
  - TXPackage (XRecordPackage 0x5B3D08..): 14-byte packed header, little-endian payload, Word-packed floats,
    LSB-first bit fields.
  - TOSWParserStruct binary form 0x8982D4: LongInt length + name, LongInt length + value, LongInt child count. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, D7FloatStr, OSWVectorTypes, OSWSerializer, OSWUtils, XRecordPackage;

type
  TTestNetPackets = class(TTestCase)
  private
    FSavedCW: Word;
    FSavedDS: Char;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestD7FloatToStrMatchesNative;
    procedure TestSingleIsWidenedToExtended;
    procedure TestParserStructRealValue;
    procedure TestFloatToStrDot;
    procedure TestParserStructBinaryLayout;
    procedure TestPackageHeaderLayout;
    procedure TestPackagePayloadBytes;
    procedure TestPackageBitsAndPackedFloat;
  end;

implementation

type
  TPin = record
    Bits: string;      { 80-bit Extended, most significant byte first }
    Text: AnsiString;  { the executable's FloatToText ffGeneral 15 0 }
  end;

const
  cPins: array[0..31] of TPin = (
    (Bits: '3FFBCCCCCD0000000000'; Text: '0.100000001490116'),        { Single 0.1 }
    (Bits: 'BFFD99999A0000000000'; Text: '-0.300000011920929'),
    (Bits: '3FEEA7C5AC0000000000'; Text: '9.99999974737875E-6'),
    (Bits: '3FFEAAAAAB0000000000'; Text: '0.666666686534882'),
    (Bits: '400FF1205A0000000000'; Text: '123456.703125'),
    (Bits: '4000C90FD00000000000'; Text: '3.1415901184082'),
    (Bits: '3FFFC000000000000000'; Text: '1.5'),
    (Bits: '4005C880000000000000'; Text: '100.25'),
    (Bits: 'C00B8000000000000000'; Text: '-4096'),
    (Bits: '00000000000000000000'; Text: '0'),
    (Bits: '80000000000000000000'; Text: '0'),
    (Bits: '3FEEFBA8826AA8EB4635'; Text: '1.5E-5'),                   { FPC: 0.000015 }
    (Bits: '3FF1D1B68DE882D82E77'; Text: '9.9999E-5'),                { FPC: 0.000099999 }
    (Bits: '3FF1D1B71758E219652C'; Text: '0.0001'),
    (Bits: '3FF281725B672EE3425A'; Text: '0.00012345'),
    (Bits: '4030E35FA931A0000000'; Text: '1E15'),
    (Bits: '40348E1BC9BF04000000'; Text: '1E16'),
    (Bits: '40318C5AA79157580000'; Text: '1.23456789012346E15'),
    (Bits: '402DE0910C1BBEF20000'; Text: '123456789012345'),
    (Bits: '4030E35FA9319FFFE000'; Text: '1E15'),
    (Bits: '3FFDAAAAAAAAAAAAAAAB'; Text: '0.333333333333333'),
    (Bits: 'BFFEAAAAAAAAAAAAAAAB'; Text: '-0.666666666666667'),
    (Bits: '414B924D692CA61BE758'; Text: '1E100'),
    (Bits: 'BC1AD64D3D9DB981787D'; Text: '-1.25E-300'),
    (Bits: '7FFF8000000000000000'; Text: 'INF'),
    (Bits: 'FFFF8000000000000000'; Text: '-INF'),
    (Bits: 'FFFFC000000000000000'; Text: 'NAN'),
    (Bits: '4013FC6BE88D63E9B45C'; Text: '2067837.06903823'),           { FPC: ...822 }
    (Bits: 'C009CF4005A2AE4A936A'; Text: '-1658.00068792383'),          { FPC: ...382 }
    (Bits: 'C015960110EAE35E5EA7'; Text: '-4915336.45876594'),          { FPC: ...593 }
    (Bits: '4025A161F620F7C8F5C0'; Text: '346566627451.893'),           { FPC: ...892 }
    (Bits: 'C00098AB57EB9E3769EF'; Text: '-2.38545797357153'));         { FPC: ...152 }

function ExtFromBits(const S: string): Extended;
var
  B: array[0..9] of Byte absolute Result;
  I: Integer;
begin
  for I := 0 to 9 do
    B[9 - I] := StrToInt('$' + Copy(S, I * 2 + 1, 2));
end;

function HexOf(const Data; Count: Integer): string;
var
  I: Integer;
begin
  Result := '';
  for I := 0 to Count - 1 do
    Result := Result + IntToHex(PByte(PtrUInt(@Data) + PtrUInt(I))^, 2);
end;

procedure TTestNetPackets.SetUp;
begin
  FSavedCW := Get8087CW;
  Set8087CW($133F);                       { the game's control word: 64-bit precision, all exceptions masked }
  FSavedDS := DefaultFormatSettings.DecimalSeparator;
  DefaultFormatSettings.DecimalSeparator := '.';
end;

procedure TTestNetPackets.TearDown;
begin
  DefaultFormatSettings.DecimalSeparator := FSavedDS;
  Set8087CW(FSavedCW);
end;

procedure TTestNetPackets.TestD7FloatToStrMatchesNative;
var
  I: Integer;
begin
  for I := 0 to High(cPins) do
    AssertEquals(cPins[I].Bits, cPins[I].Text, D7FloatToStr(ExtFromBits(cPins[I].Bits)));
end;

procedure TTestNetPackets.TestSingleIsWidenedToExtended;
var
  S: Single;
begin
  S := 0.1;
  AssertEquals('Delphi 7 widens the Single', '0.100000001490116', D7FloatToStr(S));
  { documents why the port does not call FPC's FloatToStr(Single) }
  AssertEquals('FPC Single overload', '0.1000000015', FloatToStr(S));
  AssertEquals('FPC fixed below 1E-4', '0.000015', FloatToStr(Extended(1.5E-5)));
end;

procedure TTestNetPackets.TestParserStructRealValue;
var
  N: TOSWParserStruct;
begin
  N := TOSWParserStruct.Create(nil);
  try
    N.Sub_0089580C(0.1);
    AssertEquals('0.100000001490116', N.FValue);
    N.Sub_0089580C(-4096);
    AssertEquals('-4096', N.FValue);
    N.Sub_0089580C(2.5E-5);
    AssertEquals('2.49999993684469E-5', N.FValue);
  finally
    N.Free;
  end;
end;

procedure TTestNetPackets.TestFloatToStrDot;
begin
  DefaultFormatSettings.DecimalSeparator := ',';
  AssertEquals('1.5', Sub_0089A60C(1.5));
  AssertEquals('1.5E-5', Sub_0089A60C(ExtFromBits('3FEEFBA8826AA8EB4635')));
end;

procedure TTestNetPackets.TestParserStructBinaryLayout;
var
  Root, Child: TOSWParserStruct;
  M: TMemoryStream;
begin
  Root := TOSWParserStruct.Create(nil);
  M := TMemoryStream.Create;
  try
    Root.FName := 'ab';
    Root.FValue := 'x';
    Child := TOSWParserStruct.Create(Root);
    Child.FName := 'c';
    Child.Sub_0089580C(1.5);
    Root.Sub_008982D4(M);
    AssertEquals(
      '02000000' + '6162' + '01000000' + '78' + '01000000' +
      '01000000' + '63' + '03000000' + '312E35' + '00000000',
      HexOf(M.Memory^, M.Size));
  finally
    M.Free;
    Root.Free;
  end;
end;

procedure TTestNetPackets.TestPackageHeaderLayout;
begin
  AssertEquals('header size', 14, SizeOf(TXPackageHeader));
  AssertEquals('Kind', 4, PtrUInt(@PXPackageHeader(nil)^.Kind));
  AssertEquals('RouteA', 6, PtrUInt(@PXPackageHeader(nil)^.RouteA));
  AssertEquals('RouteB', 10, PtrUInt(@PXPackageHeader(nil)^.RouteB));
end;

procedure TTestNetPackets.TestPackagePayloadBytes;
var
  P: TXPackageWriter;
begin
  P := TXPackageWriter.Create;
  try
    P.Sub_005B4544($1BB);
    P.Sub_005B3E08($11223344);
    P.Sub_005B4774(-2);                  { Integer }
    P.Sub_005B4788($00ABCDEF);           { 24 bits }
    P.Sub_005B479C(-3);                  { SmallInt }
    P.Sub_005B47F4('hi');                { Byte length }
    P.Sub_005B47B0('z');                 { Word length }
    P.Sub_005B4760(True);
    P.Sub_005B468C(1.0);                 { Single }
    AssertEquals(
      '14000000' + 'BB01' + '44332211' + '00000000' +
      'FEFFFFFF' + 'EFCDAB' + 'FDFF' + '026869' + '01007A' + '01' + '0000803F',
      HexOf(P.FBuffer[0], P.FPosition));
    AssertTrue('complete', P.Sub_005B3E48);
    { read back }
    P.FReadPosition := 0;
    AssertEquals(-2, P.Sub_005B415C);
    AssertEquals($ABCDEF, P.Sub_005B4170);
    AssertEquals(-3, P.Sub_005B4180);
    AssertEquals('hi', P.Sub_005B419C);
    AssertEquals('z', P.Sub_005B4194);
  finally
    P.Free;
  end;
end;

procedure TTestNetPackets.TestPackageBitsAndPackedFloat;
var
  P: TXPackageWriter;
  V: TAffineVector;
begin
  P := TXPackageWriter.Create;
  try
    P.Sub_005B4544(7);
    P.Sub_005B4568;
    P.Sub_005B4874(True);
    P.Sub_005B4874(False);
    P.Sub_005B4874(True);
    P.Sub_005B4574;                      { 3 bits -> one byte, LSB first }
    P.Sub_005B46E0(0.5, 0, 1);           { 32767.5 rounds to even: $8000 }
    P.Sub_005B46E0(2, 0, 1);             { clamped to 1: $FFFF }
    P.Sub_005B46E0(-1, 0, 1);            { clamped to 0 }
    V[0] := -10; V[1] := 0; V[2] := 10;
    P.Sub_005B46AC(V, -10, 10);          { 3 Words through 0x4A862C }
    AssertEquals('05' + '0080' + 'FFFF' + '0000',
      Copy(HexOf(P.FBuffer[14], P.FPosition - 14), 1, 14));
    AssertEquals('payload size', 1 + 6 + 6, P.Sub_005B3E30);
  finally
    P.Free;
  end;
end;

initialization
  RegisterTest(TTestNetPackets);

end.
