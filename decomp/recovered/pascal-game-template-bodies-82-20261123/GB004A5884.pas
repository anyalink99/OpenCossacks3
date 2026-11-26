unit GB004A5884;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TVec3 = record X, Y, Z: Single; end;
function sub_004A5884(const A: TVec4; const B: TVec3): Single;
implementation
function sub_004A5884(const A: TVec4; const B: TVec3): Single;
begin
  Result := (A.X * B.X + A.Y * B.Y + A.Z * B.Z + A.W) / Sqrt(Sqr(A.X) + Sqr(A.Y) + Sqr(A.Z));
end;
end.
