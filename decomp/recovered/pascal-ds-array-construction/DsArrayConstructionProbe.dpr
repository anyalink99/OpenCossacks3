library DsArrayConstructionProbe;
uses C3DescriptorCore,DsArrayConstruction,ArrayConstructionLayout;
var A:TArrayFactory;N:AnsiString;F:TFlags;O:TBase;L,H:Integer;E:C3DescriptorCore.TType;K:TClass;Z:Integer;EP:PElementType;
procedure Keep;
begin A:=TArrayFactory.CreateArray(N,F,O,L,H,E);K:=TArrayFactory;Z:=SizeFlags+OffsetName+OffsetOwner+OffsetFlags+OffsetKind+OffsetLow+OffsetHigh+OffsetElement;EP:=TypedElementCell;end;
exports Keep;
begin end.
