unit GB006E6B60;
interface
type
TOb = class(TObject)
  function dep_005E184C: Integer;
end;
TG = class(TObject)
  function dep_00705EE0(P: Integer): TOb;
end;
function sub_006E6B60(A, B, C: Integer; P: Integer): Integer;
implementation
function TOb.dep_005E184C: Integer; begin Result := 0; end;
function TG.dep_00705EE0(P: Integer): TOb; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_006E6B60(A, B, C: Integer; P: Integer): Integer;
var O: TOb;
begin
  O := dep_00705944.dep_00705EE0(P);
  repeat
  if O <> nil then Result := O.dep_005E184C
  else Result := 0;
  until True;
end;
end.
