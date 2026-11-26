unit GB0059B96C;
interface
type
TR16 = record A, B, C, D: Integer; end;
TCell = record B0, B1, B2, B3, B4, B5, B6, B7: Byte; R8: TR16; end;
TRow = array[0..0] of TCell;
PRow = ^TRow;
TRows = array[0..0] of PRow;
PRows = ^TRows;
TG = class(TObject)
  F4: Integer;
  R8: TR16;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: PRows;
  procedure dep_0059CA20(I, J, K: Integer);
  procedure sub_0059B96C(C: Byte);
end;
var dep_008FC33C: TG;
implementation
procedure TX.dep_0059CA20(I, J, K: Integer); begin end;
procedure TX.sub_0059B96C(C: Byte);
var I, J: Integer;
begin
  Randomize;
  for I := 0 to F4 - 1 do
    for J := 0 to F8 - 1 do
    begin
      with F10^[I]^[J] do
      begin
        B0 := C;
        B2 := C;
        B1 := C;
        B3 := C;
        B4 := Random(256);
        R8 := dep_008FC33C.R8;
      end;
      dep_0059CA20(I, J, 1);
    end;
end;
end.
