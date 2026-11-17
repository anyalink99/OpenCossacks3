unit ClassFactoryLayout;
interface
uses C3DescriptorCore,DsScopeFactories;
{$T+}
type PCompileType=^TCompileType;
function SizeFlags:Integer;
function SizeKind:Integer;
function OffsetScopeFlags:Integer;
function OffsetScopeProgram:Integer;
function OffsetClassName:Integer;
function OffsetClassFlags:Integer;
function OffsetClassReturn:Integer;
function TypedProgramCell:PCompileType;
implementation
function SizeFlags:Integer;begin Result:=SizeOf(TFlags);end;
function SizeKind:Integer;begin Result:=SizeOf(Byte);end;
function OffsetScopeFlags:Integer;var P:TScopeFactory;begin P:=nil;Result:=Integer(@P.Flags);end;
function OffsetScopeProgram:Integer;var P:TScopeFactory;begin P:=nil;Result:=Integer(@P.ProgramObject);end;
function OffsetClassName:Integer;var P:TClassFactory;begin P:=nil;Result:=Integer(@P.Name);end;
function OffsetClassFlags:Integer;var P:TClassFactory;begin P:=nil;Result:=Integer(@P.Flags);end;
function OffsetClassReturn:Integer;var P:TClassFactory;begin P:=nil;Result:=Integer(@P.ReturnType);end;
function TypedProgramCell:PCompileType;var P:TScopeFactory;begin P:=nil;Result:=@P.ProgramObject;end;
end.
