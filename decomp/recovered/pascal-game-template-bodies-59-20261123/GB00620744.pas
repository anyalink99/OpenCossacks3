unit GB00620744;
interface
type
TW00620744_0 = class;
TV00620744 = class;
TW00620744_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00620744 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  Pad1: array[0..3] of Byte;
  F1C: Single;
  F20: Single;
  Pad2: array[0..23] of Byte;
  F3C: Single;
  F40: Single;
  F44: Single;
  Pad3: array[0..3] of Byte;
  F4C: Single;
  procedure dep_0062064C(P0: Single);
  procedure sub_00620744(A: TW00620744_0; B: Integer; S0: Single);
end;
implementation
function TW00620744_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00620744.dep_0062064C(P0: Single);
begin end;
procedure TV00620744.sub_00620744(A: TW00620744_0; B: Integer; S0: Single);
begin
  if A.dep_0040BE30('Speed') then begin
FC := S0;
end else begin
if A.dep_0040BE30('Deceleration') then begin
F10 := S0;
end else begin
if A.dep_0040BE30('VSpeed') then begin
F14 := S0;
end else begin
if A.dep_0040BE30('VDeceleration') then begin
F1C := S0;
end else begin
if A.dep_0040BE30('Height') then begin
F20 := S0;
end else begin
if A.dep_0040BE30('ProgressDeltaTime') then begin
dep_0062064C(S0);
end else begin
if A.dep_0040BE30('Gravity') then begin
F3C := S0;
end else begin
if A.dep_0040BE30('EnergyLoss') then begin
F40 := S0;
end else begin
if A.dep_0040BE30('RotationSpeed') then begin
F44 := S0;
end else begin
if not A.dep_0040BE30('Radius') then Exit;
F4C := S0;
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
