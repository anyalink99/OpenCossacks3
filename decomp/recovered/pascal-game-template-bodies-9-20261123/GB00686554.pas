unit GB00686554;
interface
type P00686554 = ^Integer;
var dep_008FCA70: P00686554;
procedure sub_00686554(V: Integer); stdcall;
implementation
procedure sub_00686554(V: Integer); stdcall;
begin dep_008FCA70^ := V; end;
end.
