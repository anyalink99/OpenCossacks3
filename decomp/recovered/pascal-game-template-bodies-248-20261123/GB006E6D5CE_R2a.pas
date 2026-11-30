unit GB006E6D5CE_R2a;
interface
uses GC006E6D5CE_R2a;
function sub_006E6D5C(S: Integer): Pointer; stdcall;
implementation
function sub_006E6D5C(S: Integer): Pointer;
var P: TP;
begin
  P := dep_00705944.dep_00705F70(S);
  if P <> nil then Result := Pointer(P.dep_005E16A4) else Result := nil;
end;
end.
