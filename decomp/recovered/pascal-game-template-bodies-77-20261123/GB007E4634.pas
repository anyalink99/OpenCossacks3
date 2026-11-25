unit GB007E4634;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TD = class(TObject) constructor dep_00404544; end; TDC = class of TD;
TV007E4634 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: TVec3;
  F1C: Single;
  F20: Integer;
  F24: TD;
  F28: TD;
  F2C: Boolean;
  F30: TVec3;
  F3C: TVec3;
  F48: Single;
  F4C: Boolean;
  F50: TVec3;
  F5C: Single;
  F60: Boolean;
  F64: Integer;
  constructor Create;
end;
var dep_008FC308: PVec3;
var dep_008FC834: PVec3;
var dep_004229D8: TDC;
var dep_00422354: TDC;
implementation
constructor TD.dep_00404544; begin end;
constructor TV007E4634.Create;
begin
  inherited Create;
  F4 := -1;
  F8 := '';
  F10 := dep_008FC308^;
  F1C := 1.0;
  F20 := -1;
  F24 := dep_004229D8.dep_00404544;
  F28 := dep_00422354.dep_00404544;
  F2C := False;
  F30 := dep_008FC308^;
  F3C := dep_008FC834^;
  F48 := 180.0;
  F4C := True;
  F50 := dep_008FC308^;
  F5C := 3.4E38;
  F60 := False;
  F64 := 0;
end;
end.
