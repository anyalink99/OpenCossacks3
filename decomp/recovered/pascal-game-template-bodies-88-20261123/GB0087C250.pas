unit GB0087C250;
//sym TX.sub_0087C250
interface
type
TX = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  F1C, F20, F24, F28, F2C, F30, F34, F38: Integer;
  Pad2: array[0..$90-$3C-1] of Byte;
  F90, F94: Integer;
  function sub_0087C250(const Name: AnsiString): Integer;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0087C250(const Name: AnsiString): Integer;
begin
  if dep_0040BE30(Name, 'NbParticles') then
    Result := F1C
  else if dep_0040BE30(Name, 'MaxParticles') then
    Result := F20
  else if dep_0040BE30(Name, 'AddPerTime') then
    Result := F24
  else if dep_0040BE30(Name, 'DelPerTime') then
    Result := F28
  else if dep_0040BE30(Name, 'VelocityMax') then
    Result := F2C
  else if dep_0040BE30(Name, 'VelocityMin') then
    Result := F30
  else if dep_0040BE30(Name, 'AngleStartMax') then
    Result := F34
  else if dep_0040BE30(Name, 'AngleStartMin') then
    Result := F38
  else if dep_0040BE30(Name, 'ParticlesSizeMax') then
    Result := F90
  else if dep_0040BE30(Name, 'ParticlesSizeMin') then
    Result := F94;
end;
end.
