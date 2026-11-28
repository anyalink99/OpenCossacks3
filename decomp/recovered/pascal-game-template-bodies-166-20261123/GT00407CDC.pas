unit GT00407CDC;
interface
procedure dep_00407CDC; stdcall;
implementation
procedure dep_00407CDC; external 'kernel32.dll' name 'LocalAlloc';
end.
