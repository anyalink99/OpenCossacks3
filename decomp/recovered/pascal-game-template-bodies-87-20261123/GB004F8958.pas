unit GB004F8958;
interface
type
TX = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: AnsiString;
  function dep_004F8574(const S: AnsiString): TX;
  function sub_004F8958(const S: AnsiString): TX;
end;
implementation
function TX.dep_004F8574(const S: AnsiString): TX; begin Result := nil; end;
function TX.sub_004F8958(const S: AnsiString): TX;
begin
  if F68 = S then Result := Self else Result := dep_004F8574(S);
end;
end.
