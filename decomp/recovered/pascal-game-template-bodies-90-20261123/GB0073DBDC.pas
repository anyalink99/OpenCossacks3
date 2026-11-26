unit GB0073DBDC;
interface
type
TE = 0..31;
TS = set of TE;
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TS;
  procedure M(V: TE);
end;
implementation
procedure TX.M(V: TE);
begin
  Include(F8, V);
end;
end.
