unit GT00401300;
interface
procedure dep_00401300; stdcall;
implementation
procedure dep_00401300; external 'kernel32.dll' name 'GetFileSize';
end.
