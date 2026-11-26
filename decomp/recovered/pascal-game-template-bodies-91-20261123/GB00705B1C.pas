unit GB00705B1C;
{$G+}{$I-}
interface
uses GC00705B1C;
procedure sub_00705B1C(var S: AnsiString); stdcall;
var dep_00905138: AnsiString;
implementation
procedure sub_00705B1C(var S: AnsiString); stdcall;
begin
  Readln(dep_008FD050, S);
  dep_00905138 := dep_00905138 + S + #13#10;
end;
end.
