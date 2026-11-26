unit GB004D1B60;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TX = class(TObject)
  function dep_004D1AA0(const A: TVec3): TVec3;
  procedure sub_004D1B60(const P1: TVec3; var P2: TVec3);
end;
function dep_004A215C(const V: TVec3): TVec3;
procedure dep_004A22D8(var R: TVec3; const B: TVec3);
implementation
function TX.dep_004D1AA0(const A: TVec3): TVec3; begin end;
function dep_004A215C(const V: TVec3): TVec3; begin end;
procedure dep_004A22D8(var R: TVec3; const B: TVec3); begin end;
procedure TX.sub_004D1B60(const P1: TVec3; var P2: TVec3);
var B: TVec3;
begin
  B := dep_004D1AA0(dep_004A215C(P1));
  dep_004A22D8(P2, B);
end;
end.
