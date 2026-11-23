unit GB0060F560;
interface
type P0060F560 = ^Integer;
var dep_008FC548: P0060F560;
procedure sub_0060F560(V: Integer); stdcall;
implementation
procedure sub_0060F560(V: Integer); stdcall;
begin dep_008FC548^ := V; end;
end.
