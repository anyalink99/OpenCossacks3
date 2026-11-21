library FrameProbe;
uses C3StockVariants in 'C3StockVariants.pas';

procedure CopyValue(var D: Variant; const S: Variant);
begin
  C3StockVariants.VarCopyNoInd(D, S);
end;

function Dimensions(const V: Variant): Integer;
begin
  Result := C3StockVariants.VarArrayDimCount(V);
end;

function DefaultArray(const V: Variant): Boolean;
begin
  Result := C3StockVariants.VarIsArray(V);
end;

function ResolveArray(const V: Variant; Follow: Boolean): Boolean;
begin
  Result := C3StockVariants.VarIsArray(V, Follow);
end;

exports CopyValue, Dimensions, DefaultArray, ResolveArray;
begin
end.
