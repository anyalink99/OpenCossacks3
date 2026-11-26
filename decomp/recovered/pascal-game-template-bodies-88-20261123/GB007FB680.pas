unit GB007FB680;
interface
type
TX = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  function sub_007FB680(const N: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_007FB680(const N: AnsiString): Integer;
begin
  if dep_0040BE30(N, 'AnimIndOnly') then
    Result := F2C
  else if dep_0040BE30(N, 'AnimStartFrame') then
    Result := F30
  else if dep_0040BE30(N, 'AnimEndFrame') then
    Result := F34
  else
    Result := 0;
end;
end.
