unit GB00545BD8;
interface
type
TA = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
end;
TD0089DD0C = class(TA) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TX = class(TObject)
  F4: TA;
  F8: Integer;
  FC: Integer;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Double;
  F30: Single;
  constructor Create(A, B: Integer);
end;
var
  dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TX.Create(A, B: Integer);
var
  T: Integer;
begin
  F8 := A;
  T := B;
  FC := T;
  F4 := dep_0089D1DC.dep_0089DD0C;
  F4.F18 := False;
  F10 := 0;
  F14 := 0;
  F18 := 0;
  F1C := 0;
  F20 := 0;
  F24 := 0;
  F28 := 0;
  F30 := 0;
end;
end.
