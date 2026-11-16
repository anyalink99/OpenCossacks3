library CommandCopiesProbe;
uses CommandCopies;
procedure Retain(Stream: TCommandStreamView; const Command: TCommand);
begin Stream.SetCommand(Command, 0); Stream.AppendCommand(Command); end;
exports Retain;
begin
end.
