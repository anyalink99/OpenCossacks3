unit GB007211D8;
interface
type
TRow = array[0..0] of Single;
PRow = ^TRow;
TRows = array[0..0] of PRow;
PRows = ^TRows;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Single;
  Pad1: array[0..$98-$34-1] of Byte;
  F98: PRows;
  procedure sub_007211D8(W, H: Integer);
end;
implementation
procedure TX.sub_007211D8(W, H: Integer);
var I, J: Integer;
begin
  F30 := 3.4E38;
  for I := 0 to W - 1 do
    for J := 0 to H - 1 do
      if F98^[I]^[J] < F30 then
        F30 := F98^[I]^[J];
end;
end.
