unit GB00729CFC;
interface
type
TV00729CFC = class(TObject)  function dep_00425C6C: Pointer; function sub_00729CFC: TObject; end;
implementation
function TV00729CFC.dep_00425C6C: Pointer;
begin Result := nil; end;
function TV00729CFC.sub_00729CFC: TObject;
begin Result := TObject(dep_00425C6C); end;
end.
