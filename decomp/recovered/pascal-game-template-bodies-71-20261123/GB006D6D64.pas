unit GB006D6D64;
interface
type
TV006D6D64 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Single;
  Pad1: array[0..3] of Byte;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: Single;
  F34: Single;
  F38: Single;
  F3C: Single;
  Pad2: array[0..31] of Byte;
  F60: Single;
  F64: Single;
  procedure sub_006D6D64(const Name: AnsiString; Value: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
procedure TV006D6D64.sub_006D6D64(const Name: AnsiString; Value: Single);
begin
  if dep_0040BE30(Name, 'LerpTime') then F24 := Value
  else if dep_0040BE30(Name, 'StartAlpha') then F28 := Value
  else if dep_0040BE30(Name, 'MinAlpha') then F2C := Value
  else if dep_0040BE30(Name, 'MaxAlpha') then F30 := Value
  else if dep_0040BE30(Name, 'MinDist') then F34 := Value
  else if dep_0040BE30(Name, 'MaxDist') then F38 := Value
  else if dep_0040BE30(Name, 'Radius') then F3C := Value
  else if dep_0040BE30(Name, 'ScaleBoundingObj') then F18 := Value
  else if dep_0040BE30(Name, 'ScaleBoundingOwn') then F20 := Value
  else if dep_0040BE30(Name, 'FilterBoundMin') then F60 := Value
  else if dep_0040BE30(Name, 'FilterBoundMax') then F64 := Value;
end;
end.
