unit GB004F268C;
interface
type
TV004F268C = class;
TV004F268C = class(TObject)  function dep_00425DE4(B: Pointer): Pointer; function sub_004F268C(B: Pointer): TObject; end;
implementation
function TV004F268C.dep_00425DE4(B: Pointer): Pointer;
begin Result := nil; end;
function TV004F268C.sub_004F268C(B: Pointer): TObject;
begin Result := TObject(dep_00425DE4(B)); end;
end.
