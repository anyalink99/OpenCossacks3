unit GB006D6ACC;
interface
type
TW006D6ACC_0 = class;
TV006D6ACC = class;
TW006D6ACC_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006D6ACC = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Byte;
  F15: Byte;
  F16: Byte;
  Pad1: array[0..4] of Byte;
  F1C: Byte;
  Pad2: array[0..34] of Byte;
  F40: Byte;
  F41: Byte;
  procedure dep_006D6038(P0: Byte);
  procedure sub_006D6ACC(A: TW006D6ACC_0; B: Byte);
end;
implementation
function TW006D6ACC_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006D6ACC.dep_006D6038(P0: Byte);
begin end;
procedure TV006D6ACC.sub_006D6ACC(A: TW006D6ACC_0; B: Byte);
begin
  if A.dep_0040BE30('Enable') then begin
F14 := B;
end else begin
if A.dep_0040BE30('FadeChildren') then begin
F40 := B;
end else begin
if A.dep_0040BE30('FilterVisible') then begin
F41 := B;
end else begin
if A.dep_0040BE30('DistXZ') then begin
F15 := B;
end else begin
if A.dep_0040BE30('DistXYZ') then begin
dep_006D6038(B);
end else begin
if A.dep_0040BE30('DistBoundingObj') then begin
F16 := B;
end else begin
if not A.dep_0040BE30('DistBoundingOwn') then Exit;
F1C := B;
end;
end;
end;
end;
end;
end;
end;
end.
