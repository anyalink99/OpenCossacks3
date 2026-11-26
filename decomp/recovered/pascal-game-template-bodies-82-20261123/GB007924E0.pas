unit GB007924E0;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TX = class(TObject)
  function sub_007924E0(A: Single): TVec3;
end;
var dep_008FC358: PVec3;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
procedure dep_004A3B9C(var V: TVec3; S: Single);
function dep_004A64E4(V: Single): Extended;
implementation
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
procedure dep_004A3B9C(var V: TVec3; S: Single); begin end;
function dep_004A64E4(V: Single): Extended; begin Result := 0; end;
function TX.sub_007924E0(A: Single): TVec3;
var V: TVec3;
begin
  V := dep_004A368C(dep_008FC358^, -1);
  dep_004A3B9C(V, dep_004A64E4(A));
  Result := V;
end;
end.
