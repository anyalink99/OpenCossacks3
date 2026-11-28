unit GB0050BA2C;
interface
function sub_0050BA2C(var X: Single): Single;
implementation
function sub_0050BA2C(var X: Single): Single;
var R: Single absolute Result;
begin
  Result := X * X * (3 - 2 * X);
end;
end.
