unit GB007CEEA8;
interface
type
TX = class
  function dep_007C7DB8: string;
  function dep_007C7D48: string;
  function GetText: string;
end;
implementation
function TX.dep_007C7DB8: string; begin end;
function TX.dep_007C7D48: string; begin end;
function TX.GetText: string;
begin
  Result := dep_007C7DB8 + ':' + dep_007C7D48;
end;
end.
