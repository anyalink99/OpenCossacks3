unit XHash;

interface

uses Classes;

type
  TXReadMemoryStream = class(TCustomMemoryStream) // @size $10
  public
    procedure SetPointer(Ptr: Pointer; Size: Integer); // @addr $6BCEC4
    function Write(const Buffer; Count: Integer): Integer; override; // @addr $6BCEDC @slot $10
  end;

  TXHash = class(TObject) // @size $04
  end;

  TXHash16 = class(TXHash) // @size $04
  public
    function HashValue(Stream: TStream): Word; overload; virtual; abstract; // @slot $00
    function HashValue(const Value: AnsiString): Word; overload; // @unbound
  end;

  TXHash32 = class(TXHash) // @size $04
  public
    function HashValue(Stream: TStream): Cardinal; overload; virtual; abstract; // @slot $00
    function HashValue(const Value: AnsiString): Cardinal; overload; // @unbound
  end;

  T4x4LongWordRecord = array[0..3] of Cardinal; // @size $10

  TXHash128 = class(TXHash) // @size $04
  public
    function HashValue(const Value: AnsiString): T4x4LongWordRecord; overload; // @unbound @ida "void __usercall $name(void *Self@<eax>, char *Value@<edx>, T4x4LongWordRecord *Result@<ecx>);"
    function HashValue(Stream: TStream): T4x4LongWordRecord; overload; virtual; abstract; // @slot $00 @ida "void __usercall $name(void *Self@<eax>, TStream *Stream@<edx>, T4x4LongWordRecord *Result@<ecx>);"
    class function AsHex(const Digest: T4x4LongWordRecord): AnsiString; // @addr $6BCEE0
  end;

  T16x4LongWordRecord = array[0..15] of Cardinal; // @size $40

  T4x4x4LongWordRecord = array[0..3] of T4x4LongWordRecord; // @size $40
  T384BitRecord = array[0..47] of Byte; // @size $30
  T128BitRecord = array[0..15] of Byte; // @size $10

  TXHashMessageDigest = class(TXHash128) // @size $04
  end;

  TXHashMessageDigest2 = class(TXHashMessageDigest) // @size $54
  private
    FState: T384BitRecord; // @offset $04
    FBlock: T128BitRecord; // @offset $34
    FChecksum: T128BitRecord; // @offset $44
    procedure MDCoder; // @unbound
    procedure Reset; // @unbound
  public
    function HashValue(Stream: TStream): T4x4LongWordRecord; override; // @unbound @slot $00 @ida "void __usercall $name(void *Self@<eax>, TStream *Stream@<edx>, T4x4LongWordRecord *Result@<ecx>);"
  end;

  TXHashMessageDigest4 = class(TXHashMessageDigest) // @size $54
  protected
    FState: T4x4LongWordRecord; // @offset $04
    FBuffer: T16x4LongWordRecord; // @offset $14
    procedure MDCoder; virtual; // @addr $6BCFA4 @slot $04
    function Func_F(X, Y, Z: Cardinal): Cardinal; virtual; // @addr $6BD4B0 @slot $08
    function Func_G(X, Y, Z: Cardinal): Cardinal; virtual; // @addr $6BD4C4 @slot $0C
    function Func_H(X, Y, Z: Cardinal): Cardinal; virtual; // @addr $6BD4E0 @slot $10
  public
    function HashValue(Stream: TStream): T4x4LongWordRecord; override; // @addr $6BD4F0 @slot $00 @ida "void __usercall $name(void *Self@<eax>, TStream *Stream@<edx>, T4x4LongWordRecord *Result@<ecx>);"
  end;

  TXHashMessageDigest5 = class(TXHashMessageDigest4) // @size $54
  protected
    procedure MDCoder; override; // @addr $6BD7AC @slot $04
    function Func_G(X, Y, Z: Cardinal): Cardinal; override; // @addr $6BE384 @slot $0C
    function Func_I(X, Y, Z: Cardinal): Cardinal; virtual; // @addr $6BE398 @slot $14
  end;

function ROR(Value: Cardinal; Bits: Byte): Cardinal; // @unbound
function ROL(Value: Cardinal; Bits: Byte): Cardinal; // @addr $6BCEBC
function GetMD5Checksum(Stream: TStream): AnsiString; overload; // @addr $6BE3A8 @identity GetMD5ChecksumStream
function GetMD5Checksum(Data: Pointer; Size: Integer): AnsiString; overload; // @addr $6BE410
function GetMD5Checksum(const FileName: AnsiString): AnsiString; overload; // @unbound
function GetMD5ChecksumFromString(const Value: AnsiString): AnsiString; // @addr $6BE484

