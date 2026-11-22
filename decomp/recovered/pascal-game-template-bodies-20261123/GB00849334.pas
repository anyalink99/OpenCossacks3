unit GB00849334;
interface
type
TV00849334 = class(TObject)  function dep_00425DDC: Integer; function dep_00425DE4(I: Integer): Pointer; function sub_00849334(I: Integer): TObject; end;
implementation
function TV00849334.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00849334.dep_00425DE4(I: Integer): Pointer;
begin Result := nil; end;
function TV00849334.sub_00849334(I: Integer): TObject;
begin if (I >= 0) and (I < dep_00425DDC) then Result := TObject(dep_00425DE4(I)) else Result := nil; end;
end.
