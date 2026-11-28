unit GT00408BCC;
interface
procedure dep_00408BCC; stdcall;
implementation
procedure dep_00408BCC; external 'user32.dll' name 'IsDialogMessageW';
end.
