library VariantProbe98af;

uses
  VariantView98af;

function KeepType(const Value: Variant): TVarType;
begin
  Result := VariantView98af.VarType(Value);
end;

function KeepIsType(const Value: Variant; const Types: array of TVarType): Boolean;
begin
  Result := VariantView98af.VarIsType(Value, Types);
end;

function KeepCustom: TClass;
begin
  Result := VariantView98af.TCustomVariantType;
end;

function KeepInvokeable: TClass;
begin
  Result := VariantView98af.TInvokeableVariantType;
end;

exports KeepType, KeepIsType, KeepCustom, KeepInvokeable;
begin
end.
