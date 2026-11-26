unit GB004A6DF0;
//sym sub_004A6DF0
interface
type
TVec4 = record X, Y, Z, W: Single; end;
procedure sub_004A6DF0(const A, B, C: TVec4; var R: TVec4);
function dep_004A6E64(A, B, C: Single): Single;
implementation
function dep_004A6E64(A, B, C: Single): Single; begin Result := 0; end;
procedure sub_004A6DF0(const A, B, C: TVec4; var R: TVec4);
begin
  R.X := dep_004A6E64(A.X, B.X, C.X);
  R.Y := dep_004A6E64(A.Y, B.Y, C.Y);
  R.Z := dep_004A6E64(A.Z, B.Z, C.Z);
  R.W := dep_004A6E64(A.W, B.W, C.W);
end;
end.
