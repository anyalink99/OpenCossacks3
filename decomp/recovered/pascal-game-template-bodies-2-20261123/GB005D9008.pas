unit GB005D9008;
interface
type
TV005D9008 = class;
TV005D9008 = class(TObject)  function dep_00425DE4(B: Pointer): Pointer; function sub_005D9008(B: Pointer): TObject; end;
implementation
function TV005D9008.dep_00425DE4(B: Pointer): Pointer;
begin Result := nil; end;
function TV005D9008.sub_005D9008(B: Pointer): TObject;
begin Result := TObject(dep_00425DE4(B)); end;
end.
