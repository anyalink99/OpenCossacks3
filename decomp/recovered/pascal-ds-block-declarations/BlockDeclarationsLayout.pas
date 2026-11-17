unit BlockDeclarationsLayout;
interface
uses Types,C3DescriptorCore,C3TailDescriptors,DsBlockDeclarations;
{$T+}
type TElementView=C3DescriptorCore.TType;PElementType=^TElementView;PSourcePoint=^TPoint;
function SizePoint:Integer;
function SizeFlags:Integer;
function OffsetScopeFlags:Integer;
function OffsetArrayKind:Integer;
function OffsetArrayLow:Integer;
function OffsetArrayHigh:Integer;
function OffsetArrayElement:Integer;
function OffsetVariableType:Integer;
function OffsetVariableTag:Integer;
function OffsetVariablePosition:Integer;
function TypedElementCell:PElementType;
function TypedPositionCell:PSourcePoint;
implementation
function SizePoint:Integer;begin Result:=SizeOf(TPoint);end;
function SizeFlags:Integer;begin Result:=SizeOf(TFlags);end;
function OffsetScopeFlags:Integer;var P:TDeclarationBlock;begin P:=nil;Result:=Integer(@P.Flags);end;
function OffsetArrayKind:Integer;var P:TArrayDeclarationFactory;begin P:=nil;Result:=Integer(@P.Kind);end;
function OffsetArrayLow:Integer;var P:TArrayDeclarationFactory;begin P:=nil;Result:=Integer(@P.LowBound);end;
function OffsetArrayHigh:Integer;var P:TArrayDeclarationFactory;begin P:=nil;Result:=Integer(@P.HighBound);end;
function OffsetArrayElement:Integer;var P:TArrayDeclarationFactory;begin P:=nil;Result:=Integer(@P.ElementType);end;
function OffsetVariableType:Integer;var P:TVariableTail;begin P:=nil;Result:=Integer(@P.ValueType);end;
function OffsetVariableTag:Integer;var P:TVariableTail;begin P:=nil;Result:=Integer(@P.Tag);end;
function OffsetVariablePosition:Integer;var P:TVariableTail;begin P:=nil;Result:=Integer(@P.Position);end;
function TypedElementCell:PElementType;var P:TArrayDeclarationFactory;begin P:=nil;Result:=@P.ElementType;end;
function TypedPositionCell:PSourcePoint;var P:TVariableTail;begin P:=nil;Result:=@P.Position;end;
end.
