unit GB0060F488;
interface
type P0060F488 = ^Integer;
var dep_008FBC60: P0060F488;
procedure sub_0060F488(V: Integer); stdcall;
implementation
procedure sub_0060F488(V: Integer); stdcall;
begin dep_008FBC60^ := V; end;
end.
