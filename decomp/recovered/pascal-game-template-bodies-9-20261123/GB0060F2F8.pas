unit GB0060F2F8;
interface
type P0060F2F8 = ^AnsiString;
var dep_008FC164: P0060F2F8;
procedure sub_0060F2F8(var S: AnsiString); stdcall;
implementation
procedure sub_0060F2F8(var S: AnsiString); stdcall;
begin S := dep_008FC164^; end;
end.
