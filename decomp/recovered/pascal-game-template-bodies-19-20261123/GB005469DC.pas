unit GB005469DC;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV005469DC = class;
TV005469DC = class(TObject)
  F4: TD0089DD0C;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Byte;
  F29: Byte;
  Pad0: array[0..1] of Byte;
  F2C: Integer;
  F30: Integer;
  constructor Create;
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TV005469DC.Create;
begin
  F4 := dep_0089D1DC.dep_0089DD0C;
  F8 := 0;
  FC := 0;
  F10 := 0;
  F14 := 0;
  F18 := 0;
  F1C := 0;
  F20 := 0;
  F24 := 0;
  F28 := 0;
  F29 := 0;
  F2C := 0;
  F30 := 0;
end;
end.
