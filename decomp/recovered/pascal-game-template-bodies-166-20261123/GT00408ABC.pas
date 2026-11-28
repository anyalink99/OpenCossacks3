unit GT00408ABC;
interface
procedure dep_00408ABC; stdcall;
implementation
procedure dep_00408ABC; external 'user32.dll' name 'GetParent';
end.
