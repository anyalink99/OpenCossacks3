unit Tx64CommandBuffer;
interface
uses DsCodegen;
{$A8}{$R-}{$Q-}
type
 TCommandArray = array of TCommand;
 TMnemonicSignatureView = class
  Native04: array[0..8] of Byte;
  LeftKind: Byte;
  Native0E: array[0..4] of Byte;
  RightKind: Byte;
 end;
 TCommandBufferView = class
  Commands: TCommandArray;
  Count, Native0C: Integer;
  procedure Grow(Requested: Integer);
  procedure Clear;
  procedure AppendCommands(Source: TCommandBufferView);
  function InsertCommands(Index: Integer; Source: TCommandBufferView): Boolean;
  function Append(const Command: TCommand): Boolean;
  function Put(const Command: TCommand; Index: Integer): Boolean;
 end;
implementation
procedure TCommandBufferView.Grow(Requested: Integer);
begin
 if High(Commands)<=Requested then SetLength(Commands,Requested+$200);
end;
procedure TCommandBufferView.Clear;
begin Count:=0; end;
procedure TCommandBufferView.AppendCommands(Source: TCommandBufferView);
begin InsertCommands(Count,Source); end;
function TCommandBufferView.InsertCommands(Index: Integer; Source: TCommandBufferView): Boolean;
begin
 Result:=False;
 if(Source<>nil)and(Index<=Count)then begin
  Grow(Count+Source.Count);
  if Index<Count then
   Move(Commands[Index],Commands[Index+Source.Count],(Count-Index)*SizeOf(TCommand));
  if Source.Commands<>nil then
   Move(Source.Commands[0],Commands[Index],Source.Count*SizeOf(TCommand));
  Inc(Count,Source.Count); Result:=True;
 end;
end;
function TCommandBufferView.Append(const Command: TCommand): Boolean;
begin
 Result:=False;
 if Command.Instruction<>nil then begin
  if TMnemonicSignatureView(Command.Instruction).LeftKind<>Command.Left.Kind then Exit;
  if TMnemonicSignatureView(Command.Instruction).RightKind<>Command.Right.Kind then Exit;
 end else if Command.Kind=0 then Exit;
 if Count>=High(Commands)then Grow(Count+1);
 Inc(Count);
 if Put(Command,Count-1)then Result:=True;
end;
function TCommandBufferView.Put(const Command: TCommand; Index: Integer): Boolean;
begin
 Result:=False;
 if(Index>=0)and(Index<Count)then begin Commands[Index]:=Command; Result:=True; end;
end;
end.
