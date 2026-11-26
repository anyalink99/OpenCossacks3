unit GB004C3128;
interface
function dep_0040D1C0(const S: AnsiString): AnsiString;
function sub_004C3128(const S: AnsiString): AnsiString;
implementation
function dep_0040D1C0(const S: AnsiString): AnsiString; begin end;
function sub_004C3128(const S: AnsiString): AnsiString;
var I: Integer; C: Char;
begin
  Result := dep_0040D1C0(S);
  for I := Length(Result) downto 1 do begin
    C := Result[I];
    if C in ['/', ':', '\'] then Exit;
    if C = '.' then begin
      Delete(Result, I, Length(Result));
      Exit;
    end;
  end;
end;
end.
