unit GB0051BF44;
//SYM TX.sub_0051BF44
interface
type
TX = class(TObject)
  procedure sub_0051BF44(const S: AnsiString; var A, B: AnsiString);
end;
implementation
procedure TX.sub_0051BF44(const S: AnsiString; var A, B: AnsiString);
begin
  if Pos('[', S) > 0 then begin
    A := S;
    B := S;
    Delete(A, Pos('[', A), Length(A));
    Delete(B, 1, Pos('[', B) - 1);
  end else begin
    A := S;
    B := '';
  end;
end;
end.
