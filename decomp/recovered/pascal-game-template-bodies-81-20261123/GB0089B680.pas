unit GB0089B680;
interface
function dep_0089B520(const S: AnsiString; I: Integer): Integer;
function dep_0089B5E4(A, B: Integer): AnsiString;
function dep_0040CB04(const S: AnsiString; D: Integer): Integer;
function sub_0089B680(S: AnsiString; D: Integer): Integer;
implementation
function dep_0089B520(const S: AnsiString; I: Integer): Integer; begin Result := 0; end;
function dep_0089B5E4(A, B: Integer): AnsiString; begin end;
function dep_0040CB04(const S: AnsiString; D: Integer): Integer; begin Result := 0; end;
function sub_0089B680(S: AnsiString; D: Integer): Integer;
var N: Integer;
begin
  D := D; D := D;
  N := dep_0089B520(S, 1);
  if N > 0 then
    D := dep_0040CB04(dep_0089B5E4(N, 1), D);
  Result := D;
end;
end.
