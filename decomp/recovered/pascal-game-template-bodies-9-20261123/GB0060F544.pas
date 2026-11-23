unit GB0060F544;
interface
type P0060F544 = ^Integer;
var dep_008FCB54: P0060F544;
procedure sub_0060F544(V: Integer); stdcall;
implementation
procedure sub_0060F544(V: Integer); stdcall;
begin dep_008FCB54^ := V; end;
end.
