library DsArraySupportProbe;
uses C3DescriptorCore,DsArraySupport,ArraySupportLayout;
var A:TArraySupport;N,S:AnsiString;F:TFlags;O:TBase;K:TClass;Z:Integer;EP:PElementType;
procedure Keep;
begin A:=TArraySupport.Create(N,F,O);S:=A.TypeText;A.Prepare;K:=TArraySupport;Z:=SizeFlags+OffsetName+OffsetOwner+OffsetFlags+OffsetKind+OffsetLow+OffsetHigh+OffsetElement;EP:=TypedElementCell;end;
exports Keep;
begin end.
