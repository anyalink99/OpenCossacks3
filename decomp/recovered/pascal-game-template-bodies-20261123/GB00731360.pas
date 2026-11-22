unit GB00731360;
interface
type
TV00731360 = class(TObject)  function dep_00425DDC: Integer; function dep_00425DE4(I: Integer): Pointer; function sub_00731360(I: Integer): TObject; end;
implementation
function TV00731360.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00731360.dep_00425DE4(I: Integer): Pointer;
begin Result := nil; end;
function TV00731360.sub_00731360(I: Integer): TObject;
begin if (I > -1) and (I < dep_00425DDC) then Result := TObject(dep_00425DE4(I)) else Result := nil; end;
end.
