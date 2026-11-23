unit GB0060F52C;
interface
type P0060F52C = ^AnsiString;
var dep_008FC960: P0060F52C;
procedure sub_0060F52C(var S: AnsiString); stdcall;
implementation
procedure sub_0060F52C(var S: AnsiString); stdcall;
begin S := dep_008FC960^; end;
end.
