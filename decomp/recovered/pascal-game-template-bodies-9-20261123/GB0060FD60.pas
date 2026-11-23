unit GB0060FD60;
interface
type P0060FD60 = ^Byte;
var dep_008FCA6C: P0060FD60;
procedure sub_0060FD60(V: Byte); stdcall;
implementation
procedure sub_0060FD60(V: Byte); stdcall;
begin dep_008FCA6C^ := V; end;
end.
