unit GameUnit181;
{$I oc3.inc}

{ Register descriptors and register name tables of the script x86 code generator (native unit GameUnit181,
  code 0x51B288..0x51B46B, name tables 0x8F5ED0..0x8F612F). Ported from the disassembly of decomp/game-g/cossacks.exe.
  The records live only in memory while the script compiler emits code; they are never written to a file. }

interface

type
  { register operand: two bytes, both cleared by Sub_0051B298 }
  TX64Register = packed record
    Kind: Byte;                 { 00 }
    Index: Byte;                { 01 }
  end;
  PX64Register = ^TX64Register;

  TX64RegisterNames = array[0..7] of AnsiString;

const
  { typed constants, in image order (finalized in reverse order by 0x51B2A0) }
  X64RegNames8: TX64RegisterNames = ('AL', 'CL', 'DL', 'BL', 'AH/SPL', 'CH/BPL', 'DH/SIL', 'BH/DIL');   { 0x8F5ED0 }
  X64RegNames16: TX64RegisterNames = ('AX', 'CX', 'DX', 'BX', 'SP', 'BP', 'SI', 'DI');                 { 0x8F5EF0 }
  X64RegNames32: TX64RegisterNames = ('EAX', 'ECX', 'EDX', 'EBX', 'ESP', 'EBP', 'ESI', 'EDI');         { 0x8F5F10 }
  X64RegNames64: TX64RegisterNames = ('RAX', 'RCX', 'RDX', 'RBX', 'RSP', 'RBP', 'RSI', 'RDI');         { 0x8F5F30 }
  X64RegNamesMMX: TX64RegisterNames = ('MMX0', 'MMX1', 'MMX2', 'MMX3', 'MMX4', 'MMX5', 'MMX6', 'MMX7'); { 0x8F5F50 }
  X64RegNamesXMM: TX64RegisterNames = ('XMM0', 'XMM1', 'XMM2', 'XMM3', 'XMM4', 'XMM5', 'XMM6', 'XMM7'); { 0x8F5F70 }
  X64RegNamesSeg: TX64RegisterNames = ('ES', 'CS', 'SS', 'DS', 'FS', 'GS', '-', '-');                  { 0x8F5F90 }
  X64RegNamesCR: TX64RegisterNames = ('CR0', 'CR1', 'CR2', 'CR3', 'CR4', 'CR5', 'CR6', 'CR7');         { 0x8F5FB0 }
  X64RegNamesDR: TX64RegisterNames = ('DR0', 'DR1', 'DR2', 'DR3', 'DR4', 'DR5', 'DR6', 'DR7');         { 0x8F5FD0 }
  X64RegNames8X: TX64RegisterNames = ('R8B', 'R9B', 'R10B', 'R11B', 'R12B', 'R13B', 'R14B', 'R15B');   { 0x8F5FF0 }
  X64RegNames16X: TX64RegisterNames = ('R8W', 'R9W', 'R10W', 'R11W', 'R12W', 'R13W', 'R14W', 'R15W');  { 0x8F6010 }
  X64RegNames32X: TX64RegisterNames = ('R8D', 'R9D', 'R10D', 'R11D', 'R12D', 'R13D', 'R14D', 'R15D');  { 0x8F6030 }
  X64RegNames64X: TX64RegisterNames = ('R8', 'R9', 'R10', 'R11', 'R12', 'R13', 'R14', 'R15');          { 0x8F6050 }
  X64RegNamesMMXX: TX64RegisterNames = ('MMX0', 'MMX1', 'MMX2', 'MMX3', 'MMX4', 'MMX5', 'MMX6', 'MMX7'); { 0x8F6070 }
  X64RegNamesXMMX: TX64RegisterNames = ('XMM8', 'XMM9', 'XMM10', 'XMM11', 'XMM12', 'XMM13', 'XMM14', 'XMM15'); { 0x8F6090 }
  X64RegNamesSegX: TX64RegisterNames = ('ES', 'CS', 'SS', 'DS', 'FS', 'GS', '-', '-');                 { 0x8F60B0 }
  X64RegNamesCRX: TX64RegisterNames = ('CR8', 'CR9', 'CR10', 'CR11', 'CR12', 'CR13', 'CR14', 'CR15');  { 0x8F60D0 }
  X64RegNamesDRX: TX64RegisterNames = ('DR8', 'DR9', 'DR10', 'DR11', 'DR12', 'DR13', 'DR14', 'DR15');  { 0x8F60F0 }
  X64RegNamesST: TX64RegisterNames = ('ST0', 'ST1', 'ST2', 'ST3', 'ST4', 'ST5', 'ST6', 'ST7');         { 0x8F6110 }

function Sub_0051B288(A: Cardinal): Cardinal;            { low 7 bits }
function Sub_0051B28C(A: Integer): Integer;              { register index, 0 when outside 0..7 }
procedure Sub_0051B298(var Reg: TX64Register);           { ClearRegister }

implementation

{ 0x51B288 }
function Sub_0051B288(A: Cardinal): Cardinal;
begin
  Result := A and $7F;
end;

{ 0x51B28C }
function Sub_0051B28C(A: Integer): Integer;
begin
  if (A < 0) or (A > 7) then
    Result := 0
  else
    Result := A;
end;

{ 0x51B298 }
procedure Sub_0051B298(var Reg: TX64Register);
begin
  Reg.Kind := 0;
  Reg.Index := 0;
end;

end.
