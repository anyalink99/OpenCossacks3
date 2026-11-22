unit GB00834E0C;
interface
type
TV00834E0C = class(TObject)  function dep_00425DDC: Integer; function dep_00425DE4(I: Integer): Pointer; function sub_00834E0C(I: Integer): TObject; end;
implementation
function TV00834E0C.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00834E0C.dep_00425DE4(I: Integer): Pointer;
begin Result := nil; end;
function TV00834E0C.sub_00834E0C(I: Integer): TObject;
begin if (I >= 0) and (I < dep_00425DDC) then Result := TObject(dep_00425DE4(I)) else Result := nil; end;
end.
