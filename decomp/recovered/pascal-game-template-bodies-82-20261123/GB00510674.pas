unit GB00510674;
interface
type
TVec3 = record X, Y, Z: Single; end;
function dep_004A64E4(A: Single): Single;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
procedure sub_00510674(var V: TVec3; A: Single);
implementation
function dep_004A64E4(A: Single): Single; begin Result := 0; end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
procedure sub_00510674(var V: TVec3; A: Single);
var L: Single;
begin
  L := dep_004A64E4(A);
  dep_004A2188(V, Sin(L), 0, Cos(L));
end;
end.
