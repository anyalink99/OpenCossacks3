unit GB00623220;
interface
type
TW00623220_0 = class;
TV00623220 = class;
TW00623220_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00623220 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Single;
  Pad1: array[0..3] of Byte;
  F1C: Single;
  Pad2: array[0..47] of Byte;
  F50: Single;
  F54: Single;
  Pad3: array[0..23] of Byte;
  F70: Single;
  F74: Single;
  procedure dep_00620744(P0: TObject; P1: Single);
  procedure sub_00623220(A: TW00623220_0; B: Integer; S0: Single);
end;
implementation
function TW00623220_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00623220.dep_00620744(P0: TObject; P1: Single);
begin end;
procedure TV00623220.sub_00623220(A: TW00623220_0; B: Integer; S0: Single);
begin
  if A.dep_0040BE30('HSpeed') then begin
F50 := S0;
end else begin
if A.dep_0040BE30('VSpeed') then begin
F14 := S0;
end else begin
if A.dep_0040BE30('HDeceleration') then begin
F54 := S0;
end else begin
if A.dep_0040BE30('VDeceleration') then begin
F1C := S0;
end else begin
if A.dep_0040BE30('OnceEnergyLoss') then begin
F70 := S0;
end else begin
if A.dep_0040BE30('DecFactor') then begin
F74 := S0;
end else begin
dep_00620744(A, S0);
end;
end;
end;
end;
end;
end;
end;
end.
