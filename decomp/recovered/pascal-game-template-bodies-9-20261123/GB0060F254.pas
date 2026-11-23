unit GB0060F254;
interface
type P0060F254 = ^Integer;
var dep_008FC8B0: P0060F254;
procedure sub_0060F254(V: Integer); stdcall;
implementation
procedure sub_0060F254(V: Integer); stdcall;
begin dep_008FC8B0^ := V; end;
end.
