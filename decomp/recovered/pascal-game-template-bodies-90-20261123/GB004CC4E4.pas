unit GB004CC4E4;
interface
type
TE = 0..7;
TS = set of TE;
TX = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TS;
  procedure M(V: TE);
end;
implementation
procedure TX.M(V: TE);
begin
  Include(F3C, V);
end;
end.
