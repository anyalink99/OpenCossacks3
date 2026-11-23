unit GB007C4F6C;
interface
type
TV007C4F6C = class;
TV007C4F6C = class(TObject)  function dep_004CA590(B: Pointer): Pointer; function sub_007C4F6C(B: Pointer): TObject; end;
implementation
function TV007C4F6C.dep_004CA590(B: Pointer): Pointer;
begin Result := nil; end;
function TV007C4F6C.sub_007C4F6C(B: Pointer): TObject;
begin Result := TObject(dep_004CA590(B)); end;
end.
