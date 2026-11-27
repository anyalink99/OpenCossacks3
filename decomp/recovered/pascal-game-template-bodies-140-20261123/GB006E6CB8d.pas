unit GB006E6CB8d;
interface
type
TOb = class(TObject)
  function dep_005E1A18(B: Integer): Integer;
end;
TM = class(TObject)
  function dep_00705EE0(A: Integer): TOb;
end;
function dep_00705944: TM;
function sub_006E6CB8(A, B: Integer): Integer; stdcall;
implementation
function TOb.dep_005E1A18(B: Integer): Integer; begin Result := 0; end;
function TM.dep_00705EE0(A: Integer): TOb; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function sub_006E6CB8(A, B: Integer): Integer; stdcall;
var O: TOb;
begin
  while False and ((@A = nil) or (@B = nil)) do ;
  O := dep_00705944.dep_00705EE0(A);
  repeat
  if O <> nil then Result := O.dep_005E1A18(B) else Result := 0;
  until True;
end;
end.
