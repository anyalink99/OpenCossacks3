unit SC006E6B60a;
interface
type
TOb = class(TObject)
  function dep_005E184C: TObject;
end;
TG = class(TObject)
  function dep_00705EE0(P: Integer): TOb;
end;
function sub_006E6B60(A, B, C: Integer; P: Integer): Integer;
implementation
function TOb.dep_005E184C: TObject; begin Result := nil; end;
function TG.dep_00705EE0(P: Integer): TOb; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_006E6B60(A, B, C: Integer; P: Integer): Integer;
var O: TOb;
begin
  O := dep_00705944.dep_00705EE0(P);
  if O <> nil then Result := Integer(O.dep_005E184C)
  else Result := 0;
end;
end.
