unit GB006235E0;
interface
type
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58, F59, F5A: Boolean;
  Pad1: array[0..$78-$5B-1] of Byte;
  F78: Boolean;
  function dep_006241E8: Boolean;
  function dep_00624398: Boolean;
  function dep_006209DC(const S: AnsiString): Boolean;
  function sub_006235E0(const S: AnsiString): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.dep_006241E8: Boolean; begin Result := False; end;
function TX.dep_00624398: Boolean; begin Result := False; end;
function TX.dep_006209DC(const S: AnsiString): Boolean; begin Result := False; end;
function TX.sub_006235E0(const S: AnsiString): Boolean;
begin
  Self := Self;
  if dep_0040BE30(S, 'Fallen') then begin Result := F59; Exit; end;
  if dep_0040BE30(S, 'IsThrown') then Result := F58
  else if dep_0040BE30(S, 'RotateToTangent') then Result := F5A
  else if dep_0040BE30(S, 'CalcSpeedByDirAndTrgPos') then Result := dep_006241E8
  else if dep_0040BE30(S, 'CalcDirByHSpeedAndTrgPos') then Result := dep_00624398
  else if dep_0040BE30(S, 'RayCastWater') then Result := F78
  else Result := dep_006209DC(S);
end;
end.
