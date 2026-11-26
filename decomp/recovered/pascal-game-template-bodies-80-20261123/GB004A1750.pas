unit GB004A1750;
interface
procedure sub_004A1750(S: AnsiString; var R: AnsiString);
implementation
procedure sub_004A1750(S: AnsiString; var R: AnsiString);
var I: Integer;
begin
  SetLength(R, Length(S));
  for I := 1 to Length(S) do
    if S[I] = '/' then
      R[I] := '\'
    else
      R[I] := S[I];
end;
end.
