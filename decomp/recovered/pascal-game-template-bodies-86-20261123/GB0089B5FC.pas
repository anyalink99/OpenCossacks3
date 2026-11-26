//0089B5FC 131 GB0089B5FC.sub_0089B5FC @sub_0089B5FC
unit GB0089B5FC;
interface
function dep_0089B520(const S: AnsiString; N: Integer): Integer;
function dep_0089B5E4(N, M: Integer): AnsiString;
function sub_0089B5FC(S1, S2: AnsiString): AnsiString;
implementation
function dep_0089B520(const S: AnsiString; N: Integer): Integer; begin Result := 0; end;
function dep_0089B5E4(N, M: Integer): AnsiString; begin end;
function sub_0089B5FC(S1, S2: AnsiString): AnsiString;
var N: Integer;
begin
  N := dep_0089B520(S1, 1);
  if N > 0 then Result := dep_0089B5E4(N, 1)
  else Result := S2;
end;
end.
