library DsBlockDeclarationsProbe;
uses Types,DsBlockDeclarations,C3DescriptorCore,C3TailDescriptors,BlockDeclarationsLayout;
var B:TDeclarationBlock;A:TArrayDeclarationFactory;V:TVariableTail;N:AnsiString;F:TFlags;L,H:Integer;T:C3DescriptorCore.TType;P:TPoint;K:TClass;Z:Integer;EC:PElementType;PC:PSourcePoint;
procedure Keep;
begin A:=B.GetOrCreateArray(N,F,L,H,T);V:=B.NewVariable(N,F,T,L,P);K:=TArrayDeclarationFactory;K:=TVariableTail;K:=TDeclarationBlock;Z:=SizePoint+SizeFlags+OffsetScopeFlags+OffsetArrayKind+OffsetArrayLow+OffsetArrayHigh+OffsetArrayElement+OffsetVariableType+OffsetVariableTag+OffsetVariablePosition;EC:=TypedElementCell;PC:=TypedPositionCell;end;
exports Keep;
begin end.
