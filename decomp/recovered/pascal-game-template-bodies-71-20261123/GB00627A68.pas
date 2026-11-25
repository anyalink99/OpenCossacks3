unit GB00627A68;
interface
type
TV00627A68 = class(TObject)
  PadC: array[0..7] of Byte;
  FC: Single;
  Pad1C: array[0..11] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  Pad38: array[0..11] of Byte;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  Pad54: array[0..11] of Byte;
  F54: Single;
  F58: Single;
  F5C: Single;
  F60: Single;
  F64: Single;
  function sub_00627A68(const Name: AnsiString): Single;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TV00627A68.sub_00627A68(const Name: AnsiString): Single;
begin
  if dep_0040BE30(Name, 'StartTime') then Result := FC
  else if dep_0040BE30(Name, 'StartWidth') then Result := F1C
  else if dep_0040BE30(Name, 'StartHeight') then Result := F20
  else if dep_0040BE30(Name, 'StartTexRoll') then Result := F24
  else if dep_0040BE30(Name, 'LifeTime') then Result := F28
  else if dep_0040BE30(Name, 'LifeWidth') then Result := F38
  else if dep_0040BE30(Name, 'LifeHeight') then Result := F3C
  else if dep_0040BE30(Name, 'LifeTexRoll') then Result := F40
  else if dep_0040BE30(Name, 'EndTime') then Result := F44
  else if dep_0040BE30(Name, 'EndWidth') then Result := F54
  else if dep_0040BE30(Name, 'EndHeight') then Result := F58
  else if dep_0040BE30(Name, 'EndTexRoll') then Result := F5C
  else if dep_0040BE30(Name, 'TimeBegin') then Result := F60
  else if dep_0040BE30(Name, 'TimeCurr') then Result := F64
  else Result := 0;
end;
end.