implementation

uses SysUtils;

{ @routine $6BCEBC ROL }
function ROL(Value: Cardinal; Bits: Byte): Cardinal;
{$IFDEF CPUX86_64}
begin
  Bits := Bits and 31;
  if Bits = 0 then
    Result := Value
  else
    Result := (Value shl Bits) or (Value shr (32 - Bits));
end;
{$ELSE}
// The native helper is the five-byte register-only MOV CL,DL / ROL EAX,CL / RET sequence.
asm
  MOV CL, DL
  ROL EAX, CL
end;
{$ENDIF}
{ @end $6BCEBC }

function ROR(Value: Cardinal; Bits: Byte): Cardinal;
{$IFDEF CPUX86_64}
begin
  Bits := Bits and 31;
  if Bits = 0 then
    Result := Value
  else
    Result := (Value shr Bits) or (Value shl (32 - Bits));
end;
{$ELSE}
asm
  MOV CL, DL
  ROR EAX, CL
end;
{$ENDIF}

{ @routine $6BCEC4 TXReadMemoryStream_SetPointer }
procedure TXReadMemoryStream.SetPointer(Ptr: Pointer; Size: Integer);
begin
  inherited SetPointer(Ptr, Size);
  Seek(0, 0);
end;
{ @end $6BCEC4 }

{ @routine $6BCEDC TXReadMemoryStream_Write }
function TXReadMemoryStream.Write(const Buffer; Count: Integer): Integer;
begin
  Result := 0;
end;
{ @end $6BCEDC }

function TXHash32.HashValue(const Value: AnsiString): Cardinal;
var
  Stream: TXReadMemoryStream;
begin
  Stream := TXReadMemoryStream.Create;
  try
    Stream.SetPointer(Pointer(Value), Length(Value));
    Result := HashValue(Stream);
  finally
    FreeAndNil(Stream);
  end;
end;

function TXHash16.HashValue(const Value: AnsiString): Word;
var
  Stream: TXReadMemoryStream;
begin
  Stream := TXReadMemoryStream.Create;
  try
    Stream.SetPointer(Pointer(Value), Length(Value));
    Result := HashValue(Stream);
  finally
    FreeAndNil(Stream);
  end;
end;

function TXHash128.HashValue(const Value: AnsiString): T4x4LongWordRecord;
var
  Stream: TXReadMemoryStream;
begin
  Stream := TXReadMemoryStream.Create;
  try
    Stream.SetPointer(Pointer(Value), Length(Value));
    Result := HashValue(Stream);
  finally
    FreeAndNil(Stream);
  end;
end;

{ @routine $6BCEE0 TXHash128_AsHex }
class function TXHash128.AsHex(const Digest: T4x4LongWordRecord): AnsiString;
const
  HashHexDigits: array[0..15] of Char = '0123456789ABCDEF'; // @addr $8FA3B4
var
  Index: Integer;
begin
  SetString(Result, nil, 32);
  for Index := 0 to 15 do
  begin
    Result[Index * 2 + 1] := HashHexDigits[Byte(PChar(@Digest)[Index]) shr 4];
    Result[Index * 2 + 2] := HashHexDigits[Byte(PChar(@Digest)[Index]) and $0F];
  end;
end;
{ @end $6BCEE0 }

