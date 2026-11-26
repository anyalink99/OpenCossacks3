unit GB00892714;
interface
function sub_00892714(const S: AnsiString): Boolean;
implementation
function sub_00892714(const S: AnsiString): Boolean;
begin
  Result := ((Length(S) > 0) and (S[1] = '\')) or ((Length(S) > 1) and (S[2] = ':'));
end;
end.
