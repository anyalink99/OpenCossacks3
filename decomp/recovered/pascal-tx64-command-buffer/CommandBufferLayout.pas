unit CommandBufferLayout;
interface
uses Tx64CommandBuffer, DsCodegen;
function SizeCommand:Integer;
function SizeArgument:Integer;
function OffsetCommands:Integer;
function OffsetCount:Integer;
function OffsetNative0C:Integer;
function OffsetLeftKind:Integer;
function OffsetRightKind:Integer;
function OffsetCommandRight:Integer;
function OffsetCommandInstruction:Integer;
function OffsetCommandKind:Integer;
implementation
function SizeCommand:Integer; begin Result:=SizeOf(TCommand); end;
function SizeArgument:Integer; begin Result:=SizeOf(TArgument); end;
function OffsetCommands:Integer; var P:TCommandBufferView; begin P:=nil; Result:=Integer(@P.Commands); end;
function OffsetCount:Integer; var P:TCommandBufferView; begin P:=nil; Result:=Integer(@P.Count); end;
function OffsetNative0C:Integer; var P:TCommandBufferView; begin P:=nil; Result:=Integer(@P.Native0C); end;
function OffsetLeftKind:Integer; var P:TMnemonicSignatureView; begin P:=nil; Result:=Integer(@P.LeftKind); end;
function OffsetRightKind:Integer; var P:TMnemonicSignatureView; begin P:=nil; Result:=Integer(@P.RightKind); end;
function OffsetCommandRight:Integer; var P:^TCommand; begin P:=nil; Result:=Integer(@P.Right); end;
function OffsetCommandInstruction:Integer; var P:^TCommand; begin P:=nil; Result:=Integer(@P.Instruction); end;
function OffsetCommandKind:Integer; var P:^TCommand; begin P:=nil; Result:=Integer(@P.Kind); end;
end.
