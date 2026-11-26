unit GB0059BA08;
interface
type
TSArr = array[0..1023] of Single;
PSArr = ^TSArr;
TPArr = array[0..1023] of PSArr;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$14-$C-1] of Byte;
  F14: ^TPArr;
  procedure sub_0059BA08(V: Single);
end;
implementation
procedure TX.sub_0059BA08(V: Single);
var I, J: Integer;
begin
  for I := 0 to F4 do
    for J := 0 to F8 do
      F14^[I]^[J] := V;
end;
end.
