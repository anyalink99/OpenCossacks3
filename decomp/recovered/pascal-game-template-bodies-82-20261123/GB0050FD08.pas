unit GB0050FD08;
interface
type
TVec3 = record X, Y, Z: Single; end;
function sub_0050FD08(const A, B: TVec3; Eps: Single): Boolean;
implementation
function sub_0050FD08(const A, B: TVec3; Eps: Single): Boolean;
begin
  Result := (Abs(A.X - B.X) < Eps) and (Abs(A.Y - B.Y) < Eps) and (Abs(A.Z - B.Z) < Eps);
end;
end.
