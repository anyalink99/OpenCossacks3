unit GT004014B4;
interface
procedure dep_004014B4; stdcall;
implementation
procedure dep_004014B4; external 'kernel32.dll' name 'LeaveCriticalSection';
end.
