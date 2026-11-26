unit GB0087C04C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TVec3;
  F50: TVec3;
  F5C: TVec3;
  procedure sub_0087C04C(const Name: AnsiString; X, Y, Z: Single);
end;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TX.sub_0087C04C(const Name: AnsiString; X, Y, Z: Single);
begin
  if dep_0040BE30(Name, 'PositionDispersionRange') then F44 := dep_004A2144(X, Y, Z)
  else if dep_0040BE30(Name, 'Offset') then F50 := dep_004A2144(X, Y, Z)
  else if dep_0040BE30(Name, 'ScaleFactor') then F5C := dep_004A2144(X, Y, Z);
end;
end.