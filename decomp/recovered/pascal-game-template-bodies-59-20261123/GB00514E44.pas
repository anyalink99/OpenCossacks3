unit GB00514E44;
interface
type
TV00514E44 = class;
TP00514E44 = class(TObject) constructor Create; end;
TV00514E44 = class(TP00514E44)
  Pad0: array[0..7] of Byte;
  FC: Boolean;
  Pad1: array[0..2] of Byte;
  F10: Integer;
  Pad2: array[0..7] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: Single;
  Pad3: array[0..11] of Byte;
  F40: Byte;
  Pad4: array[0..2] of Byte;
  F44: Integer;
  F48: Integer;
  F4C: Single;
  F50: Single;
  F54: Integer;
  constructor Create;
end;
const dep_00514ED8: Byte = 7;
implementation
constructor TP00514E44.Create;
begin end;
constructor TV00514E44.Create;
begin
  inherited Create;
  F40 := dep_00514ED8;
  F20 := 1.0;
  F24 := 100.0;
  F28 := 360.0;
  F2C := 360.0;
  F30 := 0.0;
  F1C := 1.0;
  F44 := 1;
  F48 := -1;
  F4C := 1.0;
  F50 := 0.10000000149011612;
  F10 := 0;
  F54 := 0;
  FC := False;
  FC := False;
end;
end.
