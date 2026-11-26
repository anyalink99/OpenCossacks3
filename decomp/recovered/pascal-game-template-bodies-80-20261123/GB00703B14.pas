unit GB00703B14;
//M sub_00703B14
interface
function dep_008CEBEC(const S: AnsiString): AnsiString;
procedure sub_00703B14(A: Integer; B: PChar); cdecl;
implementation
function dep_008CEBEC(const S: AnsiString): AnsiString; begin end;
procedure sub_00703B14(A: Integer; B: PChar); cdecl;
begin
  if A = 0 then dep_008CEBEC('[Steamwrap - Info] ' + string(B))
  else dep_008CEBEC('[Steamwra - Warning] ' + string(B));
end;
end.
