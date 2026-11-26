unit GB006B8730;
interface
function dep_0089B520(const S: AnsiString; N: Integer): Integer;
function sub_006B8730(S: AnsiString; N: Integer): Integer; stdcall;
implementation
function dep_0089B520(const S: AnsiString; N: Integer): Integer; begin Result := 0; end;
function sub_006B8730(S: AnsiString; N: Integer): Integer; stdcall;
begin
  if N < 1 then N := 1;
  Result := dep_0089B520(S, N);
end;
end.
