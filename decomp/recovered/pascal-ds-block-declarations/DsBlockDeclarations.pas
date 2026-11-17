unit DsBlockDeclarations;
interface
uses SysUtils,Types,C3DescriptorCore,C3TypeDescriptors,C3TailDescriptors,C3SchemaState,C3ScriptArchive;
{$A8}{$R-}{$Q-}
type
 TArrayDeclarationFactory=class(C3DescriptorCore.TType)
  LowBound,HighBound:Integer;
  ElementType:C3DescriptorCore.TType;
  constructor CreateArray(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;ALow,AHigh:Integer;AElement:C3DescriptorCore.TType);
 end;
 { Borrowed104-byte block view. Only Flags and the declared native slots are
   used here; inherited descriptor variant tails are not block-owned fields. }
 TDeclarationBlock=class(TDescriptor)
  Native44:array[0..35]of Byte;
  procedure Slot28;virtual;abstract;
  procedure Slot2C;virtual;abstract;
  procedure Slot30;virtual;abstract;
  procedure AttachVariable(Value:TVariableTail);virtual;abstract;
  function GetOrCreateArray(const AName:AnsiString;AFlags:TFlags;ALow,AHigh:Integer;AElement:C3DescriptorCore.TType):TArrayDeclarationFactory;
  function NewVariable(const AName:AnsiString;AFlags:TFlags;AType:C3DescriptorCore.TType;ATag:Integer;APosition:TPoint):TVariableTail;
 end;
implementation
function TDeclarationBlock.GetOrCreateArray(const AName:AnsiString;AFlags:TFlags;ALow,AHigh:Integer;AElement:C3DescriptorCore.TType):TArrayDeclarationFactory;
var Value:TArrayDeclarationFactory;GeneratedName:AnsiString;
begin
 if AName<>''then Value:=TArrayDeclarationFactory(C3ScriptArchive.FindType(C3ScriptArchive.TTypeView(Self),AName))
 else begin
  GeneratedName:=C3SchemaState.ArraySymbolName(ALow,AHigh,C3SchemaState.TTypeView(AElement),'');
  Value:=TArrayDeclarationFactory(C3ScriptArchive.FindType(C3ScriptArchive.TTypeView(Self),GeneratedName));
 end;
 if(Value=nil)or(Value.Kind<>6)or(Value.ElementType<>AElement)or(Value.LowBound<>ALow)or(Value.HighBound<>AHigh)then begin
  Value:=TArrayDeclarationFactory.CreateArray(AName,AFlags,TBase(Self),ALow,AHigh,AElement);
  if Value<>nil then AddType(TDescriptor(Value));
 end;
 Result:=Value;
end;
function TDeclarationBlock.NewVariable(const AName:AnsiString;AFlags:TFlags;AType:C3DescriptorCore.TType;ATag:Integer;APosition:TPoint):TVariableTail;
begin
 Result:=nil;
 if not(2 in Flags)and(C3TypeDescriptors.FindAny(Self,AName)=nil)and(AType<>nil)then begin
  AFlags:=AFlags-[3,5,8];
  Result:=TVariableTail.CreateTail(AName,AFlags+[10],TBase(Self),AType,ATag,APosition);
  if Result<>nil then AttachVariable(Result);
 end;
end;
constructor TArrayDeclarationFactory.CreateArray(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;ALow,AHigh:Integer;AElement:C3DescriptorCore.TType);
begin raise Exception.Create('retained native array-type factory');end;
end.
