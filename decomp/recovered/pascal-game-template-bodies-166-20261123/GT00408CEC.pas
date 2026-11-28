unit GT00408CEC;
interface
procedure dep_00408CEC; stdcall;
implementation
procedure dep_00408CEC; external 'user32.dll' name 'RegisterWindowMessageA';
end.
