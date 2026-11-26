unit GB005157A0;
interface
type
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: Single;
  procedure sub_005157A0(V: Single);
end;
implementation
procedure TX.sub_005157A0(V: Single);
begin
  if V < 0 then
    V := 0
  else if V > 1 then
    V := 1;
  F58 := V;
end;
end.
