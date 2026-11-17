library DsScopeFactoriesProbe;
uses C3DescriptorCore,DsScopeFactories;
var B:TScopeFactory;N:AnsiString;F:TFlags;K:Byte;T:C3DescriptorCore.TType;V:Variant;C:TClassFactory;D:TConstantFactory;P:TProgramFactory;Meta:TClass;
procedure Keep;
begin C:=B.NewClass(N,F,K,T);D:=B.NewConstant(N,F,T,V);P:=B.NewProgram(N,T,K);Meta:=TScopeFactory;Meta:=TClassFactory;Meta:=TConstantFactory;Meta:=TProgramFactory;end;
exports Keep;
begin end.
