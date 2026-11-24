unit GB0086F530;
interface
type
TV0086F530 = class;
TV0086F530 = class(TObject)
  F4: Byte;
  Pad0: array[0..2] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
  Pad1: array[0..2] of Byte;
  F20: AnsiString;
  F24: AnsiString;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: AnsiString;
  Pad2: array[0..11] of Byte;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  constructor Create;
end;
const dep_0086F5C0: Byte = 0;
implementation
constructor TV0086F530.Create;
begin
  F4 := dep_0086F5C0;
  F8 := 0;
  FC := 0;
  F10 := 0;
  F14 := 0;
  F18 := 0;
  F1C := 2;
  F20 := '';
  F24 := '';
  F28 := 0;
  F2C := 0;
  F30 := 0;
  F34 := '';
  F44 := -1;
  F48 := -1;
  F4C := -1;
end;
end.
