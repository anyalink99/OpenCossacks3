unit TestZLib;
{ The archive compression (ZLib, D7ZDeflate, D7ZInflate) against zlib 1.0.4 of the original game. Every expected
  length, CRC-32, byte string and result code was produced by the original's own machine code (deflate 0x4984AC and
  inflate 0x499AC0, called in the mapped image of the exe); FPC's paszlib gives other bytes for the long inputs and
  other counts for the cut off stream. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, ZLib, OSWZipFile;

type
  TTestZLib = class(TTestCase)
  published
    procedure TestSmallStreams;
    procedure TestWrittenBytes;
    procedure TestWrittenInParts;
    procedure TestReadBack;
    procedure TestCutOffStream;
    procedure TestDamagedStream;
    procedure TestBytesAfterTheStream;
    procedure TestSeek;
    procedure TestInvalidOperations;
    procedure TestArchiveEntry;
    procedure TestDamagedArchiveEntry;
  end;

implementation

const
  cText = 'the quick brown fox and the quick brown dog';
  cTextPacked = '789C2BC94855282CCD4CCE56482ACA2FCF5348CBAF5048CC4B512841134FC94F07005BC00FC7';

type
  TExpected = record
    K, Size, L, Len: Integer;
    Crc: LongWord;
  end;

const
  { K = the kind of TestData, L = the compression level }
  cExpected: array[0..59] of TExpected = (
    (K: 0; Size: 300; L: 0; Len: 311; Crc: $C6FDF1A3),
    (K: 0; Size: 200000; L: 0; Len: 200036; Crc: $50974D46),
    (K: 0; Size: 300; L: 1; Len: 14; Crc: $4F2BDFD0),
    (K: 0; Size: 200000; L: 1; Len: 896; Crc: $571519E4),
    (K: 0; Size: 1; L: 2; Len: 9; Crc: $19C6D804),
    (K: 0; Size: 300; L: 2; Len: 13; Crc: $4A09CE56),
    (K: 0; Size: 32506; L: 2; Len: 53; Crc: $524A138B),
    (K: 0; Size: 65536; L: 2; Len: 84; Crc: $B2D1011C),
    (K: 0; Size: 131072; L: 2; Len: 149; Crc: $2DC1030B),
    (K: 0; Size: 200000; L: 2; Len: 217; Crc: $26D5DBA9),
    (K: 0; Size: 300; L: 3; Len: 13; Crc: $9557DC46),
    (K: 0; Size: 200000; L: 3; Len: 217; Crc: $595FFA02),
    (K: 1; Size: 300; L: 0; Len: 311; Crc: $227E3F6D),
    (K: 1; Size: 200000; L: 0; Len: 200036; Crc: $B3F44CD6),
    (K: 1; Size: 300; L: 1; Len: 311; Crc: $55E7C841),
    (K: 1; Size: 200000; L: 1; Len: 200071; Crc: $36E4812C),
    (K: 1; Size: 1; L: 2; Len: 9; Crc: $FAF8A037),
    (K: 1; Size: 300; L: 2; Len: 311; Crc: $71428665),
    (K: 1; Size: 32506; L: 2; Len: 32522; Crc: $7DB9F0AC),
    (K: 1; Size: 65536; L: 2; Len: 65562; Crc: $EC95D8EC),
    (K: 1; Size: 131072; L: 2; Len: 131118; Crc: $30BDF519),
    (K: 1; Size: 200000; L: 2; Len: 200071; Crc: $CF2CF0D4),
    (K: 1; Size: 300; L: 3; Len: 311; Crc: $227E3F6D),
    (K: 1; Size: 200000; L: 3; Len: 200071; Crc: $3DF6C5E1),
    (K: 2; Size: 300; L: 0; Len: 311; Crc: $8C9BDA67),
    (K: 2; Size: 200000; L: 0; Len: 200036; Crc: $BE8782D2),
    (K: 2; Size: 300; L: 1; Len: 128; Crc: $A13F05C3),
    (K: 2; Size: 200000; L: 1; Len: 66516; Crc: $D863BFD4),
    (K: 2; Size: 1; L: 2; Len: 9; Crc: $B93E0D7D),
    (K: 2; Size: 300; L: 2; Len: 124; Crc: $27370730),
    (K: 2; Size: 32506; L: 2; Len: 9880; Crc: $B745032F),
    (K: 2; Size: 65536; L: 2; Len: 19552; Crc: $52279884),
    (K: 2; Size: 131072; L: 2; Len: 38762; Crc: $365DB9D5),
    (K: 2; Size: 200000; L: 2; Len: 58958; Crc: $C6DA8B83),
    (K: 2; Size: 300; L: 3; Len: 124; Crc: $EBC94787),
    (K: 2; Size: 200000; L: 3; Len: 58331; Crc: $BD83C1E3),
    (K: 3; Size: 300; L: 0; Len: 311; Crc: $14460032),
    (K: 3; Size: 200000; L: 0; Len: 200036; Crc: $D5D706F6),
    (K: 3; Size: 300; L: 1; Len: 121; Crc: $A96A7AFF),
    (K: 3; Size: 200000; L: 1; Len: 36533; Crc: $DFF6263F),
    (K: 3; Size: 1; L: 2; Len: 9; Crc: $A130E8E3),
    (K: 3; Size: 300; L: 2; Len: 115; Crc: $BA5140EC),
    (K: 3; Size: 32506; L: 2; Len: 4236; Crc: $2524143B),
    (K: 3; Size: 65536; L: 2; Len: 8123; Crc: $FB06A7B6),
    (K: 3; Size: 131072; L: 2; Len: 16043; Crc: $EB1D5CDC),
    (K: 3; Size: 200000; L: 2; Len: 24485; Crc: $B50AEA4C),
    (K: 3; Size: 300; L: 3; Len: 115; Crc: $3E7B090E),
    (K: 3; Size: 200000; L: 3; Len: 22493; Crc: $D2C0174E),
    (K: 4; Size: 300; L: 0; Len: 311; Crc: $C6FDF1A3),
    (K: 4; Size: 200000; L: 0; Len: 200036; Crc: $CB3E0FD0),
    (K: 4; Size: 300; L: 1; Len: 14; Crc: $4F2BDFD0),
    (K: 4; Size: 200000; L: 1; Len: 83177; Crc: $AAE6DE0E),
    (K: 4; Size: 1; L: 2; Len: 9; Crc: $19C6D804),
    (K: 4; Size: 300; L: 2; Len: 13; Crc: $4A09CE56),
    (K: 4; Size: 32506; L: 2; Len: 12921; Crc: $F50C0FA8),
    (K: 4; Size: 65536; L: 2; Len: 25892; Crc: $51BAFF0D),
    (K: 4; Size: 131072; L: 2; Len: 51735; Crc: $ACE373CF),
    (K: 4; Size: 200000; L: 2; Len: 77615; Crc: $53CB9CA5),
    (K: 4; Size: 300; L: 3; Len: 13; Crc: $9557DC46),
    (K: 4; Size: 200000; L: 3; Len: 77313; Crc: $0417EADF));

