unit GB004A859C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TMat = array[0..15] of Single;
var dep_008F4BD4: Single;
function dep_004A3DE8(const V: TVec3): TMat;
function dep_004A405C(const A, B: TMat): TMat;
function sub_004A859C(const M: TMat; const V: TVec3): TMat;
implementation
function dep_004A3DE8(const V: TVec3): TMat; begin end;
function dep_004A405C(const A, B: TMat): TMat; begin end;
function sub_004A859C(const M: TMat; const V: TVec3): TMat;
var S: TVec3;
begin
  if (Abs(V.X) > dep_008F4BD4) and (Abs(V.Y) > dep_008F4BD4) and (Abs(V.Z) > dep_008F4BD4) then
  begin
    S.X := 1 / V.X;
    S.Y := 1 / V.Y;
    S.Z := 1 / V.Z;
    Result := dep_004A405C(dep_004A3DE8(S), M);
  end
  else
    Result := M;
end;
end.
