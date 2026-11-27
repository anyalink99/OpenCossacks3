unit GB0051497Cg;
interface
type
TX = class;
TC005146D4 = class(TObject) constructor dep_00516880(A: TX); end;
TX = class(TObject)
  function dep_004C4B58(C: TClass): Integer;
  function dep_004CC8BC(I: Integer): TObject;
  function sub_0051497C: TObject;
end;
implementation
constructor TC005146D4.dep_00516880(A: TX); begin end;
function TX.dep_004C4B58(C: TClass): Integer; begin Result := 0; end;
function TX.dep_004CC8BC(I: Integer): TObject; begin Result := nil; end;
function TX.sub_0051497C: TObject;
var I: Integer;
begin
  I := dep_004C4B58(TC005146D4);
  repeat
  if I >= 0 then
    Result := dep_004CC8BC(I)
  else
    Result := TC005146D4.dep_00516880(Self);
  until True;
end;
end.