{ kinds: 0 zeros, 1 random bytes, 2 four symbols, 3 words, 4 all of them in turn }
function TestData(Kind, Size: Integer): AnsiString;
const
  Words: array[0..7] of AnsiString = ('section.begin', 'Name = ', 'position', '0.25', 'unit', #13#10, '   ', '12345');
var
  Seed: LongWord;
  I, K, M: Integer;
  S: AnsiString;

  function Next: LongWord;
  begin
    Seed := Seed * 1664525 + 1013904223;
    Result := Seed shr 16;
  end;

begin
  Seed := LongWord(Size) + LongWord(Kind);
  SetLength(Result, Size);
  I := 0;
  while I < Size do
  begin
    M := Kind;
    if Kind = 4 then
      M := (I shr 13) and 3;
    case M of
      0: S := #0;
      1: S := AnsiChar(Next);
      2: S := AnsiChar(Next and 3);
    else
      S := Words[Next and 7];
    end;
    for K := 1 to Length(S) do
      if I < Size then
      begin
        Inc(I);
        Result[I] := S[K];
      end;
  end;
end;

function Deflated(const S: AnsiString; Level: TCompressionLevel; Part: Integer): AnsiString;
var
  Dest: TStringStream;
  Z: TCompressionStream;
  P, N: Integer;
begin
  Dest := TStringStream.Create('');
  try
    Z := TCompressionStream.Create(Level, Dest);
    try
      P := 0;
      while P < Length(S) do
      begin
        N := Length(S) - P;
        if N > Part then
          N := Part;
        Z.Write(S[P + 1], N);
        Inc(P, N);
      end;
    finally
      Z.Free;
    end;
    Result := Dest.DataString;
  finally
    Dest.Free;
  end;
end;

{ at most Count bytes }
function Unpacked(const S: AnsiString; Count: Integer): AnsiString;
var
  Source: TStringStream;
  Z: TDecompressionStream;
begin
  Source := TStringStream.Create(S);
  try
    Z := TDecompressionStream.Create(Source);
    try
      SetLength(Result, Count);
      SetLength(Result, Z.Read(PAnsiChar(Result)^, Count));
    finally
      Z.Free;
    end;
  finally
    Source.Free;
  end;
end;

{ the count of bytes read, -3 for ECompressionError }
function ReadCode(const S: AnsiString; Count: Integer): Integer;
begin
  try
    Result := Length(Unpacked(S, Count));
  except
    on E: ECompressionError do
      Result := -3;
  end;
end;

function Hex(const S: AnsiString): string;
var
  I: Integer;
begin
  Result := '';
  for I := 1 to Length(S) do
    Result := Result + IntToHex(Ord(S[I]), 2);
end;

procedure TTestZLib.TestSmallStreams;
begin
  AssertEquals('empty', '789C030000000001', Hex(Deflated('', clDefault, MaxInt)));
  AssertEquals('one byte', '789C4B040000620062', Hex(Deflated('a', clDefault, MaxInt)));
  AssertEquals('text', cTextPacked, Hex(Deflated(cText, clDefault, MaxInt)));
end;

procedure TTestZLib.TestWrittenBytes;
var
  I: Integer;
  S: AnsiString;
  Name: string;
begin
  for I := 0 to High(cExpected) do
    with cExpected[I] do
    begin
      Name := Format('kind %d size %d level %d', [K, Size, L]);
      S := Deflated(TestData(K, Size), TCompressionLevel(L), MaxInt);
      AssertEquals(Name + ': length', Len, Length(S));
      AssertEquals(Name + ': CRC', IntToHex(Crc, 8), IntToHex(Sub_004A1390(S), 8));
    end;
end;

{ the original writes the same stream for 1000 and 4096 bytes at a time }
procedure TTestZLib.TestWrittenInParts;
var
  S, P: AnsiString;
begin
  S := TestData(4, 200000);
  P := Deflated(S, clDefault, 1000);
  AssertEquals('1000: length', 77615, Length(P));
  AssertEquals('1000: CRC', '53CB9CA5', IntToHex(Sub_004A1390(P), 8));
  P := Deflated(S, clDefault, 4096);
  AssertEquals('4096: length', 77615, Length(P));
  AssertEquals('4096: CRC', '53CB9CA5', IntToHex(Sub_004A1390(P), 8));
end;

procedure TTestZLib.TestReadBack;
var
  K, L: Integer;
  S: AnsiString;
begin
  for K := 0 to 4 do
    for L := 0 to 3 do
    begin
      S := TestData(K, 200000);
      AssertTrue(Format('kind %d level %d', [K, L]),
        Unpacked(Deflated(S, TCompressionLevel(L), MaxInt), Length(S)) = S);
    end;
end;

function TextPacked: AnsiString;
var
  I: Integer;
begin
  Result := '';
  for I := 0 to Length(cTextPacked) div 2 - 1 do
    Result := Result + AnsiChar(StrToInt('$' + Copy(cTextPacked, I * 2 + 1, 2)));
end;

{ input that ends too early is no error: the bytes that can be decoded come back }
procedure TTestZLib.TestCutOffStream;
const
  Counts: array[2..38] of Integer = (0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
    21, 22, 23, 24, 25, 25, 40, 41, 42, 43, 43, 43, 43, 43, 43);
var
  I: Integer;
  S: AnsiString;
begin
  for I := 2 to 38 do
  begin
    S := Unpacked(Copy(TextPacked, 1, I), Length(cText));
    AssertEquals(Format('%d bytes', [I]), Counts[I], Length(S));
    AssertEquals(Format('%d bytes: text', [I]), Copy(cText, 1, Counts[I]), S);
  end;
end;

{ one byte of the stream inverted: an error everywhere but in byte 33, where the text gets longer }
procedure TTestZLib.TestDamagedStream;
var
  I: Integer;
  S: AnsiString;
begin
  for I := 3 to 38 do
  begin
    S := TextPacked;
    S[I] := AnsiChar(Ord(S[I]) xor $FF);
    if I = 33 then
    begin
      AssertEquals('byte 33', 43, ReadCode(S, 43));
      AssertEquals('byte 33, more wanted', 44, ReadCode(S, 44));
    end
    else
      AssertEquals(Format('byte %d', [I]), -3, ReadCode(S, 43));
  end;
end;

{ the original never returns from this Read (PORT comment of ZLib) }
procedure TTestZLib.TestBytesAfterTheStream;
begin
  AssertEquals(cText, Unpacked(TextPacked + 'more', 100));
end;

procedure TTestZLib.TestSeek;
var
  Source: TStringStream;
  Z: TDecompressionStream;
  S, D: AnsiString;
begin
  D := TestData(3, 20000);
  Source := TStringStream.Create(Deflated(D, clDefault, MaxInt));
  Z := TDecompressionStream.Create(Source);
  try
    AssertEquals('forward', 9000, Z.Seek(9000, soFromBeginning));
    SetLength(S, 100);
    AssertEquals(100, Z.Read(S[1], 100));
    AssertEquals('bytes at 9000', Hex(Copy(D, 9001, 100)), Hex(S));
    AssertEquals('position', 9100, Z.Position);
    AssertEquals('start', 0, Z.Seek(0, soFromBeginning));
    AssertEquals(100, Z.Read(S[1], 100));
    AssertEquals('bytes at 0', Hex(Copy(D, 1, 100)), Hex(S));
    try
      Z.Seek(50, soFromBeginning);
      Fail('back');
    except
      on E: EDecompressionError do
        AssertEquals('Invalid stream operation', E.Message);
    end;
  finally
    Z.Free;
    Source.Free;
  end;
end;

procedure TTestZLib.TestInvalidOperations;
var
  Dest: TStringStream;
  Z: TCompressionStream;
  B: Byte;
begin
  Dest := TStringStream.Create('');
  Z := TCompressionStream.Create(clDefault, Dest);
  try
    B := 1;
    Z.Write(B, 1);
    AssertEquals(1, Z.Seek(0, soFromCurrent));
    try
      Z.Read(B, 1);
      Fail('read');
    except
      on E: ECompressionError do
        AssertEquals('Invalid stream operation', E.Message);
    end;
  finally
    Z.Free;
    Dest.Free;
  end;
end;

procedure TTestZLib.TestArchiveEntry;
var
  Z, R: TZipFile;
  M: TMemoryStream;
  S: AnsiString;
begin
  S := TestData(4, 200000);
  M := TMemoryStream.Create;
  Z := TZipFile.Create;
  R := TZipFile.Create;
  try
    Z.Sub_004A1174('map', 0);
    Z.Sub_004A0F60(0, PAnsiChar(S), Length(S));
    { the stream without its header and check value }
    AssertEquals('packed size', 77615 - 6, Length(Z.Files[0].CompressedData));
    AssertTrue('packed bytes', Z.Files[0].CompressedData = Copy(Deflated(S, clDefault, MaxInt), 3, 77615 - 6));
    Z.Sub_004A0844(M);
    M.Position := 0;
    R.Sub_004A0A78(M);
    AssertEquals('entries', 1, R.Sub_004A1330);
    AssertTrue('read back', R.Sub_004A0D74(0) = S);
  finally
    R.Free;
    Z.Free;
    M.Free;
  end;
end;

{ the exception classes of GetUncompressed: cut off data fails at the CRC check, damaged data in the stream }
procedure TTestZLib.TestDamagedArchiveEntry;
var
  Z: TZipFile;
  S, P: AnsiString;

  function Outcome: string;
  begin
    try
      if Z.Sub_004A0D74(0) = S then
        Result := 'data'
      else
        Result := 'other data';
    except
      on E: Exception do
        Result := E.ClassName;
    end;
  end;

begin
  S := cText;
  Z := TZipFile.Create;
  try
    Z.Sub_004A1174('map', 0);
    Z.Sub_004A0F60(0, PAnsiChar(S), Length(S));
    P := Z.Files[0].CompressedData;
    AssertEquals('whole', 'data', Outcome);
    Z.Files[0].CompressedData := Copy(P, 1, 31);
    AssertEquals('only the end of the block is missing', 'data', Outcome);
    Z.Files[0].CompressedData := Copy(P, 1, 20);
    AssertEquals('cut off', 'EZipFileCRCError', Outcome);
    Z.Files[0].CompressedData := #$FF + P;
    AssertEquals('damaged', 'ECompressionError', Outcome);
  finally
    Z.Free;
  end;
end;

initialization
  RegisterTest(TTestZLib);
end.
