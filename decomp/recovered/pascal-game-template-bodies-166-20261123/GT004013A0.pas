unit GT004013A0;
interface
procedure dep_004013A0; stdcall;
implementation
procedure dep_004013A0; external 'kernel32.dll' name 'GetModuleFileNameA';
end.
