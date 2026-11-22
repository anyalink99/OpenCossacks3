unit GB007E9D9C;
interface
type
TV007E9D9C = class(TObject)  function dep_00425C6C: Pointer; function sub_007E9D9C: TObject; end;
implementation
function TV007E9D9C.dep_00425C6C: Pointer;
begin Result := nil; end;
function TV007E9D9C.sub_007E9D9C: TObject;
begin Result := TObject(dep_00425C6C); end;
end.
