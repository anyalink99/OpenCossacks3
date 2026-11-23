unit GB00597A3C;
interface
type TD00890780 = class(TObject) constructor dep_00890780(P0: Integer); end; TD00890780C = class of TD00890780;
type
TV00597A3C = class;
TV00597A3C = class(TObject)
  F4: Integer;
  F8: Byte;
  F9: Byte;
  FA: Byte;
  FB: Byte;
  FC: Byte;
  Pad0: array[0..2] of Byte;
  F10: TD00890780;
  F14: TD00890780;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  constructor Create(A: Integer);
end;
var dep_00890314: TD00890780C;
implementation
constructor TD00890780.dep_00890780(P0: Integer);
begin end;
constructor TV00597A3C.Create(A: Integer);
begin
  F4 := A;
  F8 := 3;
  F9 := 1;
  FA := 0;
  FB := 0;
  FC := 0;
  F10 := dep_00890314.dep_00890780(0);
  F14 := dep_00890314.dep_00890780(0);
  F18 := 100;
  F1C := 1065353216;
  F20 := 100;
  F24 := 1065353216;
end;
end.
