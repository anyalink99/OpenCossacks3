unit GB005DD2E4;
interface
type
TV005DD2E4 = class(TObject)  function dep_00425C6C: Pointer; function sub_005DD2E4: TObject; end;
implementation
function TV005DD2E4.dep_00425C6C: Pointer;
begin Result := nil; end;
function TV005DD2E4.sub_005DD2E4: TObject;
begin Result := TObject(dep_00425C6C); end;
end.
