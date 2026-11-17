unit DsScopeFactories;
interface
uses SysUtils,Variants,C3DescriptorCore,C3TypeDescriptors,DsBlockScope;
{$A8}{$R-}{$Q-}
type
 TClassFactory=class(TCompileType)
  Native60:array[0..11]of Byte;
  constructor CreateClass(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AKind:Byte;AParent:C3DescriptorCore.TType);
 end;
 TConstantFactory=class(C3DescriptorCore.TConstant)
  constructor CreateConstant(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AType:C3DescriptorCore.TType;const AValue:Variant);
 end;
 TProgramFactory=class(TCompileType)
  Native60:Pointer;
  RootBlock,CurrentBlock:TProgramBlock;
  ParentProgram:TCompileType;
  Native70:array[0..7]of Byte;
  FrameSize,ArgumentSize:Integer;
  constructor CreateProgram(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AReturn:C3DescriptorCore.TType;AKind:Byte;AProgram:TCompileType);
 end;
 TScopeFactory=class(TProgramBlock)
  function NewClass(const AName:AnsiString;AFlags:TFlags;AKind:Byte;AParent:C3DescriptorCore.TType):TClassFactory;
  function NewConstant(const AName:AnsiString;AFlags:TFlags;AType:C3DescriptorCore.TType;AValue:Variant):TConstantFactory;
  function NewProgram(const AName:AnsiString;AReturn:C3DescriptorCore.TType;AKind:Byte):TProgramFactory;
 end;
implementation
function TScopeFactory.NewClass(const AName:AnsiString;AFlags:TFlags;AKind:Byte;AParent:C3DescriptorCore.TType):TClassFactory;
begin
 Result:=nil;
 if(AName<>'')and(C3TypeDescriptors.FindAny(TDescriptor(Self),AName)<>nil)then Exit;
 Result:=TClassFactory.CreateClass(AName,AFlags,Self,AKind,AParent);
 if Result<>nil then TDescriptor(Self).AddType(TDescriptor(Result));
end;
function TScopeFactory.NewConstant(const AName:AnsiString;AFlags:TFlags;AType:C3DescriptorCore.TType;AValue:Variant):TConstantFactory;
begin
 Result:=nil;
 if(AType<>nil)and not(2 in Flags)and((AName='')or(C3TypeDescriptors.FindAny(TDescriptor(Self),AName)=nil))then begin
  Result:=TConstantFactory.CreateConstant(AName,AFlags,Self,AType,AValue);
  if Result<>nil then TDescriptor(Self).AddConstant(TDescriptor(Result));
 end;
end;
function TScopeFactory.NewProgram(const AName:AnsiString;AReturn:C3DescriptorCore.TType;AKind:Byte):TProgramFactory;
var Value:TProgramFactory;
begin
 Result:=nil;
 if not(2 in Flags)and(C3TypeDescriptors.FindAny(TDescriptor(Self),AName)=nil)and not(AKind in[3,4])and((AKind<>1)or(AReturn<>nil))then begin
  Value:=TProgramFactory.CreateProgram(AName,[7],Self,AReturn,AKind,ProgramObject);
  if Value<>nil then TDescriptor(Self).AddFunction(TDescriptor(Value));
  Result:=Value;
 end;
end;
constructor TClassFactory.CreateClass(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AKind:Byte;AParent:C3DescriptorCore.TType);
begin raise Exception.Create('retained native class factory');end;
constructor TConstantFactory.CreateConstant(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AType:C3DescriptorCore.TType;const AValue:Variant);
begin raise Exception.Create('retained native constant factory');end;
constructor TProgramFactory.CreateProgram(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AReturn:C3DescriptorCore.TType;AKind:Byte;AProgram:TCompileType);
begin raise Exception.Create('retained native program factory');end;
end.
