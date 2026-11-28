unit GT004013B0;
interface
procedure dep_004013B0; stdcall;
implementation
procedure dep_004013B0; external 'kernel32.dll' name 'GetProcAddress';
end.
