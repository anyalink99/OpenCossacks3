unit GT00408BAC;
interface
procedure dep_00408BAC; stdcall;
implementation
procedure dep_00408BAC; external 'user32.dll' name 'IsChild';
end.
