unit GB0051DCDC;
interface
type
TX = class(TObject)
  F4: AnsiString;
  function sub_0051DCDC: AnsiString;
end;
implementation
function TX.sub_0051DCDC: AnsiString;
begin
  Result := 'class ' + F4;
end;
end.
