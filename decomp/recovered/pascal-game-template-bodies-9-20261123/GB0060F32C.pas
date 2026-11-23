unit GB0060F32C;
interface
type P0060F32C = ^Integer;
var dep_008FBC44: P0060F32C;
procedure sub_0060F32C(V: Integer); stdcall;
implementation
procedure sub_0060F32C(V: Integer); stdcall;
begin dep_008FBC44^ := V; end;
end.
