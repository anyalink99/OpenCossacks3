unit GB0078DF0C;
//sym TX.Create
interface
type
TF = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
end;
TD0089DD0C = class(TF) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TX = class(TObject)
  F4: TObject;
  F8: Boolean;
  F9: Boolean;
  FC: Integer;
  F10: Single;
  F14: TF;
  F18: TF;
  F1C: Single;
  F20: Integer;
  constructor Create(A: TObject);
end;
var dep_0089D1DC: TD0089DD0CC; dep_008FA5A0: Integer;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TX.Create(A: TObject);
begin
  F18 := dep_0089D1DC.dep_0089DD0C;
  F18.F18 := False;
  F14 := dep_0089D1DC.dep_0089DD0C;
  F14.F18 := False;
  F4 := A;
  F8 := True;
  F9 := True;
  FC := 60000;
  F10 := 0;
  F1C := 0;
  F20 := dep_008FA5A0;
end;
end.
