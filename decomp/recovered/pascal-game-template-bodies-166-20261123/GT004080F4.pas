unit GT004080F4;
interface
procedure dep_004080F4; stdcall;
implementation
procedure dep_004080F4; external 'advapi32.dll' name 'RegQueryValueExA';
end.
