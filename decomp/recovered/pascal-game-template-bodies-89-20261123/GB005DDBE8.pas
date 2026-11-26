unit GB005DDBE8;
interface
type
TL = class(TObject)
  function dep_008653E4(A: Integer): AnsiString;
end;
TX = class(TObject)
  F4: TL;
  function sub_005DDBE8(A: Integer): AnsiString;
end;
implementation
function TL.dep_008653E4(A: Integer): AnsiString; begin Result := ''; end;
function TX.sub_005DDBE8(A: Integer): AnsiString;
begin
  Result := F4.dep_008653E4(A);
end;
end.
