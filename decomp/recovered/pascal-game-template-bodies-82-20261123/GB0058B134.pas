unit GB0058B134;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: TVec4;
  procedure sub_0058B134;
end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
implementation
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
procedure TX.sub_0058B134;
begin
  F18 := dep_004A21E8(1, 1, 1, 1);
  FC := 0;
  F10 := Pi / 2;
  F14 := 1;
end;
end.
