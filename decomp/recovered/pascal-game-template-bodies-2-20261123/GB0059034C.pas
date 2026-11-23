unit GB0059034C;
interface
type
TV0059034C = class;
TV0059034C = class(TObject)  function dep_00425C6C: Pointer; procedure dep_0058FF60; function sub_0059034C: TV0059034C; end;
implementation
function TV0059034C.dep_00425C6C: Pointer;
begin Result := nil; end;
procedure TV0059034C.dep_0058FF60;
begin end;
function TV0059034C.sub_0059034C: TV0059034C;
begin Result := TV0059034C(dep_00425C6C); Result.dep_0058FF60; end;
end.
