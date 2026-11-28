unit GB0088FA74;
interface
type
TX = class(TObject)
  Pad0: array[0..$108-5] of Byte;
  F108: set of 0..7;
  procedure sub_0088FA74(B: Byte);
end;
implementation
procedure TX.sub_0088FA74(B: Byte);
begin
  if B in F108 then Exclude(F108, B);
end;
end.
