unit GB0060F36C;
interface
type
PAnsiString = ^AnsiString;
procedure sub_0060F36C(S: AnsiString); stdcall;
var dep_008FBB48: PAnsiString;
implementation
procedure sub_0060F36C(S: AnsiString); stdcall;
begin
  dep_008FBB48^ := S;
end;
end.
