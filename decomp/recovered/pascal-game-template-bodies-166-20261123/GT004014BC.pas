unit GT004014BC;
interface
procedure dep_004014BC; stdcall;
implementation
procedure dep_004014BC; external 'kernel32.dll' name 'DeleteCriticalSection';
end.
