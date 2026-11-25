unit GB008C6308;
interface
function dep_0040BD3C(const S: AnsiString): AnsiString;
function sub_008C6308(Sub, S: AnsiString): Integer;
implementation
function dep_0040BD3C(const S: AnsiString): AnsiString; begin Result := ''; end;
function sub_008C6308(Sub, S: AnsiString): Integer;
var I, J: Integer; Ok: Boolean;
begin
  Sub := dep_0040BD3C(Sub);
  S := dep_0040BD3C(S);
  I := 1;
  while I <= Length(S) do begin
    if not (S[I] in [#0..'!', '#'..'&', '('..'/', ':'..'@', '['..'^', '{'..'~']) then begin
      J := I;
      Ok := True;
      for I := J to Length(S) do begin
        if Length(Sub) < I - J + 1 then Break;
        if Sub[I - J + 1] <> S[I] then begin
          Ok := False;
          Break;
        end;
      end;
      if Ok and ((I > Length(S)) or (S[I] in [#0..'!', '#'..'&', '('..'/', ':'..'@', '['..'^', '{'..'~'])) then begin
        Result := I - Length(Sub);
        Exit;
      end;
      for I := I to Length(S) do
        if S[I] in [#0..'!', '#'..'&', '('..'/', ':'..'@', '['..'^', '{'..'~'] then Break;
    end else
      Inc(I);
  end;
  Result := 0;
end;
end.
