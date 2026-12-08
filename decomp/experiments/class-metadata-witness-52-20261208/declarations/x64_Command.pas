unit x64_Command;

{ Classes of the native unit x64_Command declared by the forty-third class witness route (class-metadata-witness-43,
  META15W). TX64_Commands: unit from the TypeInfo records of its IDR segment (Q-META12-1). }

interface

type
  { The 57-byte command record (TX64_CommandsArray element size 57, native TypeInfo 0x528EF8): members of the
    accepted x64_InstrStream source revision (x64_Command.pas; the accepted script-diagnostics view TCommand). }
  TX64_Register = packed record Kind, Index: Byte; end;
  TX64_Immediate = packed record Value: Integer; Tail: array[0..2] of Byte; end;
  TX64_Memory = packed record Base, Index: TX64_Register; Scale: Byte; Displacement: Integer; end;
  TX64_Argument = packed record
    Kind, Width: Byte;
    Reg: TX64_Register;
    Memory: TX64_Memory;
    Immediate: TX64_Immediate;
    Symbol: Pointer;
    Fixup: Byte;
  end;
  TX64_Command = packed record
    Left, Right: TX64_Argument;
    Flags: Word;
    Instruction: Pointer;
    Kind: Byte;
  end;
  TX64_CommandsArray = array of TX64_Command;

  { Forty-third route (class-metadata-witness-43, META15W): the command list of the x64 assembler; descriptive names. }
  TX64_Commands = class(TObject)
  private
    FCommands: TX64_CommandsArray;               { 04 }
    FCount: Integer;                             { 08 }
    FNestingDepth: Integer;                      { 0C }
  end;

implementation

end.
