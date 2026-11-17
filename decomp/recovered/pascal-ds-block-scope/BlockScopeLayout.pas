unit BlockScopeLayout;
interface
uses C3DescriptorCore,DsBlockScope;
{$T+}
type PCompileType=^TCompileType;
function SizeFlags:Integer;
function OffsetName:Integer;
function OffsetOwner:Integer;
function OffsetFlags:Integer;
function OffsetMembers:Integer;
function OffsetChildren:Integer;
function OffsetProgram:Integer;
function TypedProgramCell:PCompileType;
implementation
function SizeFlags:Integer;begin Result:=SizeOf(TFlags);end;
function OffsetName:Integer;var P:TProgramBlock;begin P:=nil;Result:=Integer(@P.Name);end;
function OffsetOwner:Integer;var P:TProgramBlock;begin P:=nil;Result:=Integer(@P.Owner);end;
function OffsetFlags:Integer;var P:TProgramBlock;begin P:=nil;Result:=Integer(@P.Flags);end;
function OffsetMembers:Integer;var P:TProgramBlock;begin P:=nil;Result:=Integer(@P.Members);end;
function OffsetChildren:Integer;var P:TProgramBlock;begin P:=nil;Result:=Integer(@P.Children);end;
function OffsetProgram:Integer;var P:TProgramBlock;begin P:=nil;Result:=Integer(@P.ProgramObject);end;
function TypedProgramCell:PCompileType;var P:TProgramBlock;begin P:=nil;Result:=@P.ProgramObject;end;
end.
