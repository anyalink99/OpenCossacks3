unit GB005F1E40;
interface
type
TW1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
end;
TV005F1E40 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Integer;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: TW1;
  F24: TW1;
  function sub_005F1E40(const Name: AnsiString): Single;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function TV005F1E40.sub_005F1E40(const Name: AnsiString): Single;
begin
  if dep_0040BE30(Name, 'Mass') then Result := FC
  else if dep_0040BE30(Name, 'TurnSpeed') then Result := F14
  else if dep_0040BE30(Name, 'RollSpeed') then Result := F18
  else if dep_0040BE30(Name, 'PitchSpeed') then Result := F1C
  else if dep_0040BE30(Name, 'TranslationDampingConstant') then Result := F20.F18
  else if dep_0040BE30(Name, 'TranslationDampingLinear') then Result := F20.F1C
  else if dep_0040BE30(Name, 'TranslationDampingQuadratic') then Result := F20.F20
  else if dep_0040BE30(Name, 'RotationDampingConstant') then Result := F24.F18
  else if dep_0040BE30(Name, 'RotationDampingLinear') then Result := F24.F1C
  else if dep_0040BE30(Name, 'RotationDampingQuadratic') then Result := F24.F20
  else Result := 0;
end;
end.
