unit GB005F1614g;
interface
type
TX = class;
TC005F13DC = class(TObject) constructor dep_005F1884(A: TX); end;
TX = class(TObject)
  function dep_004C4B58(C: TClass): Integer;
  function dep_004CC8BC(I: Integer): TObject;
  function sub_005F1614: TObject;
end;
implementation
constructor TC005F13DC.dep_005F1884(A: TX); begin end;
function TX.dep_004C4B58(C: TClass): Integer; begin Result := 0; end;
function TX.dep_004CC8BC(I: Integer): TObject; begin Result := nil; end;
function TX.sub_005F1614: TObject;
var I: Integer;
begin
  I := dep_004C4B58(TC005F13DC);
  repeat
  if I >= 0 then
    Result := dep_004CC8BC(I)
  else
    Result := TC005F13DC.dep_005F1884(Self);
  until True;
end;
end.
