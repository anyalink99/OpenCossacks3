unit GB00415CB0;
interface
var dep_008FFB1C: array[Byte] of Char;
function dep_0040BCEC(const S: AnsiString): AnsiString;
procedure sub_00415CB0;
implementation
function dep_0040BCEC(const S: AnsiString): AnsiString; begin end;
procedure sub_00415CB0;
var I: Byte; S1, S2: AnsiString;
begin
  for I := 0 to 255 do
  begin
    S1 := Chr(I);
    S2 := dep_0040BCEC(S1);
    dep_008FFB1C[I] := S2[1];
  end;
end;
end.
