unit GB00515828;
interface
type
TX = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Single;
  procedure sub_00515828(V: Single);
end;
implementation
procedure TX.sub_00515828(V: Single);
begin
  if V < 0 then V := 0
  else if V > 1 then V := 1;
  F50 := V;
end;
end.
