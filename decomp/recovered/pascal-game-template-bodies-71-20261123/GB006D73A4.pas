unit GB006D73A4;
interface
type
TV006D73A4 = class(TObject)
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
  function sub_006D73A4(const Name: AnsiString): Single;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function TV006D73A4.sub_006D73A4(const Name: AnsiString): Single;
begin
  if dep_0040BE30(Name, 'LerpTime') then Result := F24
  else if dep_0040BE30(Name, 'StartAlpha') then Result := F28
  else if dep_0040BE30(Name, 'MinAlpha') then Result := F2C
  else if dep_0040BE30(Name, 'MaxAlpha') then Result := F30
  else if dep_0040BE30(Name, 'MinDist') then Result := F34
  else if dep_0040BE30(Name, 'MaxDist') then Result := F38
  else if dep_0040BE30(Name, 'Radius') then Result := F3C
  else if dep_0040BE30(Name, 'ScaleBoundingObj') then Result := F18
  else if dep_0040BE30(Name, 'ScaleBoundingOwn') then Result := F20
  else if dep_0040BE30(Name, 'FilterBoundMin') then Result := F60
  else if dep_0040BE30(Name, 'FilterBoundMax') then Result := F64
  else Result := 0;
end;
end.
