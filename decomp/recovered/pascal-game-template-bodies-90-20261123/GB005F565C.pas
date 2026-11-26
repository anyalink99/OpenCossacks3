unit GB005F565C;
interface
type
TX = class(TObject)
  Pad0: array[0..$27C-5] of Byte;
  F27C: Integer;
  procedure SetV(V: Integer);
end;
implementation
procedure TX.SetV(V: Integer);
begin
  F27C := V;
  if F27C < 1 then F27C := 1;
end;
end.
