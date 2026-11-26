unit GB004D1AA0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TM4 = array[0..15] of Single;
TM8 = array[0..15] of Double;
TVP = array[0..3] of Integer;
{$A1}
TX = class(TObject)
  Pad0: array[0..$28-$4-1] of Byte;
  F28: TM4;
  F68: TM4;
  Pad1: array[0..$100-$A8-1] of Byte;
  F100: TVP;
  Pad2: array[0..$13C-$110-1] of Byte;
  F13C: Pointer;
  procedure sub_004D1AA0(const V: TVec3; var R: TVec3);
end;
{$A8}
procedure dep_004A3D40(var D: TM8; const S: TM4);
function dep_004AFEF4(ox, oy, oz: Double; var model, proj: TM8; var vp: TVP; var wx, wy, wz: Double): Integer; stdcall;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
implementation
procedure dep_004A3D40(var D: TM8; const S: TM4); begin end;
function dep_004AFEF4(ox, oy, oz: Double; var model, proj: TM8; var vp: TVP; var wx, wy, wz: Double): Integer; stdcall; begin end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
procedure TX.sub_004D1AA0(const V: TVec3; var R: TVec3);
var X, Y, Z: Double; P, M: TM8;
begin
  if F13C <> nil then
  begin
    dep_004A3D40(P, F28);
    dep_004A3D40(M, F68);
    dep_004AFEF4(V.X, V.Y, V.Z, M, P, F100, X, Y, Z);
    dep_004A2188(R, X, Y, Z);
  end
  else
    R := V;
end;
end.
