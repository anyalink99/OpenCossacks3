unit x64_Types;

interface

type
  PX64_Byte = ^Byte;
  PX64_Word = ^Word;
  PX64_DWord = ^LongWord;
  PX64_QWord = ^Int64;
  PX64_SByte = ^ShortInt;
  PX64_SWord = ^SmallInt;
  PX64_SDWord = ^LongInt;

  TX64_2Bytes = array[0..1] of Byte;
  PX64_2Bytes = ^TX64_2Bytes;
  TX64_4Bytes = array[0..3] of Byte;
  PX64_4Bytes = ^TX64_4Bytes;
  TX64_8Bytes = array[0..7] of Byte;
  PX64_8Bytes = ^TX64_8Bytes;
  TX64_10Bytes = array[0..9] of Byte;
  PX64_10Bytes = ^TX64_10Bytes;
  TX64_16Bytes = array[0..15] of Byte;
  PX64_16Bytes = ^TX64_16Bytes;
  PX64_StreamBytes = ^Byte;
  TX64_Size = (x64size_0, x64size_8, x64size_16, x64size_32, x64size_64,
    x64size_80, x64size_128); // @size $01
  TX64_Sign = (x64sign_None, x64sign_Signed, x64sign_Unsigned); // @size $01
  TX64_DataType = (x64dtype_None, x64dtype_Integer, x64dtype_Float); // @size $01

function x64_BytesToSize(Size: Integer): TX64_Size; // @addr $517E6C
function x64_SizeToBytes(SizeCode: TX64_Size): Integer; // @addr $517EC0

implementation

{ @routine $517E6C x64_BytesToSize }
function x64_BytesToSize(Size: Integer): TX64_Size;
begin
  case Size of
    1: Result := x64size_8;
    2: Result := x64size_16;
    4: Result := x64size_32;
    8: Result := x64size_64;
    10: Result := x64size_80;
    16: Result := x64size_128;
  else
    Result := x64size_0;
  end;
end;
{ @end $517E6C }

{ @routine $517EC0 x64_SizeToBytes }
function x64_SizeToBytes(SizeCode: TX64_Size): Integer;
begin
  case Integer(SizeCode) and $7F of
    1: Result := 1;
    2: Result := 2;
    3: Result := 4;
    4: Result := 8;
    5: Result := 10;
    6: Result := 16;
  else
    Result := 0;
  end;
end;
{ @end $517EC0 }

// @unit-initialization $517F44
// @unit-finalization $517F14
initialization
finalization
end.
