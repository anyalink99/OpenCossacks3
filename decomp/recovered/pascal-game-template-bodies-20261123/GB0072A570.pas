unit GB0072A570;
interface
type
TV0072A570 = class(TObject)  function dep_00425DDC: Integer; function dep_00425DE4(I: Integer): Pointer; function sub_0072A570(I: Integer): TObject; end;
implementation
function TV0072A570.dep_00425DDC: Integer;
begin Result := 0; end;
function TV0072A570.dep_00425DE4(I: Integer): Pointer;
begin Result := nil; end;
function TV0072A570.sub_0072A570(I: Integer): TObject;
begin if (I > -1) and (I < dep_00425DDC) then Result := TObject(dep_00425DE4(I)) else Result := nil; end;
end.
