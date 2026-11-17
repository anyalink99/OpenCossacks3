library Tx64CommandBufferProbe;
uses Tx64CommandBuffer, DsCodegen, CommandBufferLayout;
var Buffer, Source:TCommandBufferView; Command:TCommand; Index:Integer; Flag:Boolean; C:TClass;
procedure Keep;
begin Buffer.Grow(Index); Buffer.Clear; Buffer.AppendCommands(Source);
 Flag:=Buffer.InsertCommands(Index,Source); Flag:=Buffer.Append(Command); Flag:=Buffer.Put(Command,Index);
 C:=TCommandBufferView; C:=TMnemonicSignatureView;
 Index:=SizeCommand+SizeArgument+OffsetCommands+OffsetCount+OffsetNative0C+OffsetLeftKind+OffsetRightKind+OffsetCommandRight+OffsetCommandInstruction+OffsetCommandKind; end;
exports Keep;
begin end.
