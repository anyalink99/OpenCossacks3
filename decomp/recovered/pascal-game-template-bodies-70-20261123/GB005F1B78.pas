unit GB005F1B78;
interface
type
TW005F1B78_2 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
end;
TV005F1B78 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  Pad1: array[0..3] of Byte;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: TW005F1B78_2;
  F24: TW005F1B78_2;
  procedure sub_005F1B78(const Name: AnsiString; V: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
procedure TV005F1B78.sub_005F1B78(const Name: AnsiString; V: Single);
begin
  if dep_0040BE30(Name, 'Mass') then
    FC := V
  else if dep_0040BE30(Name, 'TurnSpeed') then
    F14 := V
  else if dep_0040BE30(Name, 'RollSpeed') then
    F18 := V
  else if dep_0040BE30(Name, 'PitchSpeed') then
    F1C := V
  else if dep_0040BE30(Name, 'TranslationDampingConstant') then
    F20.F18 := V
  else if dep_0040BE30(Name, 'TranslationDampingLinear') then
    F20.F1C := V
  else if dep_0040BE30(Name, 'TranslationDampingQuadratic') then
    F20.F20 := V
  else if dep_0040BE30(Name, 'RotationDampingConstant') then
    F24.F18 := V
  else if dep_0040BE30(Name, 'RotationDampingLinear') then
    F24.F1C := V
  else if dep_0040BE30(Name, 'RotationDampingQuadratic') then
    F24.F20 := V;
end;
end.
