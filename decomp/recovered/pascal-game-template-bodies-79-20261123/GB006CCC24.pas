unit GB006CCC24;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TV006CCC24 = class(TObject)
  F4: TVec4;
  F14: TVec4;
  F24: TVec4;
  F34: TVec4;
  F44: Single;
  F48: Integer;
  F4C: TVec3;
  F58: TVec3;
  F64: TVec4;
  F74: Integer;
  F78: Single;
  F7C: Integer;
  constructor Create;
end;
var dep_008FCAC0, dep_008FBD2C, dep_008FC9DC, dep_008FCE14: ^TVec4;
var dep_008FC308, dep_008FBA84: ^TVec3;
implementation
constructor TV006CCC24.Create;
begin
  F4 := dep_008FCAC0^;
  F14 := dep_008FBD2C^;
  F24 := dep_008FC9DC^;
  F34 := dep_008FC9DC^;
  F44 := 1.0;
  F48 := 1;
  F4C := dep_008FC308^;
  F58 := dep_008FBA84^;
  F64 := dep_008FCE14^;
  F74 := 0;
  F78 := 1.0;
  F7C := 0;
  inherited Create;
end;
end.
