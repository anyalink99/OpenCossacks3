unit GB0072F7F4;
interface
type
TV0072F7F4 = class;
TV0072F7F4 = class(TObject)  function dep_00425DE4(B: Pointer): Pointer; function sub_0072F7F4(B: Pointer): TObject; end;
implementation
function TV0072F7F4.dep_00425DE4(B: Pointer): Pointer;
begin Result := nil; end;
function TV0072F7F4.sub_0072F7F4(B: Pointer): TObject;
begin Result := TObject(dep_00425DE4(B)); end;
end.
