library VariantCopyProbe;

uses C3StockVariants;

function Entry(Index: Integer): Pointer;
begin
  case Index of
    0: Result := @C3StockVariants._VarCopyNoInd;
    1: Result := @C3StockVariants._OleVarFromLStr;
    2: Result := @C3StockVariants._OleVarFromPStr;
    3: Result := @C3StockVariants._VarAdd;
  else
    Result := nil;
  end;
end;

exports Entry;

begin
end.
