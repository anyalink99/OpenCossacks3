unit GB006D3360;
interface
type
TW006D3360_0 = class;
TV006D3360 = class;
TW006D3360_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006D3360 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  Pad1: array[0..100] of Byte;
  F76: Byte;
  F77: Byte;
  F78: Byte;
  F79: Byte;
  F7A: Byte;
  F7B: Byte;
  F7C: Byte;
  F7D: Byte;
  F7E: Byte;
  F7F: Byte;
  F80: Byte;
  F81: Byte;
  F82: Byte;
  F83: Byte;
  procedure dep_004CC92C(P0: Byte);
  procedure sub_006D3360(A: TW006D3360_0; B: Byte);
end;
implementation
function TW006D3360_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006D3360.dep_004CC92C(P0: Byte);
begin end;
procedure TV006D3360.sub_006D3360(A: TW006D3360_0; B: Byte);
begin
  if A.dep_0040BE30('Multitexture') then begin
F10 := B;
end else begin
if A.dep_0040BE30('UseAmbient') then begin
F76 := B;
end else begin
if A.dep_0040BE30('UseDiffuse') then begin
F77 := B;
end else begin
if A.dep_0040BE30('UseEmission') then begin
F78 := B;
end else begin
if A.dep_0040BE30('UseSpecular') then begin
F79 := B;
end else begin
if A.dep_0040BE30('UseAlphaChannel') then begin
F7A := B;
end else begin
if A.dep_0040BE30('UseShininess') then begin
F7B := B;
end else begin
if A.dep_0040BE30('UseBlendMode') then begin
F7C := B;
end else begin
if A.dep_0040BE30('UseColor') then begin
F7D := B;
end else begin
if A.dep_0040BE30('UseJustColorIfNoLight') then begin
F7E := B;
end else begin
if A.dep_0040BE30('UseFrontFace') then begin
F7F := B;
end else begin
if A.dep_0040BE30('UseBackFace') then begin
F80 := B;
end else begin
if A.dep_0040BE30('UseIgnoreFog') then begin
F81 := B;
end else begin
if A.dep_0040BE30('UseNoLighting') then begin
F82 := B;
end else begin
if A.dep_0040BE30('UseCullFace') then begin
F83 := B;
end else begin
if not A.dep_0040BE30('RenderDeferred') then begin
if not A.dep_0040BE30('Deferred') then Exit;
end;
dep_004CC92C(B);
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
