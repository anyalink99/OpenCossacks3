unit GB008EC688;
interface
function dep_008EC5FC(const S: AnsiString; N: Integer): AnsiString;
function dep_008EC5F0(C: Char): Boolean;
procedure sub_008EC688(S: AnsiString; var A, B: AnsiString);
implementation
function dep_008EC5FC(const S: AnsiString; N: Integer): AnsiString; begin end;
function dep_008EC5F0(C: Char): Boolean; begin Result := False; end;
procedure sub_008EC688(S: AnsiString; var A, B: AnsiString);
var I: Integer;
begin
  A := '';
  B := '';
  I := 2;
  A := dep_008EC5FC(S, 1);
  while (I <= Length(S)) and (S[I] <> ' ') do Inc(I);
  while (I <= Length(S)) and not dep_008EC5F0(S[I]) do Inc(I);
  if I <= Length(S) then begin
    if S[I - 1] <> ' ' then B := B + S[I - 1];
    while (I <= Length(S)) and dep_008EC5F0(S[I]) do begin
      B := B + S[I];
      Inc(I);
    end;
  end;
end;
end.
