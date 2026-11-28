unit GT004013C8;
interface
procedure dep_004013C8; stdcall;
implementation
procedure dep_004013C8; external 'kernel32.dll' name 'LoadLibraryExA';
end.
