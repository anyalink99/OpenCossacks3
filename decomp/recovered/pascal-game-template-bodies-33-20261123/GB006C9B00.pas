unit GB006C9B00;
interface
type
TW006C9B00_0 = class;
TV006C9B00 = class;
TW006C9B00_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006C9B00 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Byte;
  F21: Byte;
  F22: Byte;
  F23: Byte;
  F24: Byte;
  F25: Byte;
  F26: Byte;
  F27: Byte;
  F28: Byte;
  F29: Byte;
  Pad1: array[0..33] of Byte;
  F4C: Byte;
  Pad2: array[0..18] of Byte;
  F60: Byte;
  F61: Byte;
  F62: Byte;
  F63: Byte;
  F64: Byte;
  procedure dep_004CC92C(P0: Byte);
  procedure dep_006C910C(P0: Byte);
  procedure sub_006C9B00(A: TW006C9B00_0; B: Byte);
end;
implementation
function TW006C9B00_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006C9B00.dep_004CC92C(P0: Byte);
begin end;
procedure TV006C9B00.dep_006C910C(P0: Byte);
begin end;
procedure TV006C9B00.sub_006C9B00(A: TW006C9B00_0; B: Byte);
begin
  if A.dep_0040BE30('InEnabled') then begin
F28 := B;
end else begin
if A.dep_0040BE30('OutEnabled') then begin
F29 := B;
end else begin
if (A.dep_0040BE30('ZWrite')) or (A.dep_0040BE30('UseZWrite')) then begin
F60 := B;
end else begin
if A.dep_0040BE30('UseBlend') then begin
F61 := B;
end else begin
if A.dep_0040BE30('UseAlpha') then begin
F62 := B;
end else begin
if A.dep_0040BE30('UseColor') then begin
F63 := B;
end else begin
if A.dep_0040BE30('UseCull') then begin
F64 := B;
end else begin
if A.dep_0040BE30('IgnoreFrameBlend') then begin
F4C := B;
end else begin
if (A.dep_0040BE30('RenderDeferred')) or (A.dep_0040BE30('Deferred')) then begin
dep_004CC92C(B);
end else begin
if A.dep_0040BE30('OnInEndReachedDisable') then begin
F20 := B;
end else begin
if A.dep_0040BE30('OnInEndReachedFreeEffect') then begin
F21 := B;
end else begin
if A.dep_0040BE30('OnInEndReachedFreeOwner') then begin
F22 := B;
end else begin
if A.dep_0040BE30('OnOutEndReachedDisable') then begin
F23 := B;
end else begin
if A.dep_0040BE30('OnOutEndReachedFreeEffect') then begin
F24 := B;
end else begin
if A.dep_0040BE30('OnOutEndReachedFreeOwner') then begin
F25 := B;
end else begin
if A.dep_0040BE30('OnInEndReachedInvisible') then begin
F26 := B;
end else begin
if A.dep_0040BE30('OnOutEndReachedInvisible') then begin
F27 := B;
end else begin
if not A.dep_0040BE30('UseOwnerAlpha') then Exit;
dep_006C910C(B);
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
