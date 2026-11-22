unit GB005D70EC;
interface
type
TV005D70EC = class(TObject)  function dep_00425DDC: Integer; function dep_00425DE4(I: Integer): Pointer; function sub_005D70EC(I: Integer): TObject; end;
implementation
function TV005D70EC.dep_00425DDC: Integer;
begin Result := 0; end;
function TV005D70EC.dep_00425DE4(I: Integer): Pointer;
begin Result := nil; end;
function TV005D70EC.sub_005D70EC(I: Integer): TObject;
begin if (I >= 0) and (I < dep_00425DDC) then Result := TObject(dep_00425DE4(I)) else Result := nil; end;
end.
