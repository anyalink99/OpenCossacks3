unit GB006E6D5CE;
interface
uses GC006E6D5CE;
function sub_006E6D5C(S: Integer): Pointer; stdcall;
implementation
function sub_006E6D5C(S: Integer): Pointer;
var P: TP;
begin
  P := dep_00705944.dep_00705F70(S);
  repeat
  P := P;
  if P <> nil then Result := P.dep_005E16A4 else Result := nil;
  until True;
end;
end.
