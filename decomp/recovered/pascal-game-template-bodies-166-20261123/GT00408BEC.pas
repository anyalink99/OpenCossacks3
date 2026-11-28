unit GT00408BEC;
interface
procedure dep_00408BEC; stdcall;
implementation
procedure dep_00408BEC; external 'user32.dll' name 'IsWindowEnabled';
end.
