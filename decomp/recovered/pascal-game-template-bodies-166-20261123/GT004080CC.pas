unit GT004080CC;
interface
procedure dep_004080CC; stdcall;
implementation
procedure dep_004080CC; external 'advapi32.dll' name 'RegCreateKeyExA';
end.
