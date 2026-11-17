library DsScopeFactoriesProbe;
uses C3DescriptorCore,DsScopeFactories,ClassFactoryLayout;
var B:TScopeFactory;N:AnsiString;F:TFlags;K:Byte;T:C3DescriptorCore.TType;C:TClassFactory;Meta:TClass;Z:Integer;PC:PCompileType;
procedure Keep;
begin C:=B.NewClass(N,F,K,T);Meta:=TScopeFactory;Meta:=TClassFactory;Z:=SizeFlags+SizeKind+OffsetScopeFlags+OffsetScopeProgram+OffsetClassName+OffsetClassFlags+OffsetClassReturn;PC:=TypedProgramCell;end;
exports Keep;
begin end.
