unit GB0078D968;
interface
type
TD0089DD0C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: TD0089DD0C;
  F14: Integer;
  F18: Double;
  F20: Double;
  F28: Integer;
  constructor Create(A, B: Integer);
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TX.Create(A, B: Integer);
begin
  F8 := 0;
  F4 := B;
  F10 := dep_0089D1DC.dep_0089DD0C;
  F10.F18 := False;
  F14 := A;
  F18 := 0;
  F20 := 0;
  F28 := 0;
end;
end.
