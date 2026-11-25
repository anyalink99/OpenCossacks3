unit GB00623714;
interface
type
TV00623714 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  Pad1: array[0..3] of Byte;
  F14: Single;
  Pad2: array[0..3] of Byte;
  F1C: Single;
  Pad3: array[0..47] of Byte;
  F50: Single;
  F54: Single;
  Pad4: array[0..23] of Byte;
  F70: Single;
  F74: Single;
  function dep_00620ABC(const Name: AnsiString): Single;
  function sub_00623714(const Name: AnsiString): Single;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function TV00623714.dep_00620ABC(const Name: AnsiString): Single;
begin Result := 0; end;
function TV00623714.sub_00623714(const Name: AnsiString): Single;
begin
  if dep_0040BE30(Name, 'HEnergy') then Result := Sqr(F50) / 2
  else if dep_0040BE30(Name, 'VEnergy') then Result := Sqr(F14) / 2
  else if dep_0040BE30(Name, 'Speed') then Result := FC
  else if dep_0040BE30(Name, 'HSpeed') then Result := F50
  else if dep_0040BE30(Name, 'VSpeed') then Result := F14
  else if dep_0040BE30(Name, 'HDeceleration') then Result := F54
  else if dep_0040BE30(Name, 'VDeceleration') then Result := F1C
  else if dep_0040BE30(Name, 'OnceEnergyLoss') then Result := F70
  else if dep_0040BE30(Name, 'DecFactor') then Result := F74
  else Result := dep_00620ABC(Name);
end;
end.
