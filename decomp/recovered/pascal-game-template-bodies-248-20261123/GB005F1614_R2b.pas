unit GB005F1614_R2b;
interface
type
TX = class;
TC005F13DC = class(TObject) constructor dep_005F1884(A: TX); end;
TX = class(TObject)
  function dep_004C4B58(C: TClass): Integer;
  function dep_004CC8BC(I: Integer): TObject;
  property Behaviour[I: Integer]: TObject read dep_004CC8BC; default;
end;
function sub_005F1614(Behaviours: TX): TC005F13DC;
implementation
constructor TC005F13DC.dep_005F1884(A: TX); begin end;
function TX.dep_004C4B58(C: TClass): Integer; begin Result := 0; end;
function TX.dep_004CC8BC(I: Integer): TObject; begin Result := nil; end;
function sub_005F1614(Behaviours: TX): TC005F13DC;
var I: Integer;
begin
  I := Behaviours.dep_004C4B58(TC005F13DC);
  if I >= 0 then
    Result := TC005F13DC(Behaviours[I])
  else
    Result := TC005F13DC.dep_005F1884(Behaviours);
end;
end.
