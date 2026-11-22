unit GB007300B8;
interface
type
TV007300B8 = class(TObject)  function dep_00425C6C: Pointer; function sub_007300B8: TObject; end;
implementation
function TV007300B8.dep_00425C6C: Pointer;
begin Result := nil; end;
function TV007300B8.sub_007300B8: TObject;
begin Result := TObject(dep_00425C6C); end;
end.
