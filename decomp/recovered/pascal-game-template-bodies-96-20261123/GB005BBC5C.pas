unit GB005BBC5C;
interface
type
TX = class(TObject)
  Pad: array[0..$A8-5] of Byte;
  FA8: Integer;
  Pad2: array[0..$218-$AC-1] of Byte;
  F218: array of Single;
  F21C: Integer;
  procedure dep_008687C0(N: Integer);
  procedure sub_005BBC5C(N: Integer);
end;
implementation
procedure TX.dep_008687C0(N: Integer); begin end;
procedure TX.sub_005BBC5C(N: Integer);
var I, L: Integer;
begin
  I := I;
  L := N;
  if L < 10 then L := 10;
  dep_008687C0(L);
  SetLength(F218, FA8);
  F21C := 0;
  for I := 0 to FA8 - 1 do F218[I] := 0;
end;
end.
