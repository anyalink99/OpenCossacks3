unit GT004013E8;
interface
procedure dep_004013E8; stdcall;
implementation
procedure dep_004013E8; external 'kernel32.dll' name 'MultiByteToWideChar';
end.
