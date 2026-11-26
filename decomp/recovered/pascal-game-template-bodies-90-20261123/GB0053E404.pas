unit GB0053E404;
interface
function dep_0053E3E4(A: Integer): PWord;
function sub_0053E404(A: Integer): Word;
implementation
function dep_0053E3E4(A: Integer): PWord; begin Result := nil; end;
function sub_0053E404(A: Integer): Word;
var P: PWord;
begin
  P := dep_0053E3E4(A);
  if P = nil then Result := 0 else Result := P^;
end;
end.
