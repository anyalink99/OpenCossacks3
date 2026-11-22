library VariantNullProbe;

uses
  C3StockVariants;

var
  ErrorEntry: Pointer;

procedure Keep;
begin
  ErrorEntry := @C3StockVariants.VarInvalidNullOp;
end;

exports Keep;

begin
end.
