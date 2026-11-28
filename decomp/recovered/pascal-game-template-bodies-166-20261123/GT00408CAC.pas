unit GT00408CAC;
interface
procedure dep_00408CAC; stdcall;
implementation
procedure dep_00408CAC; external 'user32.dll' name 'PostMessageW';
end.
