unit GB0087BA2C;
interface
type
TW0087BA2C_0 = class;
TV0087BA2C = class;
TW0087BA2C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0087BA2C = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: Single;
  F40: Single;
  Pad1: array[0..67] of Byte;
  F88: Single;
  F8C: Single;
  Pad2: array[0..7] of Byte;
  F98: Single;
  F9C: Single;
  FA0: Single;
  FA4: Single;
  FA8: Double;
  FB0: Double;
  FB8: Single;
  FBC: Single;
  Pad3: array[0..47] of Byte;
  FF0: Single;
  FF4: Single;
  FF8: Single;
  FFC: Single;
  F100: Single;
  Pad4: array[0..3] of Byte;
  F108: Double;
  F110: Double;
  procedure sub_0087BA2C(A: TW0087BA2C_0; B: Integer; S0: Single);
end;
implementation
function TW0087BA2C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0087BA2C.sub_0087BA2C(A: TW0087BA2C_0; B: Integer; S0: Single);
begin
  if A.dep_0040BE30('Floor') then begin
F3C := S0;
end else begin
if A.dep_0040BE30('PositionDispersion') then begin
F40 := S0;
end else begin
if A.dep_0040BE30('FountainSizeMin') then begin
F88 := S0;
end else begin
if A.dep_0040BE30('FountainSizeMax') then begin
F8C := S0;
end else begin
if A.dep_0040BE30('BoundingFactorMin') then begin
F9C := S0;
end else begin
if A.dep_0040BE30('BoundingFactorMax') then begin
F98 := S0;
end else begin
if A.dep_0040BE30('ParticleMassMin') then begin
FA0 := S0;
end else begin
if A.dep_0040BE30('ParticleMassMax') then begin
FA4 := S0;
end else begin
if A.dep_0040BE30('TimesFactorMin') then begin
FA8 := S0;
end else begin
if A.dep_0040BE30('TimesFactorMax') then begin
FB0 := S0;
end else begin
if A.dep_0040BE30('LifeFactorMin') then begin
FB8 := S0;
end else begin
if A.dep_0040BE30('LifeFactorMax') then begin
FBC := S0;
end else begin
if A.dep_0040BE30('Gravity') then begin
FF0 := S0;
end else begin
if A.dep_0040BE30('StartScale') then begin
FF4 := S0;
end else begin
if A.dep_0040BE30('StopScale') then begin
FF8 := S0;
end else begin
if A.dep_0040BE30('PowerScale') then begin
FFC := S0;
end else begin
if A.dep_0040BE30('PowerColor') then begin
F100 := S0;
end else begin
if A.dep_0040BE30('NewTime') then begin
F108 := S0;
end else begin
if not A.dep_0040BE30('DeltaTime') then Exit;
F110 := S0;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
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
