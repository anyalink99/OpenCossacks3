unit GB00803C14;
interface
type
TW00803C14_0 = class;
TV00803C14 = class;
TW00803C14_2 = class;
TW00803C14_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00803C14 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00803C14_2;
  procedure sub_00803C14(A: TW00803C14_0; B: Integer);
end;
TW00803C14_2 = class(TObject)
  Pad0: array[0..56343] of Byte;
  FDC1C: Integer;
  FDC20: Integer;
  FDC24: Integer;
  procedure dep_0080311C(P0: Integer);
end;
implementation
function TW00803C14_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW00803C14_2.dep_0080311C(P0: Integer);
begin end;
procedure TV00803C14.sub_00803C14(A: TW00803C14_0; B: Integer);
begin
  if A.dep_0040BE30('VertLimit') then begin
F14.dep_0080311C(B);
end else begin
if A.dep_0040BE30('AnimIndOnly') then begin
F14.FDC1C := B;
end else begin
if A.dep_0040BE30('AnimStartFrame') then begin
F14.FDC20 := B;
end else begin
if not A.dep_0040BE30('AnimEndFrame') then Exit;
F14.FDC24 := B;
end;
end;
end;
end;
end.
