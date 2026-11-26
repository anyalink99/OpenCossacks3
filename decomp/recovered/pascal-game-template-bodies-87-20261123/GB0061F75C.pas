unit GB0061F75C;
interface
type
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Boolean;
  Pad1: array[0..$4C-$29-1] of Byte;
  F4C: Boolean;
  function M(const S: AnsiString): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.M(const S: AnsiString): Boolean;
begin
  if dep_0040BE30(S, 'ReachHeight') then Result := F28
  else if dep_0040BE30(S, 'CalculatedBorders') then Result := F4C
  else Result := False;
end;
end.
