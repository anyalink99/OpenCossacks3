unit GB00846868;
interface
function dep_0040D0A4(const A: AnsiString): AnsiString;
procedure sub_00846868(const A, D: AnsiString; var S: AnsiString);
implementation
function dep_0040D0A4(const A: AnsiString): AnsiString; begin end;
procedure sub_00846868(const A, D: AnsiString; var S: AnsiString);
var T: AnsiString;
begin
  S := D;
  T := dep_0040D0A4(A);
  if Pos(T, S) = 1 then Delete(S, 1, Length(T));
  if (Pos('.\', S) <> 1) and (Pos(':\', S) = 0) then S := '.\' + S;
end;
end.
