unit GT00408A4C;
interface
procedure dep_00408A4C; stdcall;
implementation
procedure dep_00408A4C; external 'user32.dll' name 'GetKeyboardLayoutList';
end.
