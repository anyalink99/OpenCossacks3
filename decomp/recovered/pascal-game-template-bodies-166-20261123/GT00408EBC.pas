unit GT00408EBC;
interface
procedure dep_00408EBC; stdcall;
implementation
procedure dep_00408EBC; external 'user32.dll' name 'ValidateRect';
end.
