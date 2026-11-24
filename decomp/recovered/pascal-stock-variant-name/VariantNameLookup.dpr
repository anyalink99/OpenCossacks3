library VariantNameLookup;

uses C3StockVariants;

function FindByName(const Name: string; out Value: TCustomVariantType): Boolean;
begin
  Result := C3StockVariants.FindCustomVariantType(Name, Value);
end;

function FindByNumber(Number: Word; out Value: TCustomVariantType): Boolean;
begin
  Result := C3StockVariants.FindCustomVariantType(Number, Value);
end;

exports FindByName, FindByNumber;
begin
end.
