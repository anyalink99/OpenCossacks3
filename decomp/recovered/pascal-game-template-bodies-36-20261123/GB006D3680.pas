unit GB006D3680;
interface
type
TW006D3680_0 = class;
TV006D3680 = class;
TW006D3680_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006D3680 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: Integer;
  procedure sub_006D3680(A: TW006D3680_0; B: Integer);
end;
implementation
function TW006D3680_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006D3680.sub_006D3680(A: TW006D3680_0; B: Integer);
begin
  if not A.dep_0040BE30('Shininess') then Exit;
  F60 := B;
end;
end.
