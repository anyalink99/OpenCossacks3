unit GB008CEF6C;
interface
type
TG = class(TObject)
  function dep_00426B24(const S: AnsiString): AnsiString;
end;
var
  dep_00905C34: TG;
function sub_008CEF6C(S: AnsiString): Boolean;
implementation
function TG.dep_00426B24(const S: AnsiString): AnsiString; begin end;
function sub_008CEF6C(S: AnsiString): Boolean;
begin
  Result := (S <> '') and (dep_00905C34.dep_00426B24(S) = '1');
end;
end.
