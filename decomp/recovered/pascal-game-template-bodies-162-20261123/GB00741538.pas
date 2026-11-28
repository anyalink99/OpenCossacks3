unit GB00741538;
interface
type
TS = set of 0..15;
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TS;
  procedure M(B: Byte);
end;
implementation
procedure TX.M(B: Byte);
begin
  if not (B in F8) then Include(F8, B);
end;
end.
