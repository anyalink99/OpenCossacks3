unit GB00568D48;
interface
type
TV00568D48 = class;
TP00568D48 = class(TObject) constructor Create; end;
TV00568D48 = class(TP00568D48)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  Pad1: array[0..98] of Byte;
  FA0: Integer;
  FA4: Integer;
  FA8: Integer;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  FC4: Integer;
  FC8: Integer;
  FCC: Integer;
  FD0: Byte;
  Pad2: array[0..30] of Byte;
  FF0: Integer;
  FF4: Integer;
  FF8: Integer;
  Pad3: array[0..43] of Byte;
  F128: Byte;
  Pad4: array[0..2] of Byte;
  F12C: Integer;
  F130: Integer;
  F134: Integer;
  constructor Create;
end;
const dep_00568E38: Byte = 9;
implementation
constructor TP00568D48.Create;
begin end;
constructor TV00568D48.Create;
begin
  inherited Create;
  F3C := dep_00568E38;
  FA0 := 0;
  FA4 := 0;
  FA8 := 0;
  FF4 := -1;
  FAC := 0;
  FB0 := 0;
  FB4 := 0;
  FB8 := 0;
  FBC := -1;
  FC0 := 8;
  FC4 := 6;
  FC8 := -1;
  FCC := -1;
  FD0 := 0;
  FF0 := 0;
  FF8 := 1065353216;
  F128 := 1;
  F12C := -1;
  F130 := -1;
  F134 := -1;
end;
end.
