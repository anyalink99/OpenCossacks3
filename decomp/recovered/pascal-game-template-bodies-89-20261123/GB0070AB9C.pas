unit GB0070AB9C;
interface
type
TX = class(TObject)
  function dep_0070AAF0(A: Integer): AnsiString;
  function sub_0070AB9C(A: Integer): AnsiString;
end;
implementation
function TX.dep_0070AAF0(A: Integer): AnsiString; begin Result := ''; end;
function TX.sub_0070AB9C(A: Integer): AnsiString;
begin
  Result := dep_0070AAF0(A);
end;
end.
