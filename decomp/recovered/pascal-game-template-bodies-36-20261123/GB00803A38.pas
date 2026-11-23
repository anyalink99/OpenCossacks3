unit GB00803A38;
interface
type
TW00803A38_0 = class;
TV00803A38 = class;
TW00803A38_2 = class;
TW00803A38_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00803A38 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00803A38_2;
  procedure sub_00803A38(A: TW00803A38_0; B: Byte);
end;
TW00803A38_2 = class(TObject)
  Pad0: array[0..56312] of Byte;
  FDBFD: Byte;
  FDBFE: Byte;
  FDBFF: Byte;
  FDC00: Byte;
  FDC01: Byte;
  Pad1: array[0..17] of Byte;
  FDC14: Byte;
  FDC15: Byte;
  FDC16: Byte;
  procedure dep_008030E4(P0: Byte);
  procedure dep_00803148(P0: Byte);
end;
implementation
function TW00803A38_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW00803A38_2.dep_008030E4(P0: Byte);
begin end;
procedure TW00803A38_2.dep_00803148(P0: Byte);
begin end;
procedure TV00803A38.sub_00803A38(A: TW00803A38_0; B: Byte);
begin
  if A.dep_0040BE30('AlphaFade') then begin
F14.dep_008030E4(B);
end else begin
if A.dep_0040BE30('Enabled') then begin
F14.dep_00803148(B);
end else begin
if A.dep_0040BE30('ZWrite') then begin
F14.FDBFD := B;
end else begin
if A.dep_0040BE30('ZTest') then begin
F14.FDBFE := B;
end else begin
if A.dep_0040BE30('UVRepeat') then begin
F14.FDBFF := B;
end else begin
if A.dep_0040BE30('Finish') then begin
F14.FDC00 := B;
end else begin
if A.dep_0040BE30('UseDiff') then begin
F14.FDC01 := B;
end else begin
if A.dep_0040BE30('UseTLF') then begin
F14.FDC14 := B;
end else begin
if A.dep_0040BE30('UseAnim') then begin
F14.FDC15 := B;
end else begin
if not A.dep_0040BE30('AnimIgnoreBlend') then Exit;
F14.FDC16 := B;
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
