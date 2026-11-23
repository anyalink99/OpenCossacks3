unit GB0060F5E8;
interface
type P0060F5E8 = ^AnsiString;
var dep_008FC460: P0060F5E8;
procedure sub_0060F5E8(var S: AnsiString); stdcall;
implementation
procedure sub_0060F5E8(var S: AnsiString); stdcall;
begin S := dep_008FC460^; end;
end.
