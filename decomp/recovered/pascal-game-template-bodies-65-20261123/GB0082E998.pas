unit GB0082E998;
interface
type TD004C05A4 = class(TObject) constructor dep_004C05A4; end; TD004C05A4C = class of TD004C05A4;
type
TV0082E998 = class;
TP0082E998 = class(TObject) constructor Create; end;
TV0082E998 = class(TP0082E998)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  Pad0: array[0..19] of Byte;
  F24: Integer;
  F28: Integer;
  F2C: Byte;
  Pad1: array[0..10] of Byte;
  F38: Double;
  F40: Double;
  F48: Integer;
  F4C: Byte;
  Pad2: array[0..2] of Byte;
  F50: Integer;
  F54: Byte;
  Pad3: array[0..2] of Byte;
  F58: TD004C05A4;
  F5C: Integer;
  F60: Integer;
  F64: Integer;
  constructor Create;
end;
var dep_004BF3A8: TD004C05A4C;
implementation
constructor TD004C05A4.dep_004C05A4;
begin end;
constructor TP0082E998.Create;
begin end;
constructor TV0082E998.Create;
begin
  inherited Create;
  F4 := 0;
  F8 := 0;
  FC := 8;
  F38 := 0;
  F40 := 0;
  F24 := 0;
  F28 := 0;
  F2C := 0;
  F64 := 0;
  F5C := 0;
  F60 := 0;
  F48 := 0;
  F4C := 1;
  F58 := dep_004BF3A8.dep_004C05A4;
  F50 := 3553;
  F54 := 1;
end;
end.
