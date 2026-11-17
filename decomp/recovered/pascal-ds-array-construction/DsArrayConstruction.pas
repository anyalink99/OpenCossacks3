unit DsArrayConstruction;
interface
uses C3DescriptorCore,C3SchemaState;
{$A8}{$R-}{$Q-}
type TArrayFactory=class(C3DescriptorCore.TType)
 LowBound,HighBound:Integer;
 ElementType:C3DescriptorCore.TType;
 constructor CreateArray(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;ALow,AHigh:Integer;AElement:C3DescriptorCore.TType);
end;
implementation
constructor TArrayFactory.CreateArray(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;ALow,AHigh:Integer;AElement:C3DescriptorCore.TType);
var NameValue:AnsiString;
begin
 if AName=''then NameValue:=C3SchemaState.ArraySymbolName(ALow,AHigh,C3SchemaState.TTypeView(AElement),'')else NameValue:=AName;
 inherited CreateTyped(NameValue,AFlags,AOwner,0,0,6,nil);
 LowBound:=ALow;HighBound:=AHigh;ElementType:=AElement;
 if 2 in ElementType.Flags then Prepare;
end;
end.
