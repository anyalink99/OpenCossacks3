unit GB007313DC;
interface
type
TV007313DC = class(TObject)  function dep_00425C6C: Pointer; function sub_007313DC: TObject; end;
implementation
function TV007313DC.dep_00425C6C: Pointer;
begin Result := nil; end;
function TV007313DC.sub_007313DC: TObject;
begin Result := TObject(dep_00425C6C); end;
end.
