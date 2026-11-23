unit GB00572DDC;
interface
type
TV00572DDC = class;
TV00572DDC = class(TObject)  function dep_00425DE4(B: Pointer): Pointer; function sub_00572DDC(B: Pointer): TObject; end;
implementation
function TV00572DDC.dep_00425DE4(B: Pointer): Pointer;
begin Result := nil; end;
function TV00572DDC.sub_00572DDC(B: Pointer): TObject;
begin Result := TObject(dep_00425DE4(B)); end;
end.
