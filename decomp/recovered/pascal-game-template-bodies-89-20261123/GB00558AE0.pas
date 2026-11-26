unit GB00558AE0;
interface
function dep_00558ABC(const S: AnsiString; From: Integer): AnsiString;
function dep_0040C1D8(const S: AnsiString): AnsiString;
procedure sub_00558AE0(var S: AnsiString; C: Char; var Head: AnsiString);
implementation
function dep_00558ABC(const S: AnsiString; From: Integer): AnsiString; begin end;
function dep_0040C1D8(const S: AnsiString): AnsiString; begin end;
procedure sub_00558AE0(var S: AnsiString; C: Char; var Head: AnsiString);
var P: Integer;
begin
  P := Pos(C, S);
  if P = 0 then
  begin
    Head := S;
    S := '';
  end
  else
  begin
    Head := Copy(S, 1, P - 1);
    S := dep_0040C1D8(dep_00558ABC(S, P + 1));
  end;
end;
end.
