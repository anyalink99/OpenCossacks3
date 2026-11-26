unit GB008C2440;
interface
type
TX = class(TObject)
  procedure dep_008C2178(A: Integer; const S: AnsiString);
  procedure sub_008C2440(A: Integer; S: AnsiString; X: Double);
end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
implementation
procedure TX.dep_008C2178(A: Integer; const S: AnsiString); begin end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin end;
procedure TX.sub_008C2440(A: Integer; S: AnsiString; X: Double);
begin
  dep_008C2178(A, dep_0040DDF8(S, [X]));
end;
end.
