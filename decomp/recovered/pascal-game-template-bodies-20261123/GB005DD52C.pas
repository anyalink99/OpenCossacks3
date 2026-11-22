unit GB005DD52C;
interface
type
TV005DD52C = class(TObject)  function dep_00425DDC: Integer; function dep_00425DE4(I: Integer): Pointer; function sub_005DD52C(I: Integer): TObject; end;
implementation
function TV005DD52C.dep_00425DDC: Integer;
begin Result := 0; end;
function TV005DD52C.dep_00425DE4(I: Integer): Pointer;
begin Result := nil; end;
function TV005DD52C.sub_005DD52C(I: Integer): TObject;
begin if (I >= 0) and (I < dep_00425DDC) then Result := TObject(dep_00425DE4(I)) else Result := nil; end;
end.
