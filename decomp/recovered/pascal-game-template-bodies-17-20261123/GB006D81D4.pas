unit GB006D81D4;
interface
type
TW006D81D4_0 = class;
TV006D81D4 = class;
TW006D81D4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006D81D4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Byte;
  procedure sub_006D81D4(A: TW006D81D4_0; B: Byte);
end;
implementation
function TW006D81D4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006D81D4.sub_006D81D4(A: TW006D81D4_0; B: Byte);
begin
  if not A.dep_0040BE30('Visible') then Exit;
  F18 := B;
end;
end.
