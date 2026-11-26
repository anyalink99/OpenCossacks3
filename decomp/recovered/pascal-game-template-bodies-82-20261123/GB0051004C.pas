unit GB0051004C;
interface
function sub_0051004C(X1, Y1, R1, X2, Y2, R2: Single): Boolean;
implementation
function sub_0051004C(X1, Y1, R1, X2, Y2, R2: Single): Boolean;
begin
  Result := Sqr(X2 - X1) + Sqr(Y2 - Y1) <= Sqr(R2 + R1);
end;
end.
