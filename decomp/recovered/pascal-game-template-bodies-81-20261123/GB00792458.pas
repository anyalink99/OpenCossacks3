unit GB00792458;
//SYM TX.sub_00792458
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TX = class(TObject)
  function sub_00792458(V: TVec3): Single;
end;
var
  dep_008FC358: PVec3;
function dep_004A368C(const V: TVec3; F: Single): TVec3;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A67B8(S: Single): Single;
function dep_004A6520(S: Single): Single;
function dep_004A2A60(const A, B: TVec3): TVec3;
implementation
function dep_004A368C(const V: TVec3; F: Single): TVec3; begin end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A67B8(S: Single): Single; begin Result := 0; end;
function dep_004A6520(S: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function TX.sub_00792458(V: TVec3): Single;
var Cr, Sc: TVec3;
begin
  Sc := dep_004A368C(dep_008FC358^, -1);
  Result := dep_004A6520(dep_004A67B8(dep_004A3528(Sc, V)));
  Cr := dep_004A2A60(V, Sc);
  if Cr.Y >= 0 then
    Result := 360 - Result;
end;
end.
