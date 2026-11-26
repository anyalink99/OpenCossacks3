unit GB0074452C;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TX = class(TObject)
  Pad0: array[0..$10C-5] of Byte;
  F10C: Single;
  procedure sub_0074452C(P1: PVec3; const P2: TVec3; R: PVec3);
end;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
procedure dep_004A2338(A: PVec3; const B: TVec3; R: PVec3);
implementation
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
procedure dep_004A2338(A: PVec3; const B: TVec3; R: PVec3); begin end;
procedure TX.sub_0074452C(P1: PVec3; const P2: TVec3; R: PVec3);
var L: TVec3;
begin
  L := dep_004A368C(P2, F10C);
  dep_004A2338(P1, L, R);
end;
end.
