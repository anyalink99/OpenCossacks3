unit GT00408BDC;
interface
procedure dep_00408BDC; stdcall;
implementation
procedure dep_00408BDC; external 'user32.dll' name 'IsRectEmpty';
end.
