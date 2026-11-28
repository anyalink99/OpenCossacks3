unit GT004080FC;
interface
procedure dep_004080FC; stdcall;
implementation
procedure dep_004080FC; external 'advapi32.dll' name 'RegSetValueExA';
end.
