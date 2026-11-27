unit GB0072D1A8;
interface
type
TX = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: Integer;
  F70: Integer;
  Pad1: array[0..$AC-$74-1] of Byte;
  FAC: array of array of Boolean;
  procedure sub_0072D1A8;
end;
implementation
procedure TX.sub_0072D1A8;
var I, J: Integer;
begin
  SetLength(FAC, F6C, F70);
  for I := 0 to F6C - 1 do
    for J := 0 to F70 - 1 do
      FAC[I][J] := False;
end;
end.
