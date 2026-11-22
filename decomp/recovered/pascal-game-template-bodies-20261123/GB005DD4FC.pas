unit GB005DD4FC;
interface
type
TV005DD4FC = class(TObject)  function dep_00425C6C: Pointer; function sub_005DD4FC: TObject; end;
implementation
function TV005DD4FC.dep_00425C6C: Pointer;
begin Result := nil; end;
function TV005DD4FC.sub_005DD4FC: TObject;
begin Result := TObject(dep_00425C6C); end;
end.
