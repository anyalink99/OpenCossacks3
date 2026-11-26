unit GB00510A18;
interface
function sub_00510A18(X1, Y1, R, X2, Y2: Single): Boolean;
implementation
function sub_00510A18(X1, Y1, R, X2, Y2: Single): Boolean;
begin
  Result := Sqrt(Sqr(X1 - X2) + Sqr(Y1 - Y2)) < R;
end;
end.