procedure TXHashMessageDigest2.MDCoder;
const
  Substitution: array[0..255] of Byte = (
    41, 46, 67, 201, 162, 216, 124, 1, 61, 54, 84, 161, 236, 240, 6, 19,
    98, 167, 5, 243, 192, 199, 115, 140, 152, 147, 43, 217, 188, 76, 130, 202,
    30, 155, 87, 60, 253, 212, 224, 22, 103, 66, 111, 24, 138, 23, 229, 18,
    190, 78, 196, 214, 218, 158, 222, 73, 160, 251, 245, 142, 187, 47, 238, 122,
    169, 104, 121, 145, 21, 178, 7, 63, 148, 194, 16, 137, 11, 34, 95, 33,
    128, 127, 93, 154, 90, 144, 50, 39, 53, 62, 204, 231, 191, 247, 151, 3,
    255, 25, 48, 179, 72, 165, 181, 209, 215, 94, 146, 42, 172, 86, 170, 198,
    79, 184, 56, 210, 150, 164, 125, 182, 118, 252, 107, 226, 156, 116, 4, 241,
    69, 157, 112, 89, 100, 113, 135, 32, 134, 91, 207, 101, 230, 45, 168, 2,
    27, 96, 37, 173, 174, 176, 185, 246, 28, 70, 97, 105, 52, 64, 126, 15,
    85, 71, 163, 35, 221, 81, 175, 58, 195, 92, 249, 206, 186, 197, 234, 38,
    44, 83, 13, 110, 133, 40, 132, 9, 211, 223, 205, 244, 65, 129, 77, 82,
    106, 220, 55, 200, 108, 193, 171, 250, 36, 225, 123, 8, 12, 189, 177, 74,
    120, 136, 149, 139, 227, 99, 232, 109, 233, 203, 213, 254, 59, 0, 29, 57,
    242, 239, 183, 14, 102, 88, 208, 228, 166, 119, 114, 248, 235, 117, 75, 10,
    49, 68, 80, 180, 143, 237, 31, 26, 219, 153, 141, 51, 159, 17, 131, 20);
var
  I, J, Last: Byte;
  T: Word;
begin
  Move(FBlock, FState[16], SizeOf(FBlock));
  for I := 0 to 15 do FState[I + 32] := FBlock[I] xor FState[I];
  T := 0;
  for I := 0 to 17 do
  begin
    for J := 0 to 47 do
    begin
      T := FState[J] xor Substitution[T];
      FState[J] := T and $FF;
    end;
    T := (T + I) and $FF;
  end;
  Last := FChecksum[15];
  for I := 0 to 15 do
  begin
    Last := FChecksum[I] xor Substitution[(Last xor FBlock[I]) and $FF];
    FChecksum[I] := Last;
  end;
end;

procedure TXHashMessageDigest2.Reset;
begin
  FillChar(FChecksum, SizeOf(FChecksum), 0);
  FillChar(FBlock, SizeOf(FBlock), 0);
  FillChar(FState, SizeOf(FState), 0);
end;

function TXHashMessageDigest2.HashValue(Stream: TStream): T4x4LongWordRecord;
var
  Block: AnsiString;
  Count: Integer;
  Remaining: Int64;
begin
  Reset;
  Count := Stream.Position;
  Remaining := Stream.Size - Count;
  while Remaining - Stream.Position >= 16 do
  begin
    Stream.Read(FBlock, 16);
    MDCoder;
  end;
  SetLength(Block, 16);
  Count := Stream.Read(Block[1], 16);
  FillChar(Block[Count + 1], 16 - Count, 16 - Count);
  Move(Block[1], FBlock, 16);
  MDCoder;
  Move(FChecksum, FBlock, 16);
  MDCoder;
  Move(FState, Result, SizeOf(Result));
end;

{ @routine $6BCFA4 TXHashMessageDigest4_MDCoder }
// @nested $6BCF3C DoAdd
procedure TXHashMessageDigest4.MDCoder;
var
  Block: record
    Words: T4x4x4LongWordRecord;
    Sum: Int64;
  end;
  A, B, C, D: Cardinal;
  Index: Cardinal;
  function DoAdd(W, X, Y, Z: Cardinal): Cardinal; // @addr $6BCF3C
  begin
    Block.Sum := W;
    Block.Sum := (Block.Sum + X) and $FFFFFFFF;
    Block.Sum := ((Block.Sum + Y) and $FFFFFFFF) + Z;
    Result := Block.Sum and $FFFFFFFF;
  end;
