unit GT004014A4;
interface
procedure dep_004014A4; stdcall;
implementation
procedure dep_004014A4; external 'kernel32.dll' name 'InitializeCriticalSection';
end.
