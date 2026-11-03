unit C3TailDescriptors;
interface
uses Classes,SysUtils,Types,C3DescriptorCore;
type
 TConstantTail=class(TConstant)
  procedure SetValueTail(const Value:Variant);
 end;
 TVariableTail=class(TVariable)
  constructor CreateTail(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AType:TType;ATag:Integer;APosition:TPoint);
 end;
implementation
procedure TConstantTail.SetValueTail(const Value:Variant);
begin IntegerValue:=0;FloatValue:=0;BooleanValue:=False;TextValue:=Value;VariantValue:=Value;
 if ValueType.Kind=2 then begin IntegerValue:=Value;FloatValue:=IntegerValue;BooleanValue:=IntegerValue<>0;end
 else if ValueType.Kind=3 then begin FloatValue:=Value;IntegerValue:=Round(FloatValue);BooleanValue:=IntegerValue<>0;end
 else if ValueType.Kind=5 then BooleanValue:=Value=True;
end;
constructor TVariableTail.CreateTail(const AName:AnsiString;AFlags:TFlags;AOwner:TBase;AType:TType;ATag:Integer;APosition:TPoint);
begin inherited CreateValue(AName,AFlags,AOwner,AType);Position:=APosition;if 4 in Flags then Tag:=ATag+1 else Tag:=ATag;end;
end.
