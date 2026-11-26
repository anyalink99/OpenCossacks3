unit GB008EC5FC;
interface
procedure sub_008EC5FC(S: AnsiString; I: Integer; var R: AnsiString);
implementation
procedure sub_008EC5FC(S: AnsiString; I: Integer; var R: AnsiString);
begin
  R := '';
  while (I <= Length(S)) and (S[I] <> ' ') do
  begin
    R := R + S[I];
    Inc(I);
  end;
end;
end.
