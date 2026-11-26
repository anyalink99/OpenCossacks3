unit GB007D5CF4;
interface
type
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Single;
  Pad1: array[0..$110-$34-1] of Byte;
  F110: Single;
  procedure SetV(V: Single);
end;
implementation
procedure TX.SetV(V: Single);
begin
  F30 := V;
  F110 := V;
end;
end.
