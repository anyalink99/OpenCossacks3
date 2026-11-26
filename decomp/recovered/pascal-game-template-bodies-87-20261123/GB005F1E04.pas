unit GB005F1E04;
interface
type
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Boolean;
  function sub_005F1E04(const S: AnsiString): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_005F1E04(const S: AnsiString): Boolean;
begin
  if dep_0040BE30(S, 'DampingEnabled') then Result := F28 else Result := False;
end;
end.
