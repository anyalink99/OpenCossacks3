unit XHash;
{$I oc3.inc}
{$Q-}{$R-}

{ MD4 / MD5 message digests of the game (unit XHash). Ported from this repository's decomp/ recovery and checked
  against the game binary: VMT order (HashValue, MDCoder, func_f, func_g, func_h, func_i), padding of HashValue
  (including the original's loop test LSize - Position), upper-case hex output. Results are bit-identical to the
  original (state machine checksums, network). }

interface

uses Classes;

type
  T4x4LongWordRecord = array[0..3] of LongWord;
  T16x4LongWordRecord = array[0..15] of LongWord;
  T4x4x4LongWordRecord = array[0..3] of T4x4LongWordRecord;

  TXReadMemoryStream = class(TCustomMemoryStream)
  public
    procedure Sub_006BCEC4(APtr: Pointer; ASize: PtrInt);
    function Write(const Buffer; Count: Longint): Longint; override;
  end;

  TXHash = class(TObject);

  TXHash128 = class(TXHash)
  public
    function HashValue(AStream: TStream): T4x4LongWordRecord; virtual; abstract;
    class procedure Sub_006BCEE0(const D: T4x4LongWordRecord; var S: AnsiString);
  end;

  TXHashMessageDigest = class(TXHash128);

  TXHashMessageDigest4 = class(TXHashMessageDigest)
  private
    FBuffer: T4x4LongWordRecord;                 { 04 }
    FCBuffer: T16x4LongWordRecord;               { 14 }
  protected
    procedure MDCoder; virtual;
    function func_f(x, y, z: LongWord): LongWord; virtual;
    function func_g(x, y, z: LongWord): LongWord; virtual;
    function func_h(x, y, z: LongWord): LongWord; virtual;
  public
    function HashValue(AStream: TStream): T4x4LongWordRecord; override;
  end;

  TXHashMessageDigest5 = class(TXHashMessageDigest4)
  protected
    procedure MDCoder; override;
    function func_g(x, y, z: LongWord): LongWord; override;
    function func_i(x, y, z: LongWord): LongWord; virtual;
  end;

function Sub_006BCEBC(Value: LongWord; Count: Byte): LongWord;
procedure Sub_006BE3A8(AStream: TStream; var S: AnsiString);
function Sub_006BE410(APtr: Pointer; N: Integer): AnsiString; overload;
function Sub_006BE410(A: PtrInt; N: Integer): AnsiString; overload;
function Sub_006BE484(const S: AnsiString): AnsiString;

implementation

const
  { 0x8FA3B4 }
  HexDigits: array[0..15] of AnsiChar = '0123456789ABCDEF';
  { 0x8FA3C4 }
  MD4_INIT_VALUES: T4x4LongWordRecord = ($67452301, $EFCDAB89, $98BADCFE, $10325476);
  MD5_SINE: array[1..64] of LongWord = (
    $d76aa478, $e8c7b756, $242070db, $c1bdceee, $f57c0faf, $4787c62a,
    $a8304613, $fd469501, $698098d8, $8b44f7af, $ffff5bb1, $895cd7be,
    $6b901122, $fd987193, $a679438e, $49b40821,
    $f61e2562, $c040b340, $265e5a51, $e9b6c7aa, $d62f105d, $02441453,
    $d8a1e681, $e7d3fbc8, $21e1cde6, $c33707d6, $f4d50d87, $455a14ed,
    $a9e3e905, $fcefa3f8, $676f02d9, $8d2a4c8a,
    $fffa3942, $8771f681, $6d9d6122, $fde5380c, $a4beea44, $4bdecfa9,
    $f6bb4b60, $bebfbc70, $289b7ec6, $eaa127fa, $d4ef3085, $04881d05,
    $d9d4d039, $e6db99e5, $1fa27cf8, $c4ac5665,
    $f4292244, $432aff97, $ab9423a7, $fc93a039, $655b59c3, $8f0ccc92,
    $ffeff47d, $85845dd1, $6fa87e4f, $fe2ce6e0, $a3014314, $4e0811a1,
    $f7537e82, $bd3af235, $2ad7d2bb, $eb86d391);

{ 0x6BCEBC: ROL (asm in the original) }
function Sub_006BCEBC(Value: LongWord; Count: Byte): LongWord;
begin
  Count := Count and 31;
  if Count = 0 then
    Result := Value
  else
    Result := (Value shl Count) or (Value shr (32 - Count));
end;

{ TXReadMemoryStream }

{ 0x6BCEC4 }
procedure TXReadMemoryStream.Sub_006BCEC4(APtr: Pointer; ASize: PtrInt);
begin
  SetPointer(APtr, ASize);
  Seek(0, soFromBeginning);
end;

{ 0x6BCEDC }
function TXReadMemoryStream.Write(const Buffer; Count: Longint): Longint;
begin
  Result := 0;
end;

{ TXHash128 }

{ 0x6BCEE0 }
class procedure TXHash128.Sub_006BCEE0(const D: T4x4LongWordRecord; var S: AnsiString);
var
  I: Integer;
  P: PByte;
begin
  SetString(S, nil, 32);
  P := @D;
  for I := 0 to 15 do
  begin
    UniqueString(S);
    S[I * 2 + 1] := HexDigits[P[I] shr 4];
    UniqueString(S);
    S[I * 2 + 2] := HexDigits[P[I] and $F];
  end;
end;

{ TXHashMessageDigest4 }

{ 0x6BCFA4 (nested DoAdd4 0x6BCF3C: 64-bit sums masked to 32 bits) }
procedure TXHashMessageDigest4.MDCoder;
var
  A, B, C, D, i: LongWord;
  buff: T4x4x4LongWordRecord;

  function DoAdd4(const AOne, ATwo, AThree, AFour: LongWord): LongWord;
  begin
    Result := AOne + ATwo + AThree + AFour;
  end;

begin
  A := FBuffer[0];
  B := FBuffer[1];
  C := FBuffer[2];
  D := FBuffer[3];
  System.Move(FCBuffer[0], buff[0], SizeOf(buff));
  for i := 0 to 3 do
  begin
    A := Sub_006BCEBC(DoAdd4(func_f(B, C, D), A, buff[i, 0], 0), 3);
    D := Sub_006BCEBC(DoAdd4(func_f(A, B, C), D, buff[i, 1], 0), 7);
    C := Sub_006BCEBC(DoAdd4(func_f(D, A, B), C, buff[i, 2], 0), 11);
    B := Sub_006BCEBC(DoAdd4(func_f(C, D, A), B, buff[i, 3], 0), 19);
  end;
  for i := 0 to 3 do
  begin
    A := Sub_006BCEBC(DoAdd4(func_g(B, C, D), A, buff[0, i], $5A827999), 3);
    D := Sub_006BCEBC(DoAdd4(func_g(A, B, C), D, buff[1, i], $5A827999), 5);
    C := Sub_006BCEBC(DoAdd4(func_g(D, A, B), C, buff[2, i], $5A827999), 9);
    B := Sub_006BCEBC(DoAdd4(func_g(C, D, A), B, buff[3, i], $5A827999), 13);
  end;
  A := Sub_006BCEBC(DoAdd4(func_h(B, C, D), A, T16x4LongWordRecord(buff)[0], $6ED9EBA1), 3);
  D := Sub_006BCEBC(DoAdd4(func_h(A, B, C), D, T16x4LongWordRecord(buff)[8], $6ED9EBA1), 9);
  C := Sub_006BCEBC(DoAdd4(func_h(D, A, B), C, T16x4LongWordRecord(buff)[4], $6ED9EBA1), 11);
  B := Sub_006BCEBC(DoAdd4(func_h(C, D, A), B, T16x4LongWordRecord(buff)[12], $6ED9EBA1), 15);
  A := Sub_006BCEBC(DoAdd4(func_h(B, C, D), A, T16x4LongWordRecord(buff)[2], $6ED9EBA1), 3);
  D := Sub_006BCEBC(DoAdd4(func_h(A, B, C), D, T16x4LongWordRecord(buff)[10], $6ED9EBA1), 9);
  C := Sub_006BCEBC(DoAdd4(func_h(D, A, B), C, T16x4LongWordRecord(buff)[6], $6ED9EBA1), 11);
  B := Sub_006BCEBC(DoAdd4(func_h(C, D, A), B, T16x4LongWordRecord(buff)[14], $6ED9EBA1), 15);
  A := Sub_006BCEBC(DoAdd4(func_h(B, C, D), A, T16x4LongWordRecord(buff)[1], $6ED9EBA1), 3);
  D := Sub_006BCEBC(DoAdd4(func_h(A, B, C), D, T16x4LongWordRecord(buff)[9], $6ED9EBA1), 9);
  C := Sub_006BCEBC(DoAdd4(func_h(D, A, B), C, T16x4LongWordRecord(buff)[5], $6ED9EBA1), 11);
  B := Sub_006BCEBC(DoAdd4(func_h(C, D, A), B, T16x4LongWordRecord(buff)[13], $6ED9EBA1), 15);
  A := Sub_006BCEBC(DoAdd4(func_h(B, C, D), A, T16x4LongWordRecord(buff)[3], $6ED9EBA1), 3);
  D := Sub_006BCEBC(DoAdd4(func_h(A, B, C), D, T16x4LongWordRecord(buff)[11], $6ED9EBA1), 9);
  C := Sub_006BCEBC(DoAdd4(func_h(D, A, B), C, T16x4LongWordRecord(buff)[7], $6ED9EBA1), 11);
  B := Sub_006BCEBC(DoAdd4(func_h(C, D, A), B, T16x4LongWordRecord(buff)[15], $6ED9EBA1), 15);
  FBuffer[0] := FBuffer[0] + A;
  FBuffer[1] := FBuffer[1] + B;
  FBuffer[2] := FBuffer[2] + C;
  FBuffer[3] := FBuffer[3] + D;
end;

{ 0x6BD4B0 }
function TXHashMessageDigest4.func_f(x, y, z: LongWord): LongWord;
begin
  Result := (x and y) or ((not x) and z);
end;

{ 0x6BD4C4 }
function TXHashMessageDigest4.func_g(x, y, z: LongWord): LongWord;
begin
  Result := (x and y) or (x and z) or (y and z);
end;

{ 0x6BD4E0 }
function TXHashMessageDigest4.func_h(x, y, z: LongWord): LongWord;
begin
  Result := x xor y xor z;
end;

{ 0x6BD4F0 }
function TXHashMessageDigest4.HashValue(AStream: TStream): T4x4LongWordRecord;
var
  LStartPos: Integer;
  S, S1: AnsiString;
  LBitSize, LSize: Int64;
  LFillSize: Integer;
begin
  S := '';
  S1 := '';
  LStartPos := AStream.Position;
  LSize := AStream.Size - LStartPos;
  FBuffer := MD4_INIT_VALUES;
  while LSize - AStream.Position >= SizeOf(FCBuffer) do
  begin
    AStream.Read(FCBuffer[0], SizeOf(FCBuffer));
    MDCoder;
  end;
  SetLength(S1, SizeOf(FCBuffer));
  UniqueString(S1);
  LStartPos := AStream.Read(S1[1], 64);
  SetLength(S1, LStartPos);
  S1 := S1 + #$80;
  if Length(S1) > 64 - SizeOf(LSize) then
  begin
    SetLength(S, 64 - SizeOf(LSize));
    UniqueString(S);
    FillChar(S[1], 64 - SizeOf(LSize), 0);
    S1 := S1 + S;
    UniqueString(S1);
    Move(S1[1], FCBuffer[0], SizeOf(FCBuffer));
    MDCoder;
    SetLength(S1, 64 - SizeOf(LSize));
    UniqueString(S1);
    FillChar(S1[1], 64 - SizeOf(LSize), 0);
  end
  else
  begin
    LFillSize := 64 - Integer((LSize + 9) mod 64);
    if LFillSize <> 64 then
    begin
      SetLength(S, LFillSize);
      UniqueString(S);
      FillChar(S[1], LFillSize, 0);
      S1 := S1 + S;
    end;
  end;
  LBitSize := LSize * 8;
  SetLength(S, SizeOf(LBitSize));
  UniqueString(S);
  Move(LBitSize, S[1], SizeOf(LBitSize));
  S1 := S1 + S;
  UniqueString(S1);
  Move(S1[1], FCBuffer[0], SizeOf(FCBuffer));
  MDCoder;
  Result := FBuffer;
end;

{ TXHashMessageDigest5 }

{ 0x6BD7AC (nested DoAdd5 0x6BD724: (ATwo + AThree + AFour + AFive) rotated, plus AOne) }
procedure TXHashMessageDigest5.MDCoder;
var
  A, B, C, D: LongWord;
  x: T16x4LongWordRecord;

  function DoAdd5(const AOne, ATwo, AThree, AFour, AFive: LongWord; AROL: Byte): LongWord;
  begin
    Result := Sub_006BCEBC(ATwo + AThree + AFour + AFive, AROL) + AOne;
  end;

begin
  A := FBuffer[0];
  B := FBuffer[1];
  C := FBuffer[2];
  D := FBuffer[3];
  System.Move(FCBuffer[0], x[0], SizeOf(x));

  A := DoAdd5(B, A, func_f(B, C, D), x[0], MD5_SINE[1], 7);
  D := DoAdd5(A, D, func_f(A, B, C), x[1], MD5_SINE[2], 12);
  C := DoAdd5(D, C, func_f(D, A, B), x[2], MD5_SINE[3], 17);
  B := DoAdd5(C, B, func_f(C, D, A), x[3], MD5_SINE[4], 22);
  A := DoAdd5(B, A, func_f(B, C, D), x[4], MD5_SINE[5], 7);
  D := DoAdd5(A, D, func_f(A, B, C), x[5], MD5_SINE[6], 12);
  C := DoAdd5(D, C, func_f(D, A, B), x[6], MD5_SINE[7], 17);
  B := DoAdd5(C, B, func_f(C, D, A), x[7], MD5_SINE[8], 22);
  A := DoAdd5(B, A, func_f(B, C, D), x[8], MD5_SINE[9], 7);
  D := DoAdd5(A, D, func_f(A, B, C), x[9], MD5_SINE[10], 12);
  C := DoAdd5(D, C, func_f(D, A, B), x[10], MD5_SINE[11], 17);
  B := DoAdd5(C, B, func_f(C, D, A), x[11], MD5_SINE[12], 22);
  A := DoAdd5(B, A, func_f(B, C, D), x[12], MD5_SINE[13], 7);
  D := DoAdd5(A, D, func_f(A, B, C), x[13], MD5_SINE[14], 12);
  C := DoAdd5(D, C, func_f(D, A, B), x[14], MD5_SINE[15], 17);
  B := DoAdd5(C, B, func_f(C, D, A), x[15], MD5_SINE[16], 22);

  A := DoAdd5(B, A, func_g(B, C, D), x[1], MD5_SINE[17], 5);
  D := DoAdd5(A, D, func_g(A, B, C), x[6], MD5_SINE[18], 9);
  C := DoAdd5(D, C, func_g(D, A, B), x[11], MD5_SINE[19], 14);
  B := DoAdd5(C, B, func_g(C, D, A), x[0], MD5_SINE[20], 20);
  A := DoAdd5(B, A, func_g(B, C, D), x[5], MD5_SINE[21], 5);
  D := DoAdd5(A, D, func_g(A, B, C), x[10], MD5_SINE[22], 9);
  C := DoAdd5(D, C, func_g(D, A, B), x[15], MD5_SINE[23], 14);
  B := DoAdd5(C, B, func_g(C, D, A), x[4], MD5_SINE[24], 20);
  A := DoAdd5(B, A, func_g(B, C, D), x[9], MD5_SINE[25], 5);
  D := DoAdd5(A, D, func_g(A, B, C), x[14], MD5_SINE[26], 9);
  C := DoAdd5(D, C, func_g(D, A, B), x[3], MD5_SINE[27], 14);
  B := DoAdd5(C, B, func_g(C, D, A), x[8], MD5_SINE[28], 20);
  A := DoAdd5(B, A, func_g(B, C, D), x[13], MD5_SINE[29], 5);
  D := DoAdd5(A, D, func_g(A, B, C), x[2], MD5_SINE[30], 9);
  C := DoAdd5(D, C, func_g(D, A, B), x[7], MD5_SINE[31], 14);
  B := DoAdd5(C, B, func_g(C, D, A), x[12], MD5_SINE[32], 20);

  A := DoAdd5(B, A, func_h(B, C, D), x[5], MD5_SINE[33], 4);
  D := DoAdd5(A, D, func_h(A, B, C), x[8], MD5_SINE[34], 11);
  C := DoAdd5(D, C, func_h(D, A, B), x[11], MD5_SINE[35], 16);
  B := DoAdd5(C, B, func_h(C, D, A), x[14], MD5_SINE[36], 23);
  A := DoAdd5(B, A, func_h(B, C, D), x[1], MD5_SINE[37], 4);
  D := DoAdd5(A, D, func_h(A, B, C), x[4], MD5_SINE[38], 11);
  C := DoAdd5(D, C, func_h(D, A, B), x[7], MD5_SINE[39], 16);
  B := DoAdd5(C, B, func_h(C, D, A), x[10], MD5_SINE[40], 23);
  A := DoAdd5(B, A, func_h(B, C, D), x[13], MD5_SINE[41], 4);
  D := DoAdd5(A, D, func_h(A, B, C), x[0], MD5_SINE[42], 11);
  C := DoAdd5(D, C, func_h(D, A, B), x[3], MD5_SINE[43], 16);
  B := DoAdd5(C, B, func_h(C, D, A), x[6], MD5_SINE[44], 23);
  A := DoAdd5(B, A, func_h(B, C, D), x[9], MD5_SINE[45], 4);
  D := DoAdd5(A, D, func_h(A, B, C), x[12], MD5_SINE[46], 11);
  C := DoAdd5(D, C, func_h(D, A, B), x[15], MD5_SINE[47], 16);
  B := DoAdd5(C, B, func_h(C, D, A), x[2], MD5_SINE[48], 23);

  A := DoAdd5(B, A, func_i(B, C, D), x[0], MD5_SINE[49], 6);
  D := DoAdd5(A, D, func_i(A, B, C), x[7], MD5_SINE[50], 10);
  C := DoAdd5(D, C, func_i(D, A, B), x[14], MD5_SINE[51], 15);
  B := DoAdd5(C, B, func_i(C, D, A), x[5], MD5_SINE[52], 21);
  A := DoAdd5(B, A, func_i(B, C, D), x[12], MD5_SINE[53], 6);
  D := DoAdd5(A, D, func_i(A, B, C), x[3], MD5_SINE[54], 10);
  C := DoAdd5(D, C, func_i(D, A, B), x[10], MD5_SINE[55], 15);
  B := DoAdd5(C, B, func_i(C, D, A), x[1], MD5_SINE[56], 21);
  A := DoAdd5(B, A, func_i(B, C, D), x[8], MD5_SINE[57], 6);
  D := DoAdd5(A, D, func_i(A, B, C), x[15], MD5_SINE[58], 10);
  C := DoAdd5(D, C, func_i(D, A, B), x[6], MD5_SINE[59], 15);
  B := DoAdd5(C, B, func_i(C, D, A), x[13], MD5_SINE[60], 21);
  A := DoAdd5(B, A, func_i(B, C, D), x[4], MD5_SINE[61], 6);
  D := DoAdd5(A, D, func_i(A, B, C), x[11], MD5_SINE[62], 10);
  C := DoAdd5(D, C, func_i(D, A, B), x[2], MD5_SINE[63], 15);
  B := DoAdd5(C, B, func_i(C, D, A), x[9], MD5_SINE[64], 21);

  FBuffer[0] := FBuffer[0] + A;
  FBuffer[1] := FBuffer[1] + B;
  FBuffer[2] := FBuffer[2] + C;
  FBuffer[3] := FBuffer[3] + D;
end;

{ 0x6BE384 }
function TXHashMessageDigest5.func_g(x, y, z: LongWord): LongWord;
begin
  Result := (x and z) or (y and (not z));
end;

{ 0x6BE398 }
function TXHashMessageDigest5.func_i(x, y, z: LongWord): LongWord;
begin
  Result := y xor (x or (not z));
end;

{ 0x6BE3A8: upper-case hex MD5 of the rest of the stream }
procedure Sub_006BE3A8(AStream: TStream; var S: AnsiString);
var
  L: TXHash128;
  D: T4x4LongWordRecord;
begin
  L := TXHashMessageDigest5.Create;
  try
    D := L.HashValue(AStream);
    TXHash128.Sub_006BCEE0(D, S);
  finally
    L.Free;
  end;
end;

{ 0x6BE410: MD5 of a memory block; empty string for nil or N <= 0 }
function Sub_006BE410(APtr: Pointer; N: Integer): AnsiString;
var
  O: TXReadMemoryStream;
begin
  Result := '';
  if (APtr = nil) or (N <= 0) then
    Result := ''
  else
  begin
    O := TXReadMemoryStream.Create;
    try
      O.Sub_006BCEC4(APtr, N);
      Sub_006BE3A8(O, Result);
    finally
      O.Free;
    end;
  end;
end;

function Sub_006BE410(A: PtrInt; N: Integer): AnsiString;
begin
  Result := Sub_006BE410(Pointer(A), N);
end;

{ 0x6BE484: MD5 of a string }
function Sub_006BE484(const S: AnsiString): AnsiString;
var
  St: TStringStream;
begin
  Result := '';
  St := TStringStream.Create(S);
  try
    Sub_006BE3A8(St, Result);
  finally
    St.Free;
  end;
end;

{ 0x6BE508 / 0x6BE4D8: the unit's init counter (0x904910) only }

end.
