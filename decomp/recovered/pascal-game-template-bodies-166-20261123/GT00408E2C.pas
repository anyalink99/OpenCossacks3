unit GT00408E2C;
interface
procedure dep_00408E2C; stdcall;
implementation
procedure dep_00408E2C; external 'user32.dll' name 'SetWindowsHookExW';
end.
