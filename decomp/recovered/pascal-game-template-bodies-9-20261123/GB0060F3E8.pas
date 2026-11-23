unit GB0060F3E8;
interface
type P0060F3E8 = ^Integer;
var dep_008FBCE8: P0060F3E8;
procedure sub_0060F3E8(V: Integer); stdcall;
implementation
procedure sub_0060F3E8(V: Integer); stdcall;
begin dep_008FBCE8^ := V; end;
end.
