unit GT00408BFC;
interface
procedure dep_00408BFC; stdcall;
implementation
procedure dep_00408BFC; external 'user32.dll' name 'IsWindowVisible';
end.
