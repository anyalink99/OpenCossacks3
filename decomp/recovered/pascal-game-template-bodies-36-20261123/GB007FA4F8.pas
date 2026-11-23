unit GB007FA4F8;
interface
type
TW007FA4F8_0 = class;
TV007FA4F8 = class;
TW007FA4F8_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV007FA4F8 = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  procedure sub_007FA4F8(A: TW007FA4F8_0; B: Integer);
end;
implementation
function TW007FA4F8_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV007FA4F8.sub_007FA4F8(A: TW007FA4F8_0; B: Integer);
begin
  if A.dep_0040BE30('AnimIndOnly') then begin
F2C := B;
end else begin
if A.dep_0040BE30('AnimStartFrame') then begin
F30 := B;
end else begin
if not A.dep_0040BE30('AnimEndFrame') then Exit;
F34 := B;
end;
end;
end;
end.
