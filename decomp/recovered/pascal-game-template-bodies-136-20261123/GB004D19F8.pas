unit GB004D19F8;
interface
type
TR = record A: array[0..15] of Integer; end;
TX = class(TObject)
  Pad: array[4..$27] of Byte;
  F28: TR;
  Pad2: array[$68..$AB] of Byte;
  FAC: array of TR;
  procedure sub_004D19F8(const R: TR);
end;
implementation
procedure TX.sub_004D19F8(const R: TR);
var N: Integer;
begin
  N := Length(FAC);
  SetLength(FAC, N + 1);
  FAC[N] := F28;
  F28 := R;
end;
end.
