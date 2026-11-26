unit GB0070ACA0;
interface
type
TX = class(TObject)
  procedure dep_0070AC7C(const S: AnsiString);
  function sub_0070ACA0(P: Pointer): Boolean;
end;
function dep_0089A764(P: Pointer): AnsiString;
implementation
procedure TX.dep_0070AC7C(const S: AnsiString); begin end;
function dep_0089A764(P: Pointer): AnsiString; begin end;
function TX.sub_0070ACA0(P: Pointer): Boolean;
var S: AnsiString;
begin
  S := dep_0089A764(P);
  if S <> '' then begin
    dep_0070AC7C(S);
    Result := True;
  end else
    Result := False;
end;
end.
