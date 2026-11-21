library VariantArrayOwnerProbe;

uses C3StockVariants in 'C3StockVariants.pas';

function IsArrayDefault(const V: Variant): Boolean;
begin
  Result := C3StockVariants.VarIsArray(V);
end;

function IsArrayResolved(const V: Variant; Follow: Boolean): Boolean;
begin
  Result := C3StockVariants.VarIsArray(V, Follow);
end;

procedure CopyValue(var Dest: Variant; const Value: Variant);
begin
  C3StockVariants.VarCopyNoInd(Dest, Value);
end;

exports IsArrayDefault, IsArrayResolved, CopyValue;

begin
end.
