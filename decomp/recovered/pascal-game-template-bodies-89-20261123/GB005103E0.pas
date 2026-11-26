//@sub_005103E0
unit GB005103E0;
interface
type
TVec3 = record X, Y, Z: Single; end;
function sub_005103E0(const A, B: TVec3): Single;
implementation
function sub_005103E0(const A, B: TVec3): Single;
begin
  Result := Sqrt(Sqr(A.X - B.X) + Sqr(A.Z - B.Z));
end;
end.
