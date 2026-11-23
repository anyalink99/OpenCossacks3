unit GB0086032C;
interface
type
TV0086032C = class;
TV0086032C = class(TObject)  function dep_00425DE4(B: Pointer): Pointer; function sub_0086032C(B: Pointer): TObject; end;
implementation
function TV0086032C.dep_00425DE4(B: Pointer): Pointer;
begin Result := nil; end;
function TV0086032C.sub_0086032C(B: Pointer): TObject;
begin Result := TObject(dep_00425DE4(B)); end;
end.
