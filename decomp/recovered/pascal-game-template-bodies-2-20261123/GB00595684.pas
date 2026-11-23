unit GB00595684;
interface
type
TV00595684 = class;
TV00595684 = class(TObject)  function dep_00425C6C: Pointer; procedure dep_00594F7C; function sub_00595684: TV00595684; end;
implementation
function TV00595684.dep_00425C6C: Pointer;
begin Result := nil; end;
procedure TV00595684.dep_00594F7C;
begin end;
function TV00595684.sub_00595684: TV00595684;
begin Result := TV00595684(dep_00425C6C); Result.dep_00594F7C; end;
end.
