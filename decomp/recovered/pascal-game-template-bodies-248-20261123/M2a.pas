unit M2a;
interface
type
TOSWBehaviour = class(TObject) end;
TOSWBehaviours = class;
TC005146D4 = class(TOSWBehaviour) constructor dep_00516880(AOwner: TOSWBehaviours); end;
TOSWBehaviours = class(TObject)
  function dep_004C4B58(AClass: TClass): Integer;
  function dep_004CC8BC(Index: Integer): TOSWBehaviour;
end;
function sub_0051497C(Behaviours: TOSWBehaviours): TC005146D4;
implementation
constructor TC005146D4.dep_00516880(AOwner: TOSWBehaviours); begin end;
function TOSWBehaviours.dep_004C4B58(AClass: TClass): Integer; begin Result := 0; end;
function TOSWBehaviours.dep_004CC8BC(Index: Integer): TOSWBehaviour; begin Result := nil; end;
function sub_0051497C(Behaviours: TOSWBehaviours): TC005146D4;
var I: Integer;
begin
  I := Behaviours.dep_004C4B58(TC005146D4);
  if I >= 0 then
    Result := TC005146D4(Behaviours.dep_004CC8BC(I))
  else
    Result := TC005146D4.dep_00516880(Behaviours);
end;
end.
