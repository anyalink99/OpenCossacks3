unit ArraySupportLayout;
interface
uses C3DescriptorCore,DsArraySupport;
{$T+}
type TElementView=C3DescriptorCore.TType;PElementType=^TElementView;
function SizeFlags:Integer;
function OffsetName:Integer;
function OffsetOwner:Integer;
function OffsetFlags:Integer;
function OffsetKind:Integer;
function OffsetLow:Integer;
function OffsetHigh:Integer;
function OffsetElement:Integer;
function TypedElementCell:PElementType;
implementation
function SizeFlags:Integer;begin Result:=SizeOf(TFlags);end;
function OffsetName:Integer;var P:TArraySupport;begin P:=nil;Result:=Integer(@P.Name);end;
function OffsetOwner:Integer;var P:TArraySupport;begin P:=nil;Result:=Integer(@P.Owner);end;
function OffsetFlags:Integer;var P:TArraySupport;begin P:=nil;Result:=Integer(@P.Flags);end;
function OffsetKind:Integer;var P:TArraySupport;begin P:=nil;Result:=Integer(@P.Kind);end;
function OffsetLow:Integer;var P:TArraySupport;begin P:=nil;Result:=Integer(@P.LowBound);end;
function OffsetHigh:Integer;var P:TArraySupport;begin P:=nil;Result:=Integer(@P.HighBound);end;
function OffsetElement:Integer;var P:TArraySupport;begin P:=nil;Result:=Integer(@P.ElementType);end;
function TypedElementCell:PElementType;var P:TArraySupport;begin P:=nil;Result:=@P.ElementType;end;
end.
