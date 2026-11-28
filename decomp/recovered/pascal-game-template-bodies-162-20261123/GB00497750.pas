unit GB00497750;
interface
procedure _memcpy(dest, source: Pointer; count: Integer); cdecl;
implementation
procedure _memcpy(dest, source: Pointer; count: Integer); cdecl;
begin
  Move(source^, dest^, count);
end;
end.
