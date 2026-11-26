unit GB0070AD40;
interface
type
TR = class(TObject)
  function dep_0089A764: AnsiString;
end;
TX = class(TObject)
  function dep_0070AD00(const S: AnsiString): TObject;
  function sub_0070AD40(P: TObject): TObject;
end;
implementation
function TR.dep_0089A764: AnsiString; begin end;
function TX.dep_0070AD00(const S: AnsiString): TObject; begin Result := nil; end;
function TX.sub_0070AD40(P: TObject): TObject;
var S: AnsiString;
begin
  S := TR(P).dep_0089A764;
  if S <> '' then
    Result := dep_0070AD00(S)
  else
    Result := nil;
end;
end.
