unit GT00408CFC;
interface
procedure dep_00408CFC; stdcall;
implementation
procedure dep_00408CFC; external 'user32.dll' name 'ReleaseDC';
end.
