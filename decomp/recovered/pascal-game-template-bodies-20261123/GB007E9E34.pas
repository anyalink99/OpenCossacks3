unit GB007E9E34;
interface
type
TV007E9E34 = class(TObject)  function dep_00425DDC: Integer; function dep_00425DE4(I: Integer): Pointer; function sub_007E9E34(I: Integer): TObject; end;
implementation
function TV007E9E34.dep_00425DDC: Integer;
begin Result := 0; end;
function TV007E9E34.dep_00425DE4(I: Integer): Pointer;
begin Result := nil; end;
function TV007E9E34.sub_007E9E34(I: Integer): TObject;
begin if (I >= 0) and (I < dep_00425DDC) then Result := TObject(dep_00425DE4(I)) else Result := nil; end;
end.
