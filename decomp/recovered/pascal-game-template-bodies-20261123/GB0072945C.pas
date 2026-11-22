unit GB0072945C;
interface
type
TV0072945C = class(TObject)  function dep_00425DDC: Integer; function dep_00425DE4(I: Integer): Pointer; function sub_0072945C(I: Integer): TObject; end;
implementation
function TV0072945C.dep_00425DDC: Integer;
begin Result := 0; end;
function TV0072945C.dep_00425DE4(I: Integer): Pointer;
begin Result := nil; end;
function TV0072945C.sub_0072945C(I: Integer): TObject;
begin if (I > -1) and (I < dep_00425DDC) then Result := TObject(dep_00425DE4(I)) else Result := nil; end;
end.
