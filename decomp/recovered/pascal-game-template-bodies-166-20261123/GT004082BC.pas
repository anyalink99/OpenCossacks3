unit GT004082BC;
interface
procedure dep_004082BC; stdcall;
implementation
procedure dep_004082BC; external 'kernel32.dll' name 'GetProcAddress';
end.
