unit GB005D7838;
interface
type
TV005D7838 = class;
TV005D7838 = class(TObject)  function dep_00425DE4(B: Pointer): Pointer; function sub_005D7838(B: Pointer): TObject; end;
implementation
function TV005D7838.dep_00425DE4(B: Pointer): Pointer;
begin Result := nil; end;
function TV005D7838.sub_005D7838(B: Pointer): TObject;
begin Result := TObject(dep_00425DE4(B)); end;
end.
