unit GB0088FAA0;
interface
type
TS = set of 0..7;
{$A1}
TX = class(TObject)
  Pad0: array[0..$109-5] of Byte;
  F109: TS;
  procedure sub_0088FAA0(B: Byte);
end;
implementation
procedure TX.sub_0088FAA0(B: Byte);
begin
  if not (B in F109) then Include(F109, B);
end;
end.
