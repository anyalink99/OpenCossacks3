library DsClassProgramConstructionProbe;
uses C3DescriptorCore,DsClassProgramConstruction,ConstructionLayout;
var N:AnsiString;F:TFlags;O:TBase;K:Byte;E:C3DescriptorCore.TType;P:TCompileType;Ctx:Pointer;C:TClassConstructor;R:TProgramConstructor;Meta:TClass;Z:Integer;PC:PCompileType;KC:PByte;
procedure Keep;
begin C:=TClassConstructor.CreateClass(N,F,O,K,Ctx);R:=TProgramConstructor.CreateProgram(N,F,O,E,K,P);Meta:=TClassConstructor;Meta:=TProgramConstructor;Z:=SizeFlags+SizeKind+OffsetClassKind+OffsetRoot+OffsetCurrent+OffsetParent+OffsetFrameSize+OffsetArgumentSize;PC:=TypedParentCell;KC:=TypedKindCell;end;
exports Keep;
begin end.
