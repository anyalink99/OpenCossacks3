unit GB0060F584;
interface
type P0060F584 = ^Byte;
var dep_008FBC18: P0060F584;
procedure sub_0060F584(V: Byte); stdcall;
implementation
procedure sub_0060F584(V: Byte); stdcall;
begin dep_008FBC18^ := V; end;
end.
