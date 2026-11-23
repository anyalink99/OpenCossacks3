unit GB0060F294;
interface
type P0060F294 = ^Byte;
var dep_008FCD88: P0060F294;
procedure sub_0060F294(V: Byte); stdcall;
implementation
procedure sub_0060F294(V: Byte); stdcall;
begin dep_008FCD88^ := V; end;
end.
