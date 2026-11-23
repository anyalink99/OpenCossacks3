unit GB0060590C;
interface
type
TV0060590C = class;
TV0060590C = class(TObject)  function dep_00425DE4(B: Pointer): Pointer; function sub_0060590C(B: Pointer): TObject; end;
implementation
function TV0060590C.dep_00425DE4(B: Pointer): Pointer;
begin Result := nil; end;
function TV0060590C.sub_0060590C(B: Pointer): TObject;
begin Result := TObject(dep_00425DE4(B)); end;
end.
