unit x64_Command;
{ Companion of the x64_InstrStream source revision: the parent command list of the instruction stream.
  Real unit and type names from the native RTTI (unit x64_Command, TX64_Commands, TX64_CommandsArray of 57-byte
  elements, InitTable field at +4); the element's fields are the accepted script-diagnostics view TCommand
  (DsCodegen) with descriptive names. Compiled for the layout only: nothing here is installed. }
interface
{$A8}{$R-}{$Q-}
type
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
 TX64_Commands = class
  FCommands: TX64_CommandsArray;
  FCount, FCapacity: Integer;
 end;
implementation
end.
