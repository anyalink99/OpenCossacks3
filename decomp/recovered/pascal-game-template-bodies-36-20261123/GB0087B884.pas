unit GB0087B884;
interface
type
TW0087B884_0 = class;
TV0087B884 = class;
TW0087B884_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0087B884 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  Pad1: array[0..83] of Byte;
  F90: Integer;
  F94: Integer;
  procedure sub_0087B884(A: TW0087B884_0; B: Integer);
end;
implementation
function TW0087B884_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0087B884.sub_0087B884(A: TW0087B884_0; B: Integer);
begin
  if A.dep_0040BE30('MaxParticles') then begin
F20 := B;
end else begin
if A.dep_0040BE30('AddPerTime') then begin
F24 := B;
end else begin
if A.dep_0040BE30('DelPerTime') then begin
F28 := B;
end else begin
if A.dep_0040BE30('VelocityMax') then begin
F2C := B;
end else begin
if A.dep_0040BE30('VelocityMin') then begin
F30 := B;
end else begin
if A.dep_0040BE30('AngleStartMax') then begin
F34 := B;
end else begin
if A.dep_0040BE30('AngleStartMin') then begin
F38 := B;
end else begin
if A.dep_0040BE30('ParticlesSizeMax') then begin
F90 := B;
end else begin
if not A.dep_0040BE30('ParticlesSizeMin') then Exit;
F94 := B;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end.
