unit GB0087B770;
interface
type
TW0087B770_0 = class;
TV0087B770 = class;
TW0087B770_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0087B770 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Boolean;
  Pad1: array[0..166] of Byte;
  FC0: Boolean;
  FC1: Boolean;
  Pad2: array[0..33] of Byte;
  FE4: Boolean;
  FE5: Boolean;
  Pad3: array[0..57] of Byte;
  F120: Double;
  procedure sub_0087B770(A: TW0087B770_0; B: Boolean);
end;
implementation
function TW0087B770_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0087B770.sub_0087B770(A: TW0087B770_0; B: Boolean);
begin
  if A.dep_0040BE30('Actived') then begin
F18 := B;
end else begin
if A.dep_0040BE30('Bounding') then begin
FC0 := B;
end else begin
if A.dep_0040BE30('Relative') then begin
FC1 := B;
end else begin
if A.dep_0040BE30('ZWrite') then begin
FE4 := B;
end else begin
if A.dep_0040BE30('ZTest') then begin
FE5 := B;
end else begin
if not A.dep_0040BE30('OnCalcFloor') then Exit;
if B then Exit;
F120 := 0;
end;
end;
end;
end;
end;
end;
end.
