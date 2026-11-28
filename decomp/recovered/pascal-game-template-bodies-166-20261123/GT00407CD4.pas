unit GT00407CD4;
interface
procedure dep_00407CD4; stdcall;
implementation
procedure dep_00407CD4; external 'kernel32.dll' name 'GetModuleHandleA';
end.
