unit GB00578154;
interface
type
TX = class(TObject)
  Pad4: array[0..$5C-5] of Byte;
  F: array of Single;
  procedure M;
end;
implementation
procedure TX.M;
begin
  SetLength(F, 1);
  F[0] := 0;
end;
end.
