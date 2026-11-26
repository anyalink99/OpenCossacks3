unit GB00706B88;
interface
function sub_00706B88(const S: AnsiString; var A, B: AnsiString): Boolean;
function dep_0040C138(const S: AnsiString): AnsiString;
implementation
function dep_0040C138(const S: AnsiString): AnsiString; begin end;
function sub_00706B88(const S: AnsiString; var A, B: AnsiString): Boolean;
var P: Integer;
begin
  P := Pos('..', S);
  if P > 1 then
  begin
    A := dep_0040C138(Copy(S, 1, P - 1));
    B := dep_0040C138(Copy(S, P + 2, Length(S) - P + 1));
    Result := True;
  end
  else
  begin
    A := S;
    B := S;
    Result := False;
  end;
end;
end.
