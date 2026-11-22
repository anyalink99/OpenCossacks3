unit GB0057E678;
interface
type
TV0057E678 = class(TObject)  function dep_00425DDC: Integer; function dep_00425DE4(I: Integer): Pointer; function sub_0057E678(I: Integer): TObject; end;
implementation
function TV0057E678.dep_00425DDC: Integer;
begin Result := 0; end;
function TV0057E678.dep_00425DE4(I: Integer): Pointer;
begin Result := nil; end;
function TV0057E678.sub_0057E678(I: Integer): TObject;
begin if (I >= 0) and (I < dep_00425DDC) then Result := TObject(dep_00425DE4(I)) else Result := nil; end;
end.
