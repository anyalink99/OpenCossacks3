unit GB00872038;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV00872038 = class;
TV00872038 = class(TObject)
  F4: TD0089DD0C;
  F8: AnsiString;
  FC: Integer;
  F10: Integer;
  Pad0: array[0..3] of Byte;
  F18: Integer;
  F1C: Integer;
  Pad1: array[0..11] of Byte;
  F2C: Integer;
  Pad2: array[0..3] of Byte;
  F34: Integer;
  Pad3: array[0..3] of Byte;
  F3C: Integer;
  Pad4: array[0..11] of Byte;
  F4C: Integer;
  Pad5: array[0..3] of Byte;
  F54: Integer;
  Pad6: array[0..3] of Byte;
  F5C: Integer;
  Pad7: array[0..3] of Byte;
  F64: Integer;
  constructor Create;
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TV00872038.Create;
begin
  F4 := dep_0089D1DC.dep_0089DD0C;
  F8 := 'noname';
  FC := 0;
  F10 := 0;
  F18 := 0;
  F1C := 0;
  F2C := -1;
  F34 := -1;
  F3C := -1;
  F4C := -1;
  F54 := -1;
  F5C := -1;
  F64 := -1;
end;
end.
