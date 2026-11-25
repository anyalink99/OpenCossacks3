unit GB00620ABC;
interface
type
TV00620ABC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  Pad1: array[0..19] of Byte;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: Single;
  F4C: Single;
  function sub_00620ABC(const Name: AnsiString): Single;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function TV00620ABC.sub_00620ABC(const Name: AnsiString): Single;
begin
  if dep_0040BE30(Name, 'Speed') then Result := FC
  else if dep_0040BE30(Name, 'Deceleration') then Result := F10
  else if dep_0040BE30(Name, 'VSpeed') then Result := F14
  else if dep_0040BE30(Name, 'VDeceleration') then Result := F1C
  else if dep_0040BE30(Name, 'Height') then Result := F20
  else if dep_0040BE30(Name, 'ProgressDeltaTime') then Result := F38
  else if dep_0040BE30(Name, 'Gravity') then Result := F3C
  else if dep_0040BE30(Name, 'EnergyLoss') then Result := F40
  else if dep_0040BE30(Name, 'RotationSpeed') then Result := F44
  else if dep_0040BE30(Name, 'Radius') then Result := F4C
  else Result := 0;
end;
end.
