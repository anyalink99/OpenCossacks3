unit X64_SIB;
{$I oc3.inc}

{ SIB byte of the script x86 code generator (native unit X64_SIB, code 0x52D7B8..0x52D820).
  Ported from the disassembly of decomp/game-g/cossacks.exe. Memory-only data. }

interface

type
  { SIB fields (3 bytes, packed into one byte by Sub_0052D7D0) }
  TX64SIB = packed record
    Scale: Byte;                { 00 }
    Index: Byte;                { 01 }
    Base: Byte;                 { 02 }
  end;
  PX64SIB = ^TX64SIB;

function Sub_0052D7B8(Value: Integer): Byte;           { scale code 0..3, else 0 }
procedure Sub_0052D7C4(var Value: TX64SIB);            { clear }
function Sub_0052D7D0(const Value: TX64SIB): Byte;     { Scale shl 6 or Index shl 3 or Base }

implementation

{ 0x52D7B8 }
function Sub_0052D7B8(Value: Integer): Byte;
begin
  if (Value < 0) or (Value > 3) then
    Result := 0
  else
    Result := Byte(Value);
end;

{ 0x52D7C4 }
procedure Sub_0052D7C4(var Value: TX64SIB);
begin
  Value.Scale := 0;
  Value.Index := 0;
  Value.Base := 0;
end;

{ 0x52D7D0 }
function Sub_0052D7D0(const Value: TX64SIB): Byte;
begin
  Result := Byte((Value.Scale shl 6) or (Value.Index shl 3) or Value.Base);
end;

end.
