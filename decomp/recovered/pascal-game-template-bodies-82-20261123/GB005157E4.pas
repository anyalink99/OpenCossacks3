unit GB005157E4;
interface
type
TX = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: Single;
  procedure sub_005157E4(V: Single);
end;
implementation
procedure TX.sub_005157E4(V: Single);
begin
  if V < 0 then
    V := 0
  else if V > 1 then
    V := 1;
  F60 := V;
end;
end.
