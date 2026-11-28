unit GB0051DDD8;
interface
procedure F(var Dest: string; const S: string); stdcall;
implementation
procedure F(var Dest: string; const S: string); stdcall;
begin
  Dest := Dest + S;
end;
end.