unit GB0088AE14;
interface
type
TX = class(TObject)
  Pad0: array[0..$33-5] of Byte;
  F33: Boolean;
  F34: Boolean;
  function sub_0088AE14(const S: AnsiString): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0088AE14(const S: AnsiString): Boolean;
begin
  if dep_0040BE30(S, 'Enabled') then Result := F33
  else if dep_0040BE30(S, 'DisabledIfOwnerInvisible') then Result := F34
  else Result := False;
end;
end.