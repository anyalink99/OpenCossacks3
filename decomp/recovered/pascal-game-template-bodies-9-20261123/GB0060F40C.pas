unit GB0060F40C;
interface
type P0060F40C = ^Byte;
var dep_008FC7CC: P0060F40C;
procedure sub_0060F40C(V: Byte); stdcall;
implementation
procedure sub_0060F40C(V: Byte); stdcall;
begin dep_008FC7CC^ := V; end;
end.