begin
  A := FState[0];
  B := FState[1];
  C := FState[2];
  D := FState[3];
  Move(FBuffer, Block.Words, 64);
  for Index := 0 to 3 do
  begin
    A := ROL(DoAdd(Func_F(B, C, D), A, Block.Words[Index, 0], 0), 3);
    D := ROL(DoAdd(Func_F(A, B, C), D, Block.Words[Index, 1], 0), 7);
    C := ROL(DoAdd(Func_F(D, A, B), C, Block.Words[Index, 2], 0), 11);
    B := ROL(DoAdd(Func_F(C, D, A), B, Block.Words[Index, 3], 0), 19);
  end;
  for Index := 0 to 3 do
  begin
    A := ROL(DoAdd(Func_G(B, C, D), A, Block.Words[0, Index], $5A827999), 3);
    D := ROL(DoAdd(Func_G(A, B, C), D, Block.Words[1, Index], $5A827999), 5);
    C := ROL(DoAdd(Func_G(D, A, B), C, Block.Words[2, Index], $5A827999), 9);
    B := ROL(DoAdd(Func_G(C, D, A), B, Block.Words[3, Index], $5A827999), 13);
  end;
  A := ROL(DoAdd(Func_H(B, C, D), A, Block.Words[0, 0], $6ED9EBA1), 3);
  D := ROL(DoAdd(Func_H(A, B, C), D, Block.Words[2, 0], $6ED9EBA1), 9);
  C := ROL(DoAdd(Func_H(D, A, B), C, Block.Words[1, 0], $6ED9EBA1), 11);
  B := ROL(DoAdd(Func_H(C, D, A), B, Block.Words[3, 0], $6ED9EBA1), 15);
  A := ROL(DoAdd(Func_H(B, C, D), A, Block.Words[0, 2], $6ED9EBA1), 3);
  D := ROL(DoAdd(Func_H(A, B, C), D, Block.Words[2, 2], $6ED9EBA1), 9);
  C := ROL(DoAdd(Func_H(D, A, B), C, Block.Words[1, 2], $6ED9EBA1), 11);
  B := ROL(DoAdd(Func_H(C, D, A), B, Block.Words[3, 2], $6ED9EBA1), 15);
  A := ROL(DoAdd(Func_H(B, C, D), A, Block.Words[0, 1], $6ED9EBA1), 3);
  D := ROL(DoAdd(Func_H(A, B, C), D, Block.Words[2, 1], $6ED9EBA1), 9);
  C := ROL(DoAdd(Func_H(D, A, B), C, Block.Words[1, 1], $6ED9EBA1), 11);
  B := ROL(DoAdd(Func_H(C, D, A), B, Block.Words[3, 1], $6ED9EBA1), 15);
  A := ROL(DoAdd(Func_H(B, C, D), A, Block.Words[0, 3], $6ED9EBA1), 3);
  D := ROL(DoAdd(Func_H(A, B, C), D, Block.Words[2, 3], $6ED9EBA1), 9);
  C := ROL(DoAdd(Func_H(D, A, B), C, Block.Words[1, 3], $6ED9EBA1), 11);
  B := ROL(DoAdd(Func_H(C, D, A), B, Block.Words[3, 3], $6ED9EBA1), 15);
  Block.Sum := FState[0];
  Inc(Block.Sum, A);
  FState[0] := Block.Sum and $FFFFFFFF;
  Block.Sum := FState[1];
  Inc(Block.Sum, B);
  FState[1] := Block.Sum and $FFFFFFFF;
  Block.Sum := FState[2];
  Inc(Block.Sum, C);
  FState[2] := Block.Sum and $FFFFFFFF;
  Block.Sum := FState[3];
  Inc(Block.Sum, D);
  FState[3] := Block.Sum and $FFFFFFFF;
end;
{ @end $6BCFA4 }

{ @routine $6BD4B0 TXHashMessageDigest4_Func_F }
function TXHashMessageDigest4.Func_F(X, Y, Z: Cardinal): Cardinal;
begin
  Result := (X and Y) or ((not X) and Z);
end;
{ @end $6BD4B0 }

{ @routine $6BD4C4 TXHashMessageDigest4_Func_G }
function TXHashMessageDigest4.Func_G(X, Y, Z: Cardinal): Cardinal;
begin
  Result := (X and Y) or (X and Z) or (Y and Z);
end;
{ @end $6BD4C4 }

{ @routine $6BD4E0 TXHashMessageDigest4_Func_H }
function TXHashMessageDigest4.Func_H(X, Y, Z: Cardinal): Cardinal;
begin
  Result := X xor Y xor Z;
end;
{ @end $6BD4E0 }

{ @routine $6BD4F0 TXHashMessageDigest4_HashValue }
function TXHashMessageDigest4.HashValue(Stream: TStream): T4x4LongWordRecord;
const
  MDInitialState: T4x4LongWordRecord = ($67452301, $EFCDAB89, $98BADCFE, $10325476); // @addr $8FA3C4
var
  Padding, Tail: AnsiString;
  Bits, Size: Int64;
  Count, Position: Integer;
