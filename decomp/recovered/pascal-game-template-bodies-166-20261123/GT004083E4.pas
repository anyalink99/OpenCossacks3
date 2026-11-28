unit GT004083E4;
interface
procedure dep_004083E4; stdcall;
implementation
procedure dep_004083E4; external 'kernel32.dll' name 'SetCurrentDirectoryA';
end.
