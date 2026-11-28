unit GT004080EC;
interface
procedure dep_004080EC; stdcall;
implementation
procedure dep_004080EC; external 'advapi32.dll' name 'RegQueryInfoKeyA';
end.
