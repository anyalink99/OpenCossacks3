unit GB007A48D0;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV007A48D0 = class;
TV007A48D0 = class(TObject)
  F4: TD0089DD0C;
  F8: Integer;
  FC: AnsiString;
  F10: Byte;
  Pad0: array[0..6] of Byte;
  F18: Double;
  F20: Byte;
  Pad1: array[0..2] of Byte;
  F24: Integer;
  constructor Create(A: Integer);
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TV007A48D0.Create(A: Integer);
begin
  F4 := dep_0089D1DC.dep_0089DD0C;
  F8 := A;
  FC := '';
  F18 := 0;
  F20 := 0;
  F24 := 0;
  F10 := 0;
end;
end.
