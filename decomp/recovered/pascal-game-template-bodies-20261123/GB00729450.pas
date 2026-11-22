unit GB00729450;
interface
type
TV00729450 = class(TObject)  function dep_00425C6C: Pointer; function sub_00729450: TObject; end;
implementation
function TV00729450.dep_00425C6C: Pointer;
begin Result := nil; end;
function TV00729450.sub_00729450: TObject;
begin Result := TObject(dep_00425C6C); end;
end.
