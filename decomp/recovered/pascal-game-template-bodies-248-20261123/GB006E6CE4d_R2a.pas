unit GB006E6CE4d_R2a;
interface
type
TOb = class(TObject)
  function dep_005E1A3C(B: Integer): TObject;
end;
TM = class(TObject)
  function dep_00705EE0(A: Integer): TOb;
end;
function dep_00705944: TM;
function sub_006E6CE4(A, B: Integer): Integer; stdcall;
implementation
function TOb.dep_005E1A3C(B: Integer): TObject; begin Result := nil; end;
function TM.dep_00705EE0(A: Integer): TOb; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function sub_006E6CE4(A, B: Integer): Integer; stdcall;
var O: TOb;
begin
  O := dep_00705944.dep_00705EE0(A);
  if O <> nil then Result := Integer(O.dep_005E1A3C(B)) else Result := 0;
end;
end.
