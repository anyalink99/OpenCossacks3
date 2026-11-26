unit GB0051BFD4;
//SYM TX.sub_0051BFD4
interface
type
TX = class(TObject)
  procedure sub_0051BFD4(const S: AnsiString; var A, B: AnsiString);
end;
implementation
procedure TX.sub_0051BFD4(const S: AnsiString; var A, B: AnsiString);
begin
  if Pos('.', S) > 0 then begin
    A := S;
    B := S;
    Delete(B, 1, Pos('.', B));
    Delete(A, Pos('.', A), Length(A));
  end else begin
    A := S;
    B := '';
  end;
end;
end.
