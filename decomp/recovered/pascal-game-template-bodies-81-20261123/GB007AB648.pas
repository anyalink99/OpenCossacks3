unit GB007AB648;
interface
type
TR = record
  A: array[0..3] of Integer;
  F10: Single;
  B: array[0..1] of Integer;
  F1C: Single;
  F20: Single;
end;
TX = class(TObject)
  Pad: array[0..$1F0-4-1] of Byte;
  F1F0: TR;
  Pad2: array[0..$294-$214-1] of Byte;
  F294: Single;
  F298: Single;
  procedure sub_007AB648(const R: TR);
end;
implementation
procedure TX.sub_007AB648(const R: TR);
begin
  F1F0 := R;
  if F294 < F1F0.F20 then
    F294 := F1F0.F20
  else if F294 > F1F0.F1C then
    F294 := F1F0.F1C;
  if F298 < F1F0.F10 then
    F298 := F1F0.F10;
end;
end.
