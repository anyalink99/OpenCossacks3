unit GT004013F8;
interface
procedure dep_004013F8; stdcall;
implementation
procedure dep_004013F8; external 'advapi32.dll' name 'RegOpenKeyExA';
end.
