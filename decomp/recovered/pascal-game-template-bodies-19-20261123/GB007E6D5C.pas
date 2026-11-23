unit GB007E6D5C;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV007E6D5C = class;
TV007E6D5C = class(TObject)
  F4: TD0089DD0C;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  Pad0: array[0..2] of Byte;
  F1C: Integer;
  constructor Create(A: Integer);
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TV007E6D5C.Create(A: Integer);
begin
  F4 := dep_0089D1DC.dep_0089DD0C;
  F8 := 0;
  FC := 0;
  F10 := -1;
  F14 := -1;
  F18 := 1;
  F1C := A;
end;
end.
