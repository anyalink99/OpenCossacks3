unit GB0060E9F4;
interface
procedure dep_00846810(A: Integer; var S: AnsiString);
procedure sub_0060E9F4(var S: AnsiString; A: Integer); stdcall;
implementation
procedure dep_00846810(A: Integer; var S: AnsiString); begin end;
procedure sub_0060E9F4(var S: AnsiString; A: Integer); stdcall;
var I: Integer; C: Char;
begin
  dep_00846810(A, S);
  for I := Length(S) downto 1 do begin
    C := S[I];
    if C in ['/', ':', '\'] then Break;
    if C = '.' then begin
      Delete(S, I, Length(S));
      Break;
    end;
  end;
end;
end.
