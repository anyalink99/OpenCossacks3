unit GB0051586C;
interface
type
TX = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: Single;
  procedure sub_0051586C(V: Single);
end;
implementation
procedure TX.sub_0051586C(V: Single);
begin
  if V < 0 then
    V := 0
  else if V > 1 then
    V := 1;
  F70 := V;
end;
end.
