unit GB00578178A;
interface
type
TX = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: array of Integer;
  procedure sub_00578178;
end;
implementation
procedure TX.sub_00578178;
begin
  SetLength(F60, 1);
  F60[0] := 0;
end;
end.
