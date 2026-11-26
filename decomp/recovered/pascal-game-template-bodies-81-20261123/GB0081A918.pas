unit GB0081A918;
interface
type
TD = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TDC = class of TD;
TX = class(TObject)
  Pad: array[0..$34-4-1] of Byte;
  F34: TD;
  F38: TD;
  Pad2: array[0..$1C8-$3C-1] of Byte;
  F1C8: Integer;
  constructor Create(A: Integer);
end;
var dep_0089D1DC: TDC;
implementation
constructor TD.dep_0089DD0C; begin end;
constructor TX.Create(A: Integer);
begin
  F1C8 := A;
  F34 := dep_0089D1DC.dep_0089DD0C;
  F34.F18 := False;
  F38 := dep_0089D1DC.dep_0089DD0C;
  F38.F18 := False;
end;
end.
