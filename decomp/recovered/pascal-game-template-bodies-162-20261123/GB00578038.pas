unit GB00578038;
interface
type
TX = class(TObject)
  Pad4: array[0..$58-5] of Byte;
  F: array of Integer;
  procedure M;
end;
implementation
procedure TX.M;
begin
  SetLength(F, 1);
  F[0] := 0;
end;
end.
