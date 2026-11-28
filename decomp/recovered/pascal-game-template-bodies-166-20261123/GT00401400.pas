unit GT00401400;
interface
procedure dep_00401400; stdcall;
implementation
procedure dep_00401400; external 'advapi32.dll' name 'RegQueryValueExA';
end.
