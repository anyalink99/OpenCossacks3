library DsBlockScopeProbe;
uses DsBlockScope,C3DescriptorCore,BlockScopeLayout;
var B,C:TProgramBlock;P:TCompileType;V:TBase;I:Integer;K:TClass;S:Integer;PC:PCompileType;
procedure Keep;
begin B:=TProgramBlock.CreateBlock(V,P);B.Notify(0,V);C:=B.NewChild;C:=B.ChildAt(I);K:=TProgramBlock;B:=TProgramBlock.Create('',[],V);B.Free;S:=SizeFlags+OffsetName+OffsetOwner+OffsetFlags+OffsetMembers+OffsetChildren+OffsetProgram;PC:=TypedProgramCell;end;
exports Keep;
begin end.
