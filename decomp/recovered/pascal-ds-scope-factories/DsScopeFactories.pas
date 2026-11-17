unit DsScopeFactories;
interface
uses SysUtils,C3DescriptorCore,C3TypeDescriptors,DsBlockScope;
{$A8}{$R-}{$Q-}
type
 TClassFactory=class(TCompileType)
  Native60:array[0..11]of Byte;
  constructor CreateClass(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AKind:Byte;AParent:C3DescriptorCore.TType);
 end;
 TScopeFactory=class(TProgramBlock)
  function NewClass(const AName:AnsiString;AFlags:TFlags;AKind:Byte;AParent:C3DescriptorCore.TType):TClassFactory;

 end;
implementation
function TScopeFactory.NewClass(const AName:AnsiString;AFlags:TFlags;AKind:Byte;AParent:C3DescriptorCore.TType):TClassFactory;
begin
 Result:=nil;
 if(AName<>'')and(C3TypeDescriptors.FindAny(TDescriptor(Self),AName)<>nil)then Exit;
 Result:=TClassFactory.CreateClass(AName,AFlags,Self,AKind,AParent);
 if Result<>nil then TDescriptor(Self).AddType(TDescriptor(Result));
end;
constructor TClassFactory.CreateClass(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AKind:Byte;AParent:C3DescriptorCore.TType);
begin raise Exception.Create('retained native class factory');end;
end.
