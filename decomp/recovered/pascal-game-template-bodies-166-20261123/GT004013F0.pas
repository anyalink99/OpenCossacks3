unit GT004013F0;
interface
procedure dep_004013F0; stdcall;
implementation
procedure dep_004013F0; external 'advapi32.dll' name 'RegCloseKey';
end.
