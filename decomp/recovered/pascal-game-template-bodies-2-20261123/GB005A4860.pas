unit GB005A4860;
interface
type
TV005A4860 = class;
TV005A4860 = class(TObject)  function dep_00425DE4(B: Pointer): Pointer; function sub_005A4860(B: Pointer): TObject; end;
implementation
function TV005A4860.dep_00425DE4(B: Pointer): Pointer;
begin Result := nil; end;
function TV005A4860.sub_005A4860(B: Pointer): TObject;
begin Result := TObject(dep_00425DE4(B)); end;
end.
