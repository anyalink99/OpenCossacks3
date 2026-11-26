unit GB0061F2BC;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  F4, F8: Integer;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: TVec3;
  F28: Boolean;
  F2C: Integer;
  F30: Integer;
  F34: TVec3;
  F40: TVec3;
  F4C: Boolean;
  F50: Integer;
  constructor Create;
end;
var
  dep_008FC308: PVec3;
implementation
constructor TP.Create; begin end;
constructor TX.Create;
begin
  inherited Create;
  F10 := 1;
  FC := 0;
  F14 := 0;
  F1C := dep_008FC308^;
  F18 := 0.4;
  F28 := False;
  F2C := 0;
  F34 := dep_008FC308^;
  F40 := dep_008FC308^;
  F4C := False;
  F50 := 1;
  F30 := 0;
end;
end.
