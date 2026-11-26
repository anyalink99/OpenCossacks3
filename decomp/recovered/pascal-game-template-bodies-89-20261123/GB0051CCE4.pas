unit GB0051CCE4;
//SYM TX.sub_0051CCE4
interface
type
TX = class(TObject)
  F4: AnsiString;
  function sub_0051CCE4: AnsiString;
end;
implementation
function TX.sub_0051CCE4: AnsiString;
begin
  Result := 'program block ' + F4;
end;
end.
