unit GB0051572C;
interface
type
TX = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: Single;
  procedure sub_0051572C(V: Single);
end;
implementation
procedure TX.sub_0051572C(V: Single);
begin
  if V < 0 then V := 0
  else if V > 1 then V := 1;
  F68 := V;
end;
end.
