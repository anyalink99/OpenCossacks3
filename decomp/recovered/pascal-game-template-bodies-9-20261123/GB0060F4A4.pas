unit GB0060F4A4;
interface
type P0060F4A4 = ^Integer;
var dep_008FCA48: P0060F4A4;
procedure sub_0060F4A4(V: Integer); stdcall;
implementation
procedure sub_0060F4A4(V: Integer); stdcall;
begin dep_008FCA48^ := V; end;
end.
