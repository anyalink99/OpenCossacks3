unit GB008467EC;
interface
function sub_008467EC(A: Integer): AnsiString;
function dep_0040D1F8(A: Integer): AnsiString;
implementation
function dep_0040D1F8(A: Integer): AnsiString; begin Result := ''; end;
function sub_008467EC(A: Integer): AnsiString;
begin
  Result := dep_0040D1F8(A);
  Delete(Result, 1, 1);
end;
end.
