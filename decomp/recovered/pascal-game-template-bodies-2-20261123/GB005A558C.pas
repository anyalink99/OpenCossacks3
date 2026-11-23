unit GB005A558C;
interface
type
TV005A558C = class;
TV005A558C = class(TObject)  function dep_00425DE4(B: Pointer): Pointer; function sub_005A558C(B: Pointer): TObject; end;
implementation
function TV005A558C.dep_00425DE4(B: Pointer): Pointer;
begin Result := nil; end;
function TV005A558C.sub_005A558C(B: Pointer): TObject;
begin Result := TObject(dep_00425DE4(B)); end;
end.
