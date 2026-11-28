unit GT004083BC;
interface
procedure dep_004083BC; stdcall;
implementation
procedure dep_004083BC; external 'kernel32.dll' name 'ReadFile';
end.
