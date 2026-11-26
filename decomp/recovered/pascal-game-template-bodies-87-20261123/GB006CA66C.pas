unit GB006CA66C;
interface
type
TX = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  function M(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.M(const S: AnsiString): Integer;
begin
  if dep_0040BE30(S, 'AnimIndOnly') then Result := F54
  else if dep_0040BE30(S, 'AnimStartFrame') then Result := F58
  else if dep_0040BE30(S, 'AnimEndFrame') then Result := F5C
  else Result := 0;
end;
end.
