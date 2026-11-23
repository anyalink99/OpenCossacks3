unit GB00561754;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV00561754 = class;
TV00561754 = class(TObject)
  F4: Integer;
  Pad0: array[0..3] of Byte;
  FC: TD0089DD0C;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  Pad1: array[0..2] of Byte;
  F1C: Integer;
  F20: Byte;
  Pad2: array[0..2] of Byte;
  F24: Integer;
  constructor Create(A: Integer);
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TV00561754.Create(A: Integer);
begin
  F4 := A;
  FC := dep_0089D1DC.dep_0089DD0C;
  F10 := 0;
  F14 := 0;
  F18 := 0;
  F1C := 0;
  F20 := 0;
  F24 := 0;
end;
end.
