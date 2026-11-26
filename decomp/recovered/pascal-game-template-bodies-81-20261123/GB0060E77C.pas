unit GB0060E77C;
//SYM sub_0060E77C
interface
type
TVec3 = record X, Y, Z: Single; end;
function dep_004A3264(const V: TVec3): Single;
function dep_004A3308(const V: TVec3): TVec3;
procedure sub_0060E77C(var X, Y, Z: Single); stdcall;
implementation
function dep_004A3264(const V: TVec3): Single; begin Result := 0; end;
function dep_004A3308(const V: TVec3): TVec3; begin end;
procedure sub_0060E77C(var X, Y, Z: Single); stdcall;
var V: TVec3;
begin
  V.X := X;
  V.Y := Y;
  V.Z := Z;
  if dep_004A3264(V) > 1E-6 then
    V := dep_004A3308(V);
  X := V.X;
  Y := V.Y;
  Z := V.Z;
end;
end.
