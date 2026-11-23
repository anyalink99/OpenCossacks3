unit GB006D3DA0;
interface
type
TW006D3DA0_0 = class;
TV006D3DA0 = class;
TW006D3DA0_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006D3DA0 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: Integer;
  function sub_006D3DA0(A: TW006D3DA0_0): Integer;
end;
implementation
function TW006D3DA0_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV006D3DA0.sub_006D3DA0(A: TW006D3DA0_0): Integer;
begin
  if A.dep_0040BE30('Shininess') then begin
Result := F60;
Exit;
end;
  Result := 0;
end;
end.
