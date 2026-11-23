unit GB006CE3F8;
interface
type
TW006CE3F8_0 = class;
TV006CE3F8 = class;
TW006CE3F8_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006CE3F8 = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: Byte;
  F2D: Byte;
  F2E: Byte;
  F2F: Byte;
  F30: Byte;
  F31: Byte;
  Pad1: array[0..41] of Byte;
  F5C: Byte;
  F5D: Byte;
  F5E: Byte;
  F5F: Byte;
  procedure dep_006CD350(P0: Byte);
  procedure dep_006CD370(P0: Byte);
  procedure dep_006CD390(P0: Byte);
  procedure dep_006CD3B0(P0: Byte);
  procedure dep_006CD3D0(P0: Byte);
  procedure dep_006CD3F0(P0: Byte);
  procedure dep_006CD410(P0: Byte);
  procedure dep_006CD430(P0: Byte);
  procedure dep_006CD450(P0: Byte);
  procedure dep_006CD470(P0: Byte);
  procedure dep_006CD490(P0: Byte);
  procedure dep_006CD4B0(P0: Byte);
  procedure dep_006CD4D0(P0: Byte);
  procedure dep_006CD4EC(P0: Byte);
  procedure dep_006CD508(P0: Byte);
  procedure dep_006CD528(P0: Byte);
  procedure dep_006CD548(P0: Byte);
  procedure dep_004CC92C(P0: Byte);
  procedure dep_006CCD78(P0: Byte);
  procedure sub_006CE3F8(A: TW006CE3F8_0; B: Byte);
end;
implementation
function TW006CE3F8_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006CE3F8.dep_006CD350(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD370(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD390(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD3B0(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD3D0(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD3F0(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD410(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD430(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD450(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD470(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD490(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD4B0(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD4D0(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD4EC(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD508(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD528(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CD548(P0: Byte);
begin end;
procedure TV006CE3F8.dep_004CC92C(P0: Byte);
begin end;
procedure TV006CE3F8.dep_006CCD78(P0: Byte);
begin end;
procedure TV006CE3F8.sub_006CE3F8(A: TW006CE3F8_0; B: Byte);
begin
  if A.dep_0040BE30('UseAmbient') then begin
dep_006CD350(B);
end else begin
if A.dep_0040BE30('UseDiffuse') then begin
dep_006CD370(B);
end else begin
if A.dep_0040BE30('UseEmission') then begin
dep_006CD390(B);
end else begin
if A.dep_0040BE30('UseSpecular') then begin
dep_006CD3B0(B);
end else begin
if A.dep_0040BE30('UseAlphaChannel') then begin
dep_006CD3D0(B);
end else begin
if A.dep_0040BE30('UseShininess') then begin
dep_006CD3F0(B);
end else begin
if A.dep_0040BE30('UseTexOffset') then begin
dep_006CD410(B);
end else begin
if A.dep_0040BE30('UseTexScale') then begin
dep_006CD430(B);
end else begin
if A.dep_0040BE30('UseShaderID') then begin
dep_006CD450(B);
end else begin
if A.dep_0040BE30('UseBlendMode') then begin
dep_006CD470(B);
end else begin
if A.dep_0040BE30('UseColor') then begin
dep_006CD490(B);
end else begin
if A.dep_0040BE30('UseJustColorIfNoLight') then begin
dep_006CD4B0(B);
end else begin
if A.dep_0040BE30('UseFrontFace') then begin
dep_006CD4D0(B);
end else begin
if A.dep_0040BE30('UseBackFace') then begin
dep_006CD4EC(B);
end else begin
if A.dep_0040BE30('UseIgnoreFog') then begin
dep_006CD508(B);
end else begin
if A.dep_0040BE30('UseNoLighting') then begin
dep_006CD528(B);
end else begin
if A.dep_0040BE30('UseCullFace') then begin
dep_006CD548(B);
end else begin
if A.dep_0040BE30('Enable') then begin
F2C := B;
end else begin
if A.dep_0040BE30('Loop') then begin
F2D := B;
end else begin
if A.dep_0040BE30('LoopBackward') then begin
F2E := B;
end else begin
if A.dep_0040BE30('BounceBackward') then begin
F2F := B;
end else begin
if A.dep_0040BE30('ZWrite') then begin
F30 := B;
end else begin
if A.dep_0040BE30('ZTest') then begin
F31 := B;
end else begin
if (A.dep_0040BE30('RenderDeferred')) or (A.dep_0040BE30('Deferred')) then begin
dep_004CC92C(B);
end else begin
if A.dep_0040BE30('OnEndReachedDisable') then begin
F5C := B;
end else begin
if A.dep_0040BE30('OnEndReachedFreeEffect') then begin
F5D := B;
end else begin
if A.dep_0040BE30('OnEndReachedFreeOwner') then begin
F5E := B;
end else begin
if A.dep_0040BE30('OnEndReachedInvisible') then begin
F5F := B;
end else begin
if not A.dep_0040BE30('UseOwnerAlpha') then Exit;
dep_006CCD78(B);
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
