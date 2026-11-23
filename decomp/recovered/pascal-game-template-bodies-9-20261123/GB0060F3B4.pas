unit GB0060F3B4;
interface
type P0060F3B4 = ^AnsiString;
var dep_008FBB48: P0060F3B4;
procedure sub_0060F3B4(var S: AnsiString); stdcall;
implementation
procedure sub_0060F3B4(var S: AnsiString); stdcall;
begin S := dep_008FBB48^; end;
end.
