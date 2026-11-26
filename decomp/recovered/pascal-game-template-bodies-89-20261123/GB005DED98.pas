unit GB005DED98;
//SYM TX.sub_005DED98
interface
type
TA = class(TObject) function dep_005DEA18(A: Pointer): AnsiString; end;
TX = class(TObject)
  F4: TA;
  function sub_005DED98(A: Pointer): AnsiString;
end;
implementation
function TA.dep_005DEA18(A: Pointer): AnsiString; begin end;
function TX.sub_005DED98(A: Pointer): AnsiString;
begin
  Result := F4.dep_005DEA18(A);
end;
end.
