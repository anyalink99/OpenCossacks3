unit GB005D90BC;
interface
type
TV005D90BC = class(TObject)  function dep_00425C6C: Pointer; function sub_005D90BC: TObject; end;
implementation
function TV005D90BC.dep_00425C6C: Pointer;
begin Result := nil; end;
function TV005D90BC.sub_005D90BC: TObject;
begin Result := TObject(dep_00425C6C); end;
end.
