unit GB00847FD0;
interface
function dep_0040C138(const S: AnsiString): AnsiString;
function sub_00847FD0(const A, B, C: AnsiString): AnsiString;
implementation
function dep_0040C138(const S: AnsiString): AnsiString; begin end;
function sub_00847FD0(const A, B, C: AnsiString): AnsiString;
var S: AnsiString; P: Integer;
begin
  S := dep_0040C138(A);
  P := Pos(B, S);
  if (Pos(C, S) = 1) and (P > 1) then
    Result := dep_0040C138(Copy(S, P, Length(S) - P + 1))
  else
    Result := '';
end;
end.
