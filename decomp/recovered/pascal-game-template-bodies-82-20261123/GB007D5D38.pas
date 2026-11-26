unit GB007D5D38;
interface
type
TVec3 = record X, Y, Z: Single; end;
TD004A9B84 = class(TObject)
  constructor dep_004A9B84;
  procedure dep_004A9C10(const V: TVec3);
end;
TD004A9B84C = class of TD004A9B84;
TX = class(TObject)
  Pad0: array[0..$130-5] of Byte;
  F130: TD004A9B84;
  procedure sub_007D5D38(V: TVec3);
end;
var dep_004A89AC: TD004A9B84C;
implementation
constructor TD004A9B84.dep_004A9B84; begin end;
procedure TD004A9B84.dep_004A9C10(const V: TVec3); begin end;
procedure TX.sub_007D5D38(V: TVec3);
begin
  if F130 = nil then F130 := dep_004A89AC.dep_004A9B84;
  F130.dep_004A9C10(V);
end;
end.
