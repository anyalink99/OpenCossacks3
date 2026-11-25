library AlignmentFixture;
{$O+}
function Pass(Value: Integer): Integer; begin Result := Value; end;
function Next(Value: Integer): Integer; begin Result := Value + 1; end;
function Plus(Value: Integer): Integer; begin Result := Value + 3; end;
function Product(A,B: Integer): Integer; begin Result := A*B; end;
function Sum(A, B: Integer): Integer; begin Result := A + B; end;
function Difference(A, B: Integer): Integer; begin Result := A - B; end;
function Mask(Value: Integer): Integer; begin Result := Value and $ABCD; end;
function IsNegative(Value: Integer): Boolean; begin Result := Value < 0; end;
function Twice(Value: Integer): Integer; begin Result := Value*2; end;
exports Pass, Next, Plus, Product, Sum, Difference, Mask, IsNegative, Twice;
begin end.
