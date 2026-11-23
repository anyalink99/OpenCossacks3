unit GB0060F4C8;
interface
type P0060F4C8 = ^Byte;
var dep_008FC0D8: P0060F4C8;
procedure sub_0060F4C8(V: Byte); stdcall;
implementation
procedure sub_0060F4C8(V: Byte); stdcall;
begin dep_008FC0D8^ := V; end;
end.
