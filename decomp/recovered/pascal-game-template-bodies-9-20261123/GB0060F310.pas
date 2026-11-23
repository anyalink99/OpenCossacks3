unit GB0060F310;
interface
type P0060F310 = ^Integer;
var dep_008FC200: P0060F310;
procedure sub_0060F310(V: Integer); stdcall;
implementation
procedure sub_0060F310(V: Integer); stdcall;
begin dep_008FC200^ := V; end;
end.
