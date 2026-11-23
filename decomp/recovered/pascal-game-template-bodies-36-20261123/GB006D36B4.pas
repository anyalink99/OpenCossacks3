unit GB006D36B4;
interface
type
TW006D36B4_0 = class;
TV006D36B4 = class;
TW006D36B4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006D36B4 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: Integer;
  procedure sub_006D36B4(A: TW006D36B4_0; B: Integer; S0: Integer);
end;
implementation
function TW006D36B4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006D36B4.sub_006D36B4(A: TW006D36B4_0; B: Integer; S0: Integer);
begin
  if not A.dep_0040BE30('AlphaChannel') then Exit;
  F5C := S0;
end;
end.
