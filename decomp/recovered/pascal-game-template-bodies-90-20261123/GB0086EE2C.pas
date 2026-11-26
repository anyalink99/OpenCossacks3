unit GB0086EE2C;
interface
type
TS = set of 0..7;
TX = class(TObject)
  F4: TS;
  procedure M(V: Boolean);
end;
implementation
procedure TX.M(V: Boolean);
begin
  if V then Include(F4, 0) else Exclude(F4, 0);
end;
end.
