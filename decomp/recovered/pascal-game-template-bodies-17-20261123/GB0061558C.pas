unit GB0061558C;
interface
type
TW0061558C_0 = class;
TV0061558C = class;
TW0061558C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0061558C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  FD: Byte;
  Pad1: array[0..25] of Byte;
  F28: Byte;
  F29: Byte;
  procedure sub_0061558C(A: TW0061558C_0; B: Byte);
end;
implementation
function TW0061558C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0061558C.sub_0061558C(A: TW0061558C_0; B: Byte);
begin
  if A.dep_0040BE30('Enabled') then begin
FC := B;
end else begin
if A.dep_0040BE30('AutoDestroy') then begin
FD := B;
end else begin
if A.dep_0040BE30('UpdateDirection') then begin
F28 := B;
end else begin
if not A.dep_0040BE30('UseCustomDir') then Exit;
F29 := B;
end;
end;
end;
end;
end.
