unit GB0060F3CC;
interface
type P0060F3CC = ^Integer;
var dep_008FC2A8: P0060F3CC;
procedure sub_0060F3CC(V: Integer); stdcall;
implementation
procedure sub_0060F3CC(V: Integer); stdcall;
begin dep_008FC2A8^ := V; end;
end.
