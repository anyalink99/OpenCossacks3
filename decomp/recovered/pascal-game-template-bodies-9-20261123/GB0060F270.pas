unit GB0060F270;
interface
type P0060F270 = ^Integer;
var dep_008FC258: P0060F270;
procedure sub_0060F270(V: Integer); stdcall;
implementation
procedure sub_0060F270(V: Integer); stdcall;
begin dep_008FC258^ := V; end;
end.
