unit GB0087ED44;
interface
type
TW0087ED44_0 = class;
TV0087ED44 = class;
TW0087ED44_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0087ED44 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: Byte;
  F49: Byte;
  Pad1: array[0..1] of Byte;
  F4C: AnsiString;
  procedure sub_0087ED44(A: TW0087ED44_0; B: AnsiString);
end;
function dep_0040BE30(const P0: AnsiString; const P1: AnsiString): Boolean;
implementation
function TW0087ED44_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function dep_0040BE30(const P0: AnsiString; const P1: AnsiString): Boolean;
begin Result := False; end;
procedure TV0087ED44.sub_0087ED44(A: TW0087ED44_0; B: AnsiString);
var L0: Byte;
begin
  if dep_0040BE30(B, 'bmOpaque') then begin
L0 := 0;
end else begin
if dep_0040BE30(B, 'bmTransparency') then begin
L0 := 1;
end else begin
if dep_0040BE30(B, 'bmAdditive') then begin
L0 := 2;
end else begin
if dep_0040BE30(B, 'bmAlphaTest50') then begin
L0 := 3;
end else begin
if dep_0040BE30(B, 'bmAlphaTest100') then begin
L0 := 4;
end else begin
if dep_0040BE30(B, 'bmModulate') then begin
L0 := 5;
end else begin
L0 := 0;
end;
end;
end;
end;
end;
end;
  if A.dep_0040BE30('CoreBlendingMode') then begin
F48 := L0;
end else begin
if A.dep_0040BE30('GlowBlendingMode') then begin
F49 := L0;
end else begin
if not A.dep_0040BE30('OnCalcPointState') then Exit;
F4C := B;
end;
end;
end;
end.
