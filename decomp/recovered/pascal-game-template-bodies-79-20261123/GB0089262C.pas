unit GB0089262C;
interface
function sub_0089262C(S: AnsiString): AnsiString;
function dep_0040D0A4(const S: AnsiString): AnsiString;
function dep_0040D310(const A, B: AnsiString): AnsiString;
implementation
function dep_0040D0A4(const S: AnsiString): AnsiString; begin end;
function dep_0040D310(const A, B: AnsiString): AnsiString; begin end;
function sub_0089262C(S: AnsiString): AnsiString;
begin
  Result := S;
  if Length(Result) <> 0 then
  begin
    if not (Result[Length(Result)] in ['\']) then Result := Result + '\';
    Result := dep_0040D310(dep_0040D0A4(ParamStr(0)), Result);
    while Result[Length(Result)] in ['/', '\'] do
      Delete(Result, Length(Result), Length(Result));
  end;
end;
end.
