//sym TV00627618.sub_00627618
unit GB00627618;
interface
type
TV00627618 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  Pad1: array[0..11] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  Pad5: array[0..11] of Byte;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  Pad9: array[0..11] of Byte;
  F54: Single;
  F58: Single;
  F5C: Single;
  F60: Single;
  F64: Single;
  procedure sub_00627618(const Name: AnsiString; V: Single);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TV00627618.sub_00627618(const Name: AnsiString; V: Single);
begin
  if dep_0040BE30(Name, 'StartTime') then FC := V
  else if dep_0040BE30(Name, 'StartWidth') then F1C := V
  else if dep_0040BE30(Name, 'StartHeight') then F20 := V
  else if dep_0040BE30(Name, 'StartTexRoll') then F24 := V
  else if dep_0040BE30(Name, 'LifeTime') then F28 := V
  else if dep_0040BE30(Name, 'LifeWidth') then F38 := V
  else if dep_0040BE30(Name, 'LifeHeight') then F3C := V
  else if dep_0040BE30(Name, 'LifeTexRoll') then F40 := V
  else if dep_0040BE30(Name, 'EndTime') then F44 := V
  else if dep_0040BE30(Name, 'EndWidth') then F54 := V
  else if dep_0040BE30(Name, 'EndHeight') then F58 := V
  else if dep_0040BE30(Name, 'EndTexRoll') then F5C := V
  else if dep_0040BE30(Name, 'TimeBegin') then F60 := V
  else if dep_0040BE30(Name, 'TimeCurr') then F64 := V;
end;
end.
