unit X64_Argument;
{$I oc3.inc}

{ Operand ("argument") records of the script x86 code generator (native unit X64_Argument, code 0x51B584..0x51B608).
  Ported from this repository's decomp/ recovery and the disassembly of decomp/game-g/cossacks.exe. The records
  live only in memory while the script compiler emits code; they are never written to a file. }

interface

uses
  GameUnit181, X64_Memory, X64_Immediate;

type
  { operand of an emitted instruction (packed, $19 bytes in the original) }
  TX64Argument = packed record
    Kind: Byte;                 { 00 }
    Width: Byte;                { 01 }
    Reg: TX64Register;          { 02  cleared by GameUnit181.Sub_0051B298 }
    Memory: TX64Memory;         { 04  cleared by X64_Memory.Sub_0051B52C }
    Immediate: TScalar32;       { 0D  cleared by X64_Immediate.Sub_0051B4CC }
    Reserved11: array[0..2] of Byte;
    Symbol: Pointer;            { 14 }
    Fixup: Byte;                { 18 }
  end;
  PX64Argument = ^TX64Argument;

  { six-byte operand descriptor cleared by Sub_0051B5B0 (byte 3 is left untouched) }
  TX64ArgumentInfo = packed record
    F0, F1, F2, F3, F4, F5: Byte;
  end;

procedure Sub_0051B584(var Arg: TX64Argument; Kind: Byte);   { ClearArgument }
procedure Sub_0051B5B0(var Info: TX64ArgumentInfo);

implementation

const
  ArgumentInfoDefault: Byte = 0;   { typed constant at 0x0051B5CC }

procedure Sub_0051B584(var Arg: TX64Argument; Kind: Byte);
begin
  Arg.Kind := Kind;
  Arg.Width := 0;
  Arg.Symbol := nil;
  Arg.Fixup := 0;
  Sub_0051B298(Arg.Reg);
  Sub_0051B52C(Arg.Memory);
  Sub_0051B4CC(Arg.Immediate);
end;

procedure Sub_0051B5B0(var Info: TX64ArgumentInfo);
begin
  Info.F0 := 0;
  Info.F1 := 0;
  Info.F2 := 0;
  Info.F4 := 0;
  Info.F5 := ArgumentInfoDefault;
end;

end.
