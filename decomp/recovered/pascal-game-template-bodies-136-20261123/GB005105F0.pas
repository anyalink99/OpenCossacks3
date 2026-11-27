unit GB005105F0;
interface
type
  TVec3 = record X, Y, Z: Single; end;
  PVec3 = ^TVec3;
var
  dep_008FC358: PVec3;
function sub_005105F0(const P: TVec3): Single;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
procedure dep_004A2A60(const A, B: TVec3; var R: TVec3);
implementation
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A6520(X: Single): Single; begin Result := 0; end;
procedure dep_004A2A60(const A, B: TVec3; var R: TVec3); begin end;
function sub_005105F0(const P: TVec3): Single;
var
  V, R: TVec3;
begin
  V := dep_008FC358^;
  Result := dep_004A6520(dep_004A67B8(dep_004A3528(V, P)));
  dep_004A2A60(P, V, R);
  if R.Y > 0 then
    Result := 360 - Result;
end;
end.
