unit GT004083C4;
interface
procedure dep_004083C4; stdcall;
implementation
procedure dep_004083C4; external 'kernel32.dll' name 'ReleaseMutex';
end.
