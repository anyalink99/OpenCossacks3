unit CommandCopies;
interface
{$A8}{$R-}{$Q-}
type
 TOperand = packed object Kind: Byte; Rest: array[1..24] of Byte; end;
 PInstruction = ^TInstruction;
 TInstruction = packed record
   Native00: array[0..12] of Byte;
   LeftKind: Byte;
   Native0E: array[0..4] of Byte;
   RightKind: Byte;
 end;
 TCommand = packed object
   Left, Right: TOperand;
   Native32: Word;
   Instruction: PInstruction;
   Kind: Byte;
 end;
 TCommands = array of TCommand;
 { Borrowed native view. No source VMT or allocation is installed. }
 TCommandStreamView = class
   Commands: TCommands;
   Count, Capacity: Integer;
   function SetCommand(const Command: TCommand; Index: Integer): Boolean;
   function AppendCommand(const Command: TCommand): Boolean;
   procedure SetCapacityNative(Size: Integer);
 end;
implementation
uses SysUtils;
function TCommandStreamView.SetCommand(const Command: TCommand; Index: Integer): Boolean;
begin
 Result := False;
 if Index >= 0 then
   if Index < Count then begin Commands[Index] := Command; Result := True end;
end;
function TCommandStreamView.AppendCommand(const Command: TCommand): Boolean;
begin
 Result := False;
 if Command.Instruction <> nil then begin
   if Command.Instruction.LeftKind <> Command.Left.Kind then Exit;
   if Command.Instruction.RightKind <> Command.Right.Kind then Exit;
 end else if Command.Kind = 0 then Exit;
 if High(Commands) <= Count then SetCapacityNative(Count + 1);
 Inc(Count);
 if SetCommand(Command, Count - 1) then Result := True;
end;
procedure TCommandStreamView.SetCapacityNative(Size: Integer);
begin raise Exception.Create('Uninstalled native boundary 0052914C'); end;
end.