begin
  Position := Stream.Position;
  Size := Stream.Size - Position;
  FState := MDInitialState;
  // The native loop subtracts the absolute position from this remaining size.
  while Size - Stream.Position >= 64 do
  begin
    Stream.Read(FBuffer, 64);
    MDCoder;
  end;
  SetLength(Tail, 64);
  Position := Stream.Read(Tail[1], 64);
  SetLength(Tail, Position);
  Tail := Tail + #$80;
  if Length(Tail) > 56 then
  begin
    SetLength(Padding, 56);
    FillChar(Padding[1], 56, #0);
    Tail := Tail + Padding;
    Move(Tail[1], FBuffer, 64);
    MDCoder;
    SetLength(Tail, 56);
    FillChar(Tail[1], 56, #0);
  end
  else
  begin
    Count := 64 - (Size + 9) mod 64;
    if Count <> 64 then
    begin
      SetLength(Padding, Count);
      FillChar(Padding[1], Count, #0);
      Tail := Tail + Padding;
    end;
  end;
  Bits := Size * 8;
  SetLength(Padding, 8);
  Move(Bits, Padding[1], 8);
  Tail := Tail + Padding;
  Move(Tail[1], FBuffer, 64);
  MDCoder;
  Result := FState;
end;
{ @end $6BD4F0 }

{ @routine $6BD7AC TXHashMessageDigest5_MDCoder }
// @nested $6BD724 DoAdd
procedure TXHashMessageDigest5.MDCoder;
const
  MD5Constants: array[1..64] of Cardinal = ( // @addr $8FA3D4
    $D76AA478, $E8C7B756, $242070DB, $C1BDCEEE, $F57C0FAF, $4787C62A, $A8304613, $FD469501,
    $698098D8, $8B44F7AF, $FFFF5BB1, $895CD7BE, $6B901122, $FD987193, $A679438E, $49B40821,
    $F61E2562, $C040B340, $265E5A51, $E9B6C7AA, $D62F105D, $02441453, $D8A1E681, $E7D3FBC8,
    $21E1CDE6, $C33707D6, $F4D50D87, $455A14ED, $A9E3E905, $FCEFA3F8, $676F02D9, $8D2A4C8A,
    $FFFA3942, $8771F681, $6D9D6122, $FDE5380C, $A4BEEA44, $4BDECFA9, $F6BB4B60, $BEBFBC70,
    $289B7EC6, $EAA127FA, $D4EF3085, $04881D05, $D9D4D039, $E6DB99E5, $1FA27CF8, $C4AC5665,
    $F4292244, $432AFF97, $AB9423A7, $FC93A039, $655B59C3, $8F0CCC92, $FFEFF47D, $85845DD1,
    $6FA87E4F, $FE2CE6E0, $A3014314, $4E0811A1, $F7537E82, $BD3AF235, $2AD7D2BB, $EB86D391);
var
  Sum: Int64;
  A, B, C, D: Cardinal;
  Words: T16x4LongWordRecord;
  function DoAdd(Base, Previous, BooleanValue, Word, ConstantValue, Shift: Cardinal): Cardinal; // @addr $6BD724
  begin
    Sum := Previous;
    Sum := Sum + BooleanValue + Word + ConstantValue;
    Sum := ROL(Sum and $FFFFFFFF, Shift);
    Inc(Sum, Base);
    Result := Sum and $FFFFFFFF;
  end;
begin
  A := FState[0];
  B := FState[1];
  C := FState[2];
  D := FState[3];
  Move(FBuffer, Words, 64);
  A := DoAdd(B, A, Func_F(B, C, D), Words[0], MD5Constants[1], 7);
  D := DoAdd(A, D, Func_F(A, B, C), Words[1], MD5Constants[2], 12);
  C := DoAdd(D, C, Func_F(D, A, B), Words[2], MD5Constants[3], 17);
  B := DoAdd(C, B, Func_F(C, D, A), Words[3], MD5Constants[4], 22);
  A := DoAdd(B, A, Func_F(B, C, D), Words[4], MD5Constants[5], 7);
  D := DoAdd(A, D, Func_F(A, B, C), Words[5], MD5Constants[6], 12);
  C := DoAdd(D, C, Func_F(D, A, B), Words[6], MD5Constants[7], 17);
  B := DoAdd(C, B, Func_F(C, D, A), Words[7], MD5Constants[8], 22);
  A := DoAdd(B, A, Func_F(B, C, D), Words[8], MD5Constants[9], 7);
  D := DoAdd(A, D, Func_F(A, B, C), Words[9], MD5Constants[10], 12);
  C := DoAdd(D, C, Func_F(D, A, B), Words[10], MD5Constants[11], 17);
  B := DoAdd(C, B, Func_F(C, D, A), Words[11], MD5Constants[12], 22);
  A := DoAdd(B, A, Func_F(B, C, D), Words[12], MD5Constants[13], 7);
  D := DoAdd(A, D, Func_F(A, B, C), Words[13], MD5Constants[14], 12);
  C := DoAdd(D, C, Func_F(D, A, B), Words[14], MD5Constants[15], 17);
  B := DoAdd(C, B, Func_F(C, D, A), Words[15], MD5Constants[16], 22);
  A := DoAdd(B, A, Func_G(B, C, D), Words[1], MD5Constants[17], 5);
  D := DoAdd(A, D, Func_G(A, B, C), Words[6], MD5Constants[18], 9);
  C := DoAdd(D, C, Func_G(D, A, B), Words[11], MD5Constants[19], 14);
  B := DoAdd(C, B, Func_G(C, D, A), Words[0], MD5Constants[20], 20);
  A := DoAdd(B, A, Func_G(B, C, D), Words[5], MD5Constants[21], 5);
  D := DoAdd(A, D, Func_G(A, B, C), Words[10], MD5Constants[22], 9);
  C := DoAdd(D, C, Func_G(D, A, B), Words[15], MD5Constants[23], 14);
  B := DoAdd(C, B, Func_G(C, D, A), Words[4], MD5Constants[24], 20);
  A := DoAdd(B, A, Func_G(B, C, D), Words[9], MD5Constants[25], 5);
  D := DoAdd(A, D, Func_G(A, B, C), Words[14], MD5Constants[26], 9);
  C := DoAdd(D, C, Func_G(D, A, B), Words[3], MD5Constants[27], 14);
  B := DoAdd(C, B, Func_G(C, D, A), Words[8], MD5Constants[28], 20);
  A := DoAdd(B, A, Func_G(B, C, D), Words[13], MD5Constants[29], 5);
  D := DoAdd(A, D, Func_G(A, B, C), Words[2], MD5Constants[30], 9);
  C := DoAdd(D, C, Func_G(D, A, B), Words[7], MD5Constants[31], 14);
  B := DoAdd(C, B, Func_G(C, D, A), Words[12], MD5Constants[32], 20);
  A := DoAdd(B, A, Func_H(B, C, D), Words[5], MD5Constants[33], 4);
  D := DoAdd(A, D, Func_H(A, B, C), Words[8], MD5Constants[34], 11);
  C := DoAdd(D, C, Func_H(D, A, B), Words[11], MD5Constants[35], 16);
  B := DoAdd(C, B, Func_H(C, D, A), Words[14], MD5Constants[36], 23);
  A := DoAdd(B, A, Func_H(B, C, D), Words[1], MD5Constants[37], 4);
  D := DoAdd(A, D, Func_H(A, B, C), Words[4], MD5Constants[38], 11);
  C := DoAdd(D, C, Func_H(D, A, B), Words[7], MD5Constants[39], 16);
  B := DoAdd(C, B, Func_H(C, D, A), Words[10], MD5Constants[40], 23);
  A := DoAdd(B, A, Func_H(B, C, D), Words[13], MD5Constants[41], 4);
  D := DoAdd(A, D, Func_H(A, B, C), Words[0], MD5Constants[42], 11);
  C := DoAdd(D, C, Func_H(D, A, B), Words[3], MD5Constants[43], 16);
  B := DoAdd(C, B, Func_H(C, D, A), Words[6], MD5Constants[44], 23);
  A := DoAdd(B, A, Func_H(B, C, D), Words[9], MD5Constants[45], 4);
  D := DoAdd(A, D, Func_H(A, B, C), Words[12], MD5Constants[46], 11);
  C := DoAdd(D, C, Func_H(D, A, B), Words[15], MD5Constants[47], 16);
  B := DoAdd(C, B, Func_H(C, D, A), Words[2], MD5Constants[48], 23);
  A := DoAdd(B, A, Func_I(B, C, D), Words[0], MD5Constants[49], 6);
  D := DoAdd(A, D, Func_I(A, B, C), Words[7], MD5Constants[50], 10);
  C := DoAdd(D, C, Func_I(D, A, B), Words[14], MD5Constants[51], 15);
  B := DoAdd(C, B, Func_I(C, D, A), Words[5], MD5Constants[52], 21);
  A := DoAdd(B, A, Func_I(B, C, D), Words[12], MD5Constants[53], 6);
  D := DoAdd(A, D, Func_I(A, B, C), Words[3], MD5Constants[54], 10);
  C := DoAdd(D, C, Func_I(D, A, B), Words[10], MD5Constants[55], 15);
  B := DoAdd(C, B, Func_I(C, D, A), Words[1], MD5Constants[56], 21);
  A := DoAdd(B, A, Func_I(B, C, D), Words[8], MD5Constants[57], 6);
  D := DoAdd(A, D, Func_I(A, B, C), Words[15], MD5Constants[58], 10);
  C := DoAdd(D, C, Func_I(D, A, B), Words[6], MD5Constants[59], 15);
  B := DoAdd(C, B, Func_I(C, D, A), Words[13], MD5Constants[60], 21);
  A := DoAdd(B, A, Func_I(B, C, D), Words[4], MD5Constants[61], 6);
  D := DoAdd(A, D, Func_I(A, B, C), Words[11], MD5Constants[62], 10);
  C := DoAdd(D, C, Func_I(D, A, B), Words[2], MD5Constants[63], 15);
  B := DoAdd(C, B, Func_I(C, D, A), Words[9], MD5Constants[64], 21);
  Sum := FState[0];
  Inc(Sum, A);
  FState[0] := Sum and $FFFFFFFF;
  Sum := FState[1];
  Inc(Sum, B);
  FState[1] := Sum and $FFFFFFFF;
  Sum := FState[2];
  Inc(Sum, C);
  FState[2] := Sum and $FFFFFFFF;
  Sum := FState[3];
  Inc(Sum, D);
  FState[3] := Sum and $FFFFFFFF;
end;
{ @end $6BD7AC }

{ @routine $6BE384 TXHashMessageDigest5_Func_G }
function TXHashMessageDigest5.Func_G(X, Y, Z: Cardinal): Cardinal;
begin
  Result := (X and Z) or (Y and (not Z));
end;
{ @end $6BE384 }

{ @routine $6BE398 TXHashMessageDigest5_Func_I }
function TXHashMessageDigest5.Func_I(X, Y, Z: Cardinal): Cardinal;
begin
  Result := Y xor (X or (not Z));
end;
{ @end $6BE398 }

function GetMD5Checksum(const FileName: AnsiString): AnsiString;
var
  Stream: TFileStream;
  Hash: TXHashMessageDigest5;
begin
  Hash := TXHashMessageDigest5.Create;
  Stream := nil;
  try
    Stream := TFileStream.Create(FileName, fmOpenRead);
    Result := Hash.AsHex(Hash.HashValue(Stream));
  finally
    Stream.Free;
    Hash.Free;
  end;
end;

{ @routine $6BE3A8 GetMD5ChecksumStream }
function GetMD5Checksum(Stream: TStream): AnsiString; // @identity GetMD5ChecksumStream
var
  UnusedDigest: T4x4LongWordRecord;
  Hash: TXHashMessageDigest5;
begin
  Hash := TXHashMessageDigest5.Create;
  try
    Result := Hash.AsHex(Hash.HashValue(Stream));
  finally
    Hash.Free;
  end;
end;
{ @end $6BE3A8 }

{ @routine $6BE410 GetMD5Checksum }
function GetMD5Checksum(Data: Pointer; Size: Integer): AnsiString;
var
  Stream: TXReadMemoryStream;
begin
  if (Data = nil) or (Size <= 0) then Result := ''
  else
  begin
    Stream := TXReadMemoryStream.Create;
    try
      Stream.SetPointer(Data, Size);
      Result := GetMD5Checksum(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $6BE410 }

{ @routine $6BE484 GetMD5ChecksumFromString }
function GetMD5ChecksumFromString(const Value: AnsiString): AnsiString;
var
  Stream: TStringStream;
begin
  Stream := TStringStream.Create(Value);
  try
    Result := GetMD5Checksum(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $6BE484 }

// @unit-initialization $6BE508
// @unit-finalization $6BE4D8
initialization
end.
