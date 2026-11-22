unit GB005E03C8;
interface
type
TV005E03C8 = class(TObject)  function dep_00425C6C: Pointer; function sub_005E03C8: TObject; end;
implementation
function TV005E03C8.dep_00425C6C: Pointer;
begin Result := nil; end;
function TV005E03C8.sub_005E03C8: TObject;
begin Result := TObject(dep_00425C6C); end;
end.
