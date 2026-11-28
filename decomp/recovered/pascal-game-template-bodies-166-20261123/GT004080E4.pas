unit GT004080E4;
interface
procedure dep_004080E4; stdcall;
implementation
procedure dep_004080E4; external 'advapi32.dll' name 'RegOpenKeyExA';
end.
