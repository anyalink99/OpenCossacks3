library StockRtlPropertyProbe;

uses
  Classes in '..\pascal-fast-rtl-123\Classes.pas',
  SysUtils in '..\pascal-fast-rtl-123\SysUtils.pas',
  TypInfo in '..\pascal-fast-rtl-123\TypInfo.pas',
  Math in '..\pascal-fast-rtl-108\Math.pas',
  Variants;

procedure ProbeList(Names: TStrings; const Name, Value: string;
  Writer: TWriter; Component: TComponent; Thread: TThread);
begin
  Names.Values[Name] := Value;
  RegisterClass(TStringList);
  Writer.WriteRootComponent(Component);
  Thread.Priority := tpHigher;
end;

function ProbeVariant(Instance: TObject; Info: PPropInfo;
  const Value: Variant): Variant;
begin
  SetVariantProp(Instance, Info, Value);
  Result := GetVariantProp(Instance, Info);
end;

function ProbeProperty(Instance: TObject; Info: PPropInfo;
  const Value: string; N: Integer; Wide: Int64; Method: TMethod): string;
begin
  SetOrdProp(Instance, Info, N);
  N := GetOrdProp(Instance, Info);
  SetInt64Prop(Instance, Info, Int64(N) + Wide);
  Wide := GetInt64Prop(Instance, Info);
  SetStrProp(Instance, Info, Value);
  SetMethodProp(Instance, Info, Method);
  Method := GetMethodProp(Instance, Info);
  if IsStoredProp(Instance, Info) and Assigned(Method.Code) then
    Result := GetStrProp(Instance, Info) + IntToStr(Wide)
  else
    Result := GetEnumName(TypeInfo(Boolean), GetEnumValue(TypeInfo(Boolean), Value));
end;

function ProbeNumber(A, B: Integer; Value: TDateTime): string;
var
  Stamp: TTimeStamp;
begin
  Stamp := DateTimeToTimeStamp(Value);
  Result := IntToHex(Min(A, B) + Max(A, B) + RandomRange(A, B) + Stamp.Time, 8);
  if SameText(Result, '') then Result := TimeToStr(Value);
end;

function ProbePersistentClass: TPersistentClass;
begin
  Result := TInterfacedPersistent;
end;

exports ProbeList, ProbeVariant, ProbeProperty, ProbeNumber, ProbePersistentClass;

begin
end.
