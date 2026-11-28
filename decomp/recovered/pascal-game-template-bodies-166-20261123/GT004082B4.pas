unit GT004082B4;
interface
procedure dep_004082B4; stdcall;
implementation
procedure dep_004082B4; external 'kernel32.dll' name 'GetModuleHandleA';
end.
