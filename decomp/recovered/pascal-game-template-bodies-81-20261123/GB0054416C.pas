unit GB0054416C;
interface
function dep_0040BD3C(const S: AnsiString): AnsiString;
function sub_0054416C(const S: AnsiString; Def: Boolean): Boolean;
implementation
function dep_0040BD3C(const S: AnsiString): AnsiString; begin Result := ''; end;
function sub_0054416C(const S: AnsiString; Def: Boolean): Boolean;
begin
  if dep_0040BD3C(S) = 'ttusual' then Def := False
  else if dep_0040BD3C(S) = 'ttextended' then Def := True;
  Result := Def;
end;
end.
