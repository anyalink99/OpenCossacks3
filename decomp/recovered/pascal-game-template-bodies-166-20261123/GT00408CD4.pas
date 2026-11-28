unit GT00408CD4;
interface
procedure dep_00408CD4; stdcall;
implementation
procedure dep_00408CD4; external 'user32.dll' name 'RegisterClassW';
end.
