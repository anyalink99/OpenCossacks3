unit X64_Instruction;
{$I oc3.inc}

{ ModRM byte of the script x86 code generator (native unit X64_Instruction, code 0x52137C..0x5213D8).
  Ported from the disassembly of decomp/game-g/cossacks.exe. Memory-only data. }

interface

type
  { ModRM fields (3 bytes, packed into one byte by Sub_00521388) }
  TX64ModRM = packed record
    Mode: Byte;                 { 00 }
    Reg: Byte;                  { 01 }
    RM: Byte;                   { 02 }
  end;
  PX64ModRM = ^TX64ModRM;

procedure Sub_0052137C(var Value: TX64ModRM);          { clear }
function Sub_00521388(const Value: TX64ModRM): Byte;   { Mode shl 6 or Reg shl 3 or RM }

implementation

{ 0x52137C }
procedure Sub_0052137C(var Value: TX64ModRM);
begin
  Value.Mode := 0;
  Value.Reg := 0;
  Value.RM := 0;
end;

{ 0x521388 }
function Sub_00521388(const Value: TX64ModRM): Byte;
begin
  Result := Byte((Value.Mode shl 6) or (Value.Reg shl 3) or Value.RM);
end;

end.
