unit GB00544B84;
interface
procedure sub_00544B84(const S: AnsiString; var R: AnsiString);
implementation
procedure sub_00544B84(const S: AnsiString; var R: AnsiString);
var L, I, J: Integer; C: Char;
begin
  L := Length(S);
  SetLength(R, L);
  J := 1;
  for I := 1 to L do
  begin
    C := S[I];
    if C <> ' ' then
    begin
      R[J] := C;
      Inc(J);
    end;
  end;
  SetLength(R, J - 1);
end;
end.
