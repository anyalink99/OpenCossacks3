//@TS.sub_00858D84
unit GB00858D84;
interface
type
TS = class(TObject)
  F4: Integer;
  F8: array[0..3, 0..3] of Single;
  procedure sub_00858D84;
end;
implementation
procedure TS.sub_00858D84;
var I, J: Integer;
begin
  for I := 0 to 3 do
    for J := 0 to 3 do
      F8[I, J] := Random;
end;
end.
