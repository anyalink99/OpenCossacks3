unit GT004013A8;
interface
procedure dep_004013A8; stdcall;
implementation
procedure dep_004013A8; external 'kernel32.dll' name 'GetModuleHandleA';
end.
