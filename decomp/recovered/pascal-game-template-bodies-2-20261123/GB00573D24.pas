unit GB00573D24;
interface
type
TV00573D24 = class;
TV00573D24 = class(TObject)  function dep_00425DE4(B: Pointer): Pointer; function sub_00573D24(B: Pointer): TObject; end;
implementation
function TV00573D24.dep_00425DE4(B: Pointer): Pointer;
begin Result := nil; end;
function TV00573D24.sub_00573D24(B: Pointer): TObject;
begin Result := TObject(dep_00425DE4(B)); end;
end.
