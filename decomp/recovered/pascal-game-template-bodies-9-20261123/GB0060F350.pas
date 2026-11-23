unit GB0060F350;
interface
type P0060F350 = ^Byte;
var dep_008FC714: P0060F350;
procedure sub_0060F350(V: Byte); stdcall;
implementation
procedure sub_0060F350(V: Byte); stdcall;
begin dep_008FC714^ := V; end;
end.
