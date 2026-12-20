unit X64_Memory;
{$I oc3.inc}

{ Memory operand records of the script x86 code generator (native unit X64_Memory, code 0x51B528..0x51B583).
  Ported from the disassembly of decomp/game-g/cossacks.exe. In-memory only, never written to a file. }

interface

uses
  GameUnit181, X64_Immediate;

type
  { memory operand, packed, 9 bytes (TX64Argument.Memory at 04, Immediate at 0D) }
  TX64Memory = packed record
    Base: TX64Register;         { 00 }
    Index: TX64Register;        { 02 }
    Scale: Byte;                { 04 }
    Displacement: TScalar32;    { 05 }
  end;
  PX64Memory = ^TX64Memory;

function Sub_0051B528(A: Cardinal): Cardinal;            { low 7 bits }
procedure Sub_0051B52C(var Mem: TX64Memory);             { ClearAddress }

implementation

{ 0x51B528 }
function Sub_0051B528(A: Cardinal): Cardinal;
begin
  Result := A and $7F;
end;

{ 0x51B52C }
procedure Sub_0051B52C(var Mem: TX64Memory);
begin
  Sub_0051B298(Mem.Base);
  Sub_0051B298(Mem.Index);
  Sub_0051B4CC(Mem.Displacement);
  Mem.Scale := 0;
end;

end.
