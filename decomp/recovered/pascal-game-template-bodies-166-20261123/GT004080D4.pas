unit GT004080D4;
interface
procedure dep_004080D4; stdcall;
implementation
procedure dep_004080D4; external 'advapi32.dll' name 'RegEnumKeyExA';
end.
