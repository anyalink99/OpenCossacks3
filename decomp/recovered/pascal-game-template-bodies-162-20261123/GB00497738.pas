unit GB00497738;
interface
procedure _memset(P: Pointer; B: Byte; count: Integer); cdecl;
implementation
procedure _memset(P: Pointer; B: Byte; count: Integer); cdecl;
begin
  FillChar(P^, count, B);
end;
end.
