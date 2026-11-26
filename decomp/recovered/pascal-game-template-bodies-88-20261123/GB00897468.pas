unit GB00897468;
interface
type
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
  function dep_00895430(const S: AnsiString): TX;
end;
TG = class(TObject)
  procedure dep_0089BF80(var P: Integer; out S: AnsiString);
end;
var dep_0089B950: TG;
procedure sub_00897468(X: TX; S: AnsiString; P: Integer);
implementation
function TX.dep_00895430(const S: AnsiString): TX; begin Result := nil; end;
procedure TG.dep_0089BF80(var P: Integer; out S: AnsiString); begin end;
procedure sub_00897468(X: TX; S: AnsiString; P: Integer);
begin
  if S <> #0 then X := X.dep_00895430(S);
  if X <> nil then dep_0089B950.dep_0089BF80(P, X.F10);
end;
end.
