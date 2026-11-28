unit GT00408EAC;
interface
procedure dep_00408EAC; stdcall;
implementation
procedure dep_00408EAC; external 'user32.dll' name 'UnregisterHotKey';
end.
