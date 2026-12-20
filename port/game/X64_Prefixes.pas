unit X64_Prefixes;
{$I oc3.inc}

{ Encoder state of one instruction of the script x86 code generator (native unit X64_Prefixes, code
  0x52D820..0x52D8B8). Ported from the disassembly of decomp/game-g/cossacks.exe. Memory-only data. }

interface

uses X64_Immediate, X64_Instruction, X64_SIB;

type
  { encoder state ($24 bytes; same layout as the state held by TX64_InstrStream at +$2C) }
  TX64EncodeState = packed record
    Prefixes: Word;             { 00  bit 0: $66, bit 1: $67 }
    PrefixByte: Byte;           { 02 }
    Opcode: Byte;               { 03 }
    ModRM: TX64ModRM;           { 04 }
    SIB: TX64SIB;               { 07 }
    Displacement: TScalar32;    { 0A }
    Immediate: TScalar32;       { 0E }
    Flags: Word;                { 12 }
    DispFixup: Byte;            { 14 }
    Reserved15: array[0..2] of Byte;
    DispSymbol: Pointer;        { 18 }
    ImmFixup: Byte;             { 1C }
    Reserved1D: array[0..2] of Byte;
    ImmSymbol: Pointer;         { 20 }
  end;

procedure Sub_0052D820(var Value: TX64EncodeState);   { clear }

implementation

{ 0x52D820: the empty-set constant at 0x52D87C is a zero word }
procedure Sub_0052D820(var Value: TX64EncodeState);
begin
  Value.Flags := 0;
  Value.Prefixes := 0;
  Value.PrefixByte := 0;
  Value.Opcode := 0;
  Sub_0052137C(Value.ModRM);
  Sub_0052D7C4(Value.SIB);
  Sub_0051B4CC(Value.Displacement);
  Sub_0051B4CC(Value.Immediate);
  Value.Flags := 0;
  Value.DispFixup := 0;
  Value.DispSymbol := nil;
  Value.ImmFixup := 0;
  Value.ImmSymbol := nil;
end;

end.
