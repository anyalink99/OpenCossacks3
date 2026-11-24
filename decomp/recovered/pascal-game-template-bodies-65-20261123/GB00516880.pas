unit GB00516880;
interface
type TD00514E44 = class(TObject) constructor dep_00514E44(P0: Integer); end; TD00514E44C = class of TD00514E44;
type
TV00516880 = class;
TP00516880 = class(TObject) constructor Create; end;
TV00516880 = class(TP00516880)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Byte;
  Pad1: array[0..2] of Byte;
  F18: TD00514E44;
  F1C: Integer;
  F20: Integer;
  Pad2: array[0..3] of Byte;
  F28: Double;
  F30: Byte;
  F31: Byte;
  Pad3: array[0..5] of Byte;
  F38: Integer;
  Pad4: array[0..3] of Byte;
  F40: Double;
  F48: Double;
  F50: Byte;
  constructor Create;
end;
const dep_00516910: Byte = 0;
var dep_005143B8: TD00514E44C;
implementation
constructor TD00514E44.dep_00514E44(P0: Integer);
begin end;
constructor TP00516880.Create;
begin end;
constructor TV00516880.Create;
begin
  inherited Create;
  F38 := 1065353216;
  FC := 0;
  F1C := 0;
  F14 := 0;
  F31 := 0;
  F20 := 0;
  F30 := dep_00516910;
  F28 := 0;
  F18 := dep_005143B8.dep_00514E44(0);
  F10 := 0;
  F40 := 0;
  F48 := 0;
  F50 := 255;
end;
end.
