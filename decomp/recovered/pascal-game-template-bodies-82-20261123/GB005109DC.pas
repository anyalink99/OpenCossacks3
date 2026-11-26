unit GB005109DC;
interface
function sub_005109DC(X1, Y1, R1, X2, Y2, R2: Single): Boolean;
implementation
function sub_005109DC(X1, Y1, R1, X2, Y2, R2: Single): Boolean;
var D: Single;
begin
  D := Sqrt(Sqr(X1 - X2) + Sqr(Y1 - Y2));
  Result := D + R2 < R1;
end;
end.
