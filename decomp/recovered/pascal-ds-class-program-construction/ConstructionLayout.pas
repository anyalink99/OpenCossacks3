unit ConstructionLayout;
interface
uses C3DescriptorCore,DsClassProgramConstruction;
{$T+}
type PCompileType=^TCompileType;
function SizeFlags:Integer;
function SizeKind:Integer;
function OffsetClassKind:Integer;
function OffsetRoot:Integer;
function OffsetCurrent:Integer;
function OffsetParent:Integer;
function OffsetFrameSize:Integer;
function OffsetArgumentSize:Integer;
function TypedParentCell:PCompileType;
function TypedKindCell:PByte;
implementation
function SizeFlags:Integer;begin Result:=SizeOf(TFlags);end;
function SizeKind:Integer;begin Result:=SizeOf(Byte);end;
function OffsetClassKind:Integer;var P:TClassConstructor;begin P:=nil;Result:=Integer(@P.ClassKind);end;
function OffsetRoot:Integer;var P:TProgramConstructor;begin P:=nil;Result:=Integer(@P.RootBlock);end;
function OffsetCurrent:Integer;var P:TProgramConstructor;begin P:=nil;Result:=Integer(@P.CurrentBlock);end;
function OffsetParent:Integer;var P:TProgramConstructor;begin P:=nil;Result:=Integer(@P.ParentProgram);end;
function OffsetFrameSize:Integer;var P:TProgramConstructor;begin P:=nil;Result:=Integer(@P.FrameSize);end;
function OffsetArgumentSize:Integer;var P:TProgramConstructor;begin P:=nil;Result:=Integer(@P.ArgumentSize);end;
function TypedParentCell:PCompileType;var P:TProgramConstructor;begin P:=nil;Result:=@P.ParentProgram;end;
function TypedKindCell:PByte;var P:TClassConstructor;begin P:=nil;Result:=@P.ClassKind;end;
end.
