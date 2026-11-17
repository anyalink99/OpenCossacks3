unit DsClassProgramConstruction;
interface
uses C3DescriptorCore,DsBlockScope;
{$A8}{$R-}{$Q-}
type
 TClassConstructor=class(TCompileType)
  ClassKind:Byte;
  Native61:array[0..2]of Byte;
  Native64,Native68:Pointer;
  constructor CreateClass(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AKind:Byte;AContext:Pointer);
 end;
 TProgramConstructor=class(TCompileType)
  Native60:Pointer;
  RootBlock,CurrentBlock:TProgramBlock;
  ParentProgram:TCompileType;
  Native70:array[0..7]of Byte;
  FrameSize,ArgumentSize:Integer;
  constructor CreateProgram(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AReturn:C3DescriptorCore.TType;AKind:Byte;AProgram:TCompileType);
 end;
implementation
constructor TClassConstructor.CreateClass(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AKind:Byte;AContext:Pointer);
begin
 inherited CreateFunction(AName,AFlags,AOwner,nil,0);
 ClassKind:=AKind;
end;
constructor TProgramConstructor.CreateProgram(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AReturn:C3DescriptorCore.TType;AKind:Byte;AProgram:TCompileType);
begin
 if 6 in AFlags then Exclude(AFlags,7);
 ParentProgram:=AProgram;
 inherited CreateFunction(AName,AFlags,AOwner,AReturn,AKind);
end;
end.
