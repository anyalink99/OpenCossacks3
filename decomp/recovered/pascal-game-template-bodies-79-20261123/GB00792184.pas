unit GB00792184;
interface
type
TVec3 = record X, Y, Z: Single; end;
TV00792184 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: TVec3;
  F20: TVec3;
  F2C: Boolean;
  F2D: Boolean;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: TVec3;
  F48: TVec3;
  F54: Integer;
  F58: TVec3;
  F64: Boolean;
  F68: Integer;
  constructor Create;
end;
var dep_008FC308: ^TVec3;
implementation
constructor TV00792184.Create;
begin
  inherited Create;
  F4 := 0;
  F8 := 0;
  FC := 0;
  F10 := 0;
  F14 := dep_008FC308^;
  F20 := dep_008FC308^;
  F2C := False;
  F2D := False;
  F30 := 0;
  F34 := 0;
  F38 := 0;
  F3C := dep_008FC308^;
  F48 := dep_008FC308^;
  F54 := 0;
  F58 := dep_008FC308^;
  F64 := False;
  F68 := 0;
end;
end.
