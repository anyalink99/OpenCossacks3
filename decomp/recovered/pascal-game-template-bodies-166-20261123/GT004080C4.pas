unit GT004080C4;
interface
procedure dep_004080C4; stdcall;
implementation
procedure dep_004080C4; external 'advapi32.dll' name 'RegCloseKey';
end.
