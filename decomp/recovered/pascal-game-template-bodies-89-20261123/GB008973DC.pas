unit GB008973DC;
interface
type
TO2 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
end;
TG = class(TObject)
  procedure dep_0089BED0(var W: Word; out S: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
  function dep_00895430(const S: AnsiString): TX;
  procedure sub_008973DC(S: AnsiString; W: Word);
end;
var dep_0089B8F0: TG;
implementation
procedure TG.dep_0089BED0(var W: Word; out S: AnsiString); begin end;
function TX.dep_00895430(const S: AnsiString): TX; begin Result := nil; end;
procedure TX.sub_008973DC(S: AnsiString; W: Word);
begin
  if S <> #0 then Self := dep_00895430(S);
  if Self <> nil then dep_0089B8F0.dep_0089BED0(W, F10);
end;
end.