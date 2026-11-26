unit GB0051098C;
interface
function sub_0051098C(A, B, C, D, E, F: Single): Boolean;
implementation
function sub_0051098C(A, B, C, D, E, F: Single): Boolean;
var L: Single;
begin
  L := Sqrt(Sqr(A - D) + Sqr(B - E));
  Result := (C + F > L) and (Abs(C - F) < L);
end;
end.
