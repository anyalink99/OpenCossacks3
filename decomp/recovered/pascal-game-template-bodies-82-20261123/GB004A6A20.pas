unit GB004A6A20;
interface
type
TVec3 = record X, Y, Z: Single; end;
function dep_004A69FC(X: Single): Single;
procedure sub_004A6A20(V: TVec3; var R: TVec3);
implementation
function dep_004A69FC(X: Single): Single; begin Result := 0; end;
procedure sub_004A6A20(V: TVec3; var R: TVec3);
begin
  R.X := dep_004A69FC(V.X);
  R.Y := dep_004A69FC(V.Y);
  R.Z := dep_004A69FC(V.Z);
end;
end.
