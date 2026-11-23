unit GB00604B34;
interface
type
TV00604B34 = class;
TV00604B34 = class(TObject)  function dep_00425DE4(B: Pointer): Pointer; function sub_00604B34(B: Pointer): TObject; end;
implementation
function TV00604B34.dep_00425DE4(B: Pointer): Pointer;
begin Result := nil; end;
function TV00604B34.sub_00604B34(B: Pointer): TObject;
begin Result := TObject(dep_00425DE4(B)); end;
end.
