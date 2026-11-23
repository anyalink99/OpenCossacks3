unit GB005A1F60;
interface
type
TV005A1F60 = class;
TV005A1F60 = class(TObject)  function dep_00425DE4(B: Pointer): Pointer; function sub_005A1F60(B: Pointer): TObject; end;
implementation
function TV005A1F60.dep_00425DE4(B: Pointer): Pointer;
begin Result := nil; end;
function TV005A1F60.sub_005A1F60(B: Pointer): TObject;
begin Result := TObject(dep_00425DE4(B)); end;
end.
