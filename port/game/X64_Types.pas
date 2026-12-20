unit X64_Types;
{$I oc3.inc}

{ Operand width codes of the script x86 code generator (native unit X64_Types, code 0x517E6C..0x517F44).
  Width code: 0 none, 1 byte, 2 word, 3 dword, 4 qword, 5 tbyte (10 bytes), 6 oword (16 bytes); bit 7 is a flag
  that WidthBytes ignores. Ported from the disassembly of decomp/game-g/cossacks.exe. }

interface

function Sub_00517E6C(Size: Integer): Byte;      { byte count -> width code }
function Sub_00517EC0(Width: Integer): Integer;  { width code (bit 7 ignored) -> byte count }
function SizeCode(Size: Integer): Byte; inline;
function WidthBytes(Width: Integer): Integer; inline;

implementation

{ 0x517E6C }
function Sub_00517E6C(Size: Integer): Byte;
begin
  case Size of
    1: Result := 1;
    2: Result := 2;
    4: Result := 3;
    8: Result := 4;
    10: Result := 5;
    16: Result := 6;
  else
    Result := 0;
  end;
end;

{ 0x517EC0 }
function Sub_00517EC0(Width: Integer): Integer;
begin
  case Width and $7F of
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

function SizeCode(Size: Integer): Byte;
begin
  Result := Sub_00517E6C(Size);
end;

function WidthBytes(Width: Integer): Integer;
begin
  Result := Sub_00517EC0(Width);
end;

end.
