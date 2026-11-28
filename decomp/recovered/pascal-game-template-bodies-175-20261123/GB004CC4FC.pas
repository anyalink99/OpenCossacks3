unit GB004CC4FC;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TX = class(TObject)
  Pad4: array[0..$3C-5] of Byte;
  F3C: set of TE;
  procedure M(V: TE);
end;
implementation
procedure TX.M(V: TE);
begin
  Exclude(F3C, V);
end;
end.
