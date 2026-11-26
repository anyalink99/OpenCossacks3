unit GB008CE938;
interface
function dep_008CE8D0(const S: AnsiString): AnsiString;
function sub_008CE938(const A: AnsiString; S: AnsiString): AnsiString;
implementation
function dep_008CE8D0(const S: AnsiString): AnsiString; begin end;
function sub_008CE938(const A: AnsiString; S: AnsiString): AnsiString;
begin
  Result := dep_008CE8D0(A + S);
end;
end.
