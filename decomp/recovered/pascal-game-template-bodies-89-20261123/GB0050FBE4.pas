//@sub_0050FBE4
unit GB0050FBE4;
interface
function sub_0050FBE4(A, B: Integer; X, Y: Single): Single;
implementation
function sub_0050FBE4(A, B: Integer; X, Y: Single): Single;
begin
  Result := Sqr(A) * X + Sqr(B) * Y;
end;
end.
