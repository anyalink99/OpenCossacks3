unit GB006275B8;
interface
type
TW006275B8_0 = class;
TV006275B8 = class;
TW006275B8_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006275B8 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Byte;
  F69: Byte;
  procedure sub_006275B8(A: TW006275B8_0; B: Byte);
end;
implementation
function TW006275B8_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006275B8.sub_006275B8(A: TW006275B8_0; B: Byte);
begin
  if A.dep_0040BE30('Loop') then begin
F68 := B;
end else begin
if not A.dep_0040BE30('DestroyOnEnd') then Exit;
F69 := B;
end;
end;
end.
