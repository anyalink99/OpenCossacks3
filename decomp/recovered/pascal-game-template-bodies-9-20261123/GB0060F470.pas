unit GB0060F470;
interface
type P0060F470 = ^AnsiString;
var dep_008FBC30: P0060F470;
procedure sub_0060F470(var S: AnsiString); stdcall;
implementation
procedure sub_0060F470(var S: AnsiString); stdcall;
begin S := dep_008FBC30^; end;
end.
