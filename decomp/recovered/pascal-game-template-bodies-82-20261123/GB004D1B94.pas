unit GB004D1B94;
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$10C-5] of Byte;
  F10C: Integer;
  procedure dep_004D1AA0(const V: TVec3; P: Integer);
  procedure sub_004D1B94(X, Y: Integer; P: Integer);
end;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
procedure TX.dep_004D1AA0(const V: TVec3; P: Integer); begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TX.sub_004D1B94(X, Y: Integer; P: Integer);
begin
  dep_004D1AA0(dep_004A2144(X, F10C - Y, 0), P);
end;
end.
