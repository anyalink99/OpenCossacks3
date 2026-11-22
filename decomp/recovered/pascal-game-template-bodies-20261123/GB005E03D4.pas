unit GB005E03D4;
interface
type
TV005E03D4 = class(TObject)  function dep_00425DDC: Integer; function dep_00425DE4(I: Integer): Pointer; function sub_005E03D4(I: Integer): TObject; end;
implementation
function TV005E03D4.dep_00425DDC: Integer;
begin Result := 0; end;
function TV005E03D4.dep_00425DE4(I: Integer): Pointer;
begin Result := nil; end;
function TV005E03D4.sub_005E03D4(I: Integer): TObject;
begin if (I > -1) and (I < dep_00425DDC) then Result := TObject(dep_00425DE4(I)) else Result := nil; end;
end.
